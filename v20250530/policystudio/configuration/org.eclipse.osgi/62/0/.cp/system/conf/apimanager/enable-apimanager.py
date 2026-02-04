#!/usr/bin/env jython

import os
import sys
import vutil
import re
import configutil
import apimgmtconfig
from com.vordel.archive.fed import DeploymentArchive
from com.vordel.api.deployment.model import LocalDeployments
from optparse import OptionParser # optparse rather than argparse for compatability
from optparse import SUPPRESS_HELP
from topologyapi import TopologyAPI
from java.io import File
import zipfile


def getCmdlineOptions():
    parser = OptionParser(prog="setup-apimanager",
        description="Installs API Manager on a specified instance")
    parser.add_option("--username",
                  help="The user to connect to the topology")
    parser.add_option("--password",
                  help="The password for the user to connect to the topology connect user")
    parser.add_option("-g", "--group", dest="group", help='The group name')
    parser.add_option("-n", "--name", dest="service", help='The service name')
    parser.add_option("--portalport", default="8075", help="Port which API Manager listens for requests on" )
    parser.add_option("--trafficport", default="8065", help="Port which API Manager listens for API Proxy requests on" )
    parser.add_option("--debug", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--skipescheck", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--skipwebappscheck", action="store_true", help=SUPPRESS_HELP)
    # no longer used parameters
    parser.add_option("--localIP", action="store_true", help=SUPPRESS_HELP)
    parser.add_option("--seedIP", action="store_true", help=SUPPRESS_HELP)
    return parser.parse_args()

def isAPIManagerConfigured():
    if options.skipescheck:
        return True
    archive = DeploymentArchive(File(esgroup_path))
    try:
        archive.getEntityStore().getTypeForName("PortalConfiguration")
    except:
        return False
    return True


(options, _) = getCmdlineOptions()
if options.group == None:
    print "Error: Group name parameter missing"
    sys.exit(-1)
if options.service == None:
    print "Error: Service name parameter missing"
    sys.exit(-1)

(scheme, host, port) = configutil.getAdminNodeManagerSchemeHostPortFromTopology()
nm_apiURL = "%s://%s:%s/api" % (scheme, host, port)
topologyAPI = TopologyAPI.create(nm_apiURL, options.username, options.password)
topology = topologyAPI.getTopology()
group = topology.getGroupByName(options.group)
if group == None:
    print "Error: Group not found"
    sys.exit(-1)
service = group.getServiceByName(options.service)
if service == None:
    print "Error: Service not found"
    sys.exit(-1)
print "Group name is: %s" % group.getName()
print "Service name is: %s" % service.getName()

lds = LocalDeployments.getInstance()
groupdir = os.path.join(vutil.getVDISTDIR(), "groups", group.getId())
grouparchive_id = lds.getDeploymentArchiveIDForService(service.getId())
if not grouparchive_id:
    print "Error: Service not deployed on this host"
    sys.exit(-1)
esgroup_path = os.path.join(groupdir, "conf", grouparchive_id)
envsettings_path = os.path.join(groupdir, service.getId(), "conf", "envSettings.props")

if options.debug: print "ES configuration path is " + esgroup_path
if not (os.path.exists(esgroup_path) and os.path.isfile(envsettings_path)):
    print "Error: Service not installed on this host"
    sys.exit(-1)
if not isAPIManagerConfigured():
    print "Error: API Maanager has not been configured"
    sys.exit(-1)

apimgmtconfig.updateEnvSettingsPorts(group, service, options.portalport, options.trafficport)

