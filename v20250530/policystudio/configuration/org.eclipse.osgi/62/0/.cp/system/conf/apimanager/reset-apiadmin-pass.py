#!/usr/bin/env jython

import os
import sys
import shutil
import vutil
import util
import tempfile
from vtrace import Tracer
from esapi import EntityStoreAPI
from nmdeployment import NodeManagerDeployAPI
from com.vordel.archive.fed import DeploymentArchive
from optparse import OptionParser # optparse rather than argparse for compatability
from apimgmtconfig import *

def getCmdlineOptions():
    parser = OptionParser()
    parser.add_option("--username",
                  help="The user to connect to the topology")
    parser.add_option("--password",
                  help="The password for the user to connect to the topology connect user")
    parser.add_option("--adminPass",
                  help="The password of the Administrator level user")
    parser.add_option("-g", dest="group", default="", help='The group name')
    parser.add_option("-n", dest="service", default="", help='The service name')
    parser.add_option("--debug", action="store_true", help="Enable script debugging")
    return parser.parse_args()

(options, args) = getCmdlineOptions()
(cc, group, service) = getServiceFromOnlineTopology(options)

deployment = NodeManagerDeployAPI(cc, options.debug)
archive = deployment.getDeploymentArchiveForServerByName(group.getName(), service.getName())

adminPass = promptValidPass(options)
updatePass(cc, options, service, adminPass, lambda user: user["userDn"] and "o=" not in user["userDn"])
