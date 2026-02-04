#!/usr/bin/env jython

import os
import sys
import shutil
import vutil
import util
import tempfile
from vtrace import Tracer
from java.util import ArrayList
from esapi import EntityStoreAPI
from esapi import ArchiveInfo
from topologyapi import TopologyAPI
from nmdeployment import NodeManagerDeployAPI
from com.vordel.api.nm import NodeManagerClient
from com.vordel.archive.fed import DeploymentArchive
from com.vordel.api.topology.model import Topology
from optparse import OptionParser
from optparse import SUPPRESS_HELP
import configutil
from apimgmtconfig import *
from management_api import *
from com.vordel.api.router.client import RouterClient
from org.glassfish.jersey.internal.util.collection import StringKeyIgnoreCaseMultivaluedMap
from java.lang import Class
from com.vordel.apiportal.ldap import KpsDirectoryStorage
from com.vordel.apiportal.actionqueue.ActionQueueConverter import getJsonString
from userinput import *
from com.vordel.common.apiserver.model import Config
from com.vordel.store.util import PassphraseTest

def resetPassword(cc, service, options):
    print "Resetting API Manager's administrator password (Ctrl+C to cancel)..."
    adminPass = promptValidPass(options, None, "API Administrator's password (no echo): ",
                                "API Administrator's password Confirmation (no echo): ")
    KpsDirectoryStorage.setApiadminUserName(options.adminName)
    filterStr = KpsDirectoryStorage.getApiadminUserDn()
    updatePass(cc, options, service, adminPass, lambda user: filterStr==user["userDn"], filterStr=filterStr)
    print 'Successfully reset API Administrator\'s username and password.'

def getCmdlineOptions():
    parser = OptionParser(prog="setup-apimanager",
        description="Installs API Manager on a specified instance")
    parser.add_option("--username",
                  help="The user to connect to the topology")
    parser.add_option("--password",
                  help="The password for the user to connect to the topology connect user")
    parser.add_option("--passphrase", default="", 
                      help="The passphrase for the target deployment group")
    parser.add_option("--debug", action="store_true",
                  help="Enable script debugging")
    parser.add_option("--devel", action="store_true",
                  help=SUPPRESS_HELP)
    parser.add_option("--communityName", default="Community",
                  help="The name of the 'Community' organization (default 'Community')")
    parser.add_option("--adminName", default="apiadmin",
                  help="The name of the Administrator level user (default 'apiadmin')")
    parser.add_option("--adminPass",
                  help="The password of the Administrator level user")
    parser.add_option("--adminEmail", default="apiadmin@localhost",
                  help="The email address of the Administrator level user (default 'apiadmin@localhost')")
    parser.add_option("-g", "--group", dest="group", default="", help='The group name')
    parser.add_option("-n", "--name", dest="service", default="", help='The service name')
    parser.add_option("--portalport", default="8075", help="Port which API Manager listens for requests on" )
    parser.add_option("--trafficport", default="8065", help="Port which API Manager listens for API Proxy requests on" )
    parser.add_option("--smtpServer", default="localhost", help="SMP server API Manager uses for sending emails (default 'localhost'")
    parser.add_option("--smtpPort", default="25", help="SMP server port API Manager uses for sending emails (default '25'")
    parser.add_option("--smtpUsername", default="", help="SMP username API Manager uses for sending emails")
    parser.add_option("--smtpPassword", default="", help="SMP password API Manager uses for sending emails")
    parser.add_option("--smtpConnectionSecurity", default="none", help="SMP connection security API Manager uses for sending emails. Valid values: none, ssl, tls. (default 'none'")
    parser.add_option("--emailFrom", default="no-reply@axway.com", help="Email address from which API Manager alerts-related emails are sent. (default 'no-reply@axway.com')")

    # This option should not be generally available as it may have unforseen consequences
    # Only use it with --devel
    parser.add_option("--update", action="store_true", help=SUPPRESS_HELP)
    # no longer used flags
    parser.add_option("--replicationFactor", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--localIP", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--seedIP", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--resetPassword", action="store_true", help=" Resets the API Administrator password")

    return parser.parse_args()

(options, args) = getCmdlineOptions()
(cc, group, service) = getServiceFromOnlineTopology(options)

if options.resetPassword:
    resetPassword(cc,service,options)
    sys.exit()

try:
    archiveInfo = None
    deployment = NodeManagerDeployAPI(cc)
    archive = deployment.getDeploymentArchiveForServerByName(group.getName(), service.getName())
    archiveInfo = ArchiveInfo.create(deployment, archive, options.passphrase)
    config = ApiManagerConfig(options)

    # Defer import of cassandra_store until here or password reset fails in EMT mode
    import cassandra_store
    # First test that Cassandra is available before proceeding with install
    if cassandra_store.isNotAvailable(archiveInfo.esapi.es, group, service):
        sys.stderr.write("Error: Could not contact a KPS Cassandra store.\n")
        sys.stderr.write("Make sure the Cassandra configuration is correct in Policy Studio.\n")
        sys.stderr.write("Verify that the Cassandra hosts specified in Policy Studio are running and visible from this host.\n")
        sys.stderr.write("The Cassandra connection is not set up.\n")
        sys.exit(-1)

    if not config.isAPIManagerArchiveInfo(archiveInfo) or options.update:
        adminPass = promptValidPass(options, "Creating API Administrator account " + options.adminName + ".")
        KpsDirectoryStorage.setApiadminUserName(options.adminName)
        config.setPorts(group, service)
        (es, archive) = config.loadAPIManagerConfigurationToArchive(archiveInfo)
        util.reportDeploy(Tracer(Tracer.INFO), deployment, group.getName(), service.getName(), archive, es)
        es.close()

        print "The configuration has been updated and relevant API Manager files have been loaded."

        if not waitOnAvailableInstance(cc, service.getId()):
            print "Error: Instance is not available"
            sys.exit(-1)

        routerClient = RouterClient(cc)
        resp = routerClient.get(service.getId(), "/api/kps/PortalUserStoreLDAP", StringKeyIgnoreCaseMultivaluedMap())
        statusCode = resp.getStatus()
        if (200 == statusCode):
            print "Configuring API Administrator"
        else:
            print "Error: Cannot read API Administrator user from KPS, HTTP " + str(statusCode)
            sys.exit(-1)

        updatePass(cc, options, service, adminPass, lambda user: KpsDirectoryStorage.getApiadminUserDn()==user["userDn"])
    else:
        print "NOTE: the configuration was not pushed because the instance is already set up."
        print "if you wish to force the setup, use the --update option."
except ValueError, e:
    if e.message == "Invalid passphrase for configuration":
        print "The supplied passphrase does not match '" + group.getName() + "' passphrase."
        sys.exit(-1)
    else:
        raise e
finally:
    if archiveInfo is not None:
        archiveInfo.cleanup()
