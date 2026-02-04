'''
Export entities from an @@@GATEWAY@@@'s configuration
'''
import re
import sys
import common
from topologyapi import TopologyAPI
from com.vordel.api.topology.model import Topology
import mdparamretrieve

APIPORTAL_FILE_NAME = 'apiportal.xml'   # KPS data
PORTAL_FILE_NAME = 'portal.xml'         # resolvers (release)
PORTALDEV_FILE_NAME = 'portal-dev.xml'  # resolvers (dev)
OAUTH_FILE_NAME = 'oauthupdate.xml'

from tempfile import mkstemp
from shutil import move
from os import remove, close

def fileReplaceAll(file_path, pattern, subst):
    #Create temp file
    fh, abs_path = mkstemp()
    new_file = open(abs_path,'w')
    old_file = open(file_path)
    for line in old_file:
        new_file.write(re.sub(pattern, subst, line))
    #close temp file
    new_file.close()
    close(fh)
    old_file.close()
    #Remove original file
    remove(file_path)
    #Move new file
    move(abs_path, file_path)




topologyAPI = TopologyAPI(common.nm_apiURL, common.userName, common.password, None, None, False)
topology = topologyAPI.getTopology()

gatewayGroups = topology.getGroups(Topology.ServiceType.gateway)
i = 0
node = {}
print 'This export will generates the API Manager configuration from current'
print 'gateway instance config.  This will convert a development environment'
print 'into release, so you need not worry about environment, e.g.'
print '$VORDEL_ROOT will be converted to $VDIST.  Will export resolvers as'
print 'well as KPS schema.'
print '\n'
print 'Please select a gateway instance:\n'
for group in gatewayGroups:
    print '     0) Exit'
    for gateway in group.getServices():
        i = i + 1
        print '    %s) %s : %s' % (
            ('%d' % i).rjust(2),
            group.getName(), 
            gateway.getName()
        )
        node[i] = {
            'gateway': gateway,
            'group': group
        }

option = mdparamretrieve.userInputInt('\nSelect instance [0]: ', 0)

if option == 0:
    sys.exit(0)

nodemanagers = topologyAPI.getNodeManagers()
for nodemanager in nodemanagers:
    if (node[i]['gateway'].getHostID() == nodemanager.getHostID()):
        break
nodemanagerUrl = '%s://%s:%s/api' % (
    nodemanager.getScheme(), 
    topology.getHost(nodemanager.getHostID()).getName(), 
    nodemanager.getManagementPort()
)
groupName = node[i]['group'].getName()
instanceName = node[i]['gateway'].getName()


from nmdeployment import NodeManagerDeployAPI
nm = NodeManagerDeployAPI(nodemanagerUrl, common.userName, common.password)
archive = nm.getDeploymentArchiveForServerByName(groupName, instanceName)
es = nm.getArchiveEntityStore(archive, '')


from com.vordel.es import EntityStore
flags = EntityStore.EXPORT_ENTITIES | EntityStore.EXPORT_PORTABLE_ESPKS | EntityStore.EXPORT_CLOSURE
apiportal_shks = [
    # The ESConfiguration is also required
    '/[ESConfiguration]name=Entity Store Configuration',
    '/[KPSRoot]name=Key Property Stores/[KPSPackage]name=API Portal'
]
es.exportEntities(APIPORTAL_FILE_NAME, apiportal_shks, flags)

portaldev_shks = [
    '/[NetService]name=Service/[HTTP]name=API Portal',
    '/[NetService]name=Service/[HTTP]name=Portal Listener'
]
es.exportEntities(PORTAL_FILE_NAME, portaldev_shks, flags)

oauth_shks = [
    '/[NetService]name=Service/[HTTP]name=OAuth 2.0 Services',
    '/[CircuitContainer]name=OAuth 2.0/[CircuitContainer]name=Authorization Service',
    '/[AuthProfilesGroup]name=Auth Profiles/[BasicAuthGroup]name=HTTP Basic'
]
es.exportEntities(OAUTH_FILE_NAME, oauth_shks, flags)


import shutil
shutil.copy2(PORTAL_FILE_NAME, PORTALDEV_FILE_NAME)

fileReplaceAll(
    PORTAL_FILE_NAME, 
    #'$VORDEL_ROOT/src/webapps/emc/src/vordel/apiportal/app-login/index.html',
    r'<value>.*/src/webapps/emc/src/vordel/apiportal/app-login/index.html',
    '<value>$VDISTDIR/webapps/apiportal/login.html'
)
fileReplaceAll(
    PORTAL_FILE_NAME,
    #'$VORDEL_ROOT/src/webapps/emc/src/vordel/apiportal/app/index.html',
    r'<value>.*/src/webapps/emc/src/vordel/apiportal/app/index.html',
    '<value>$VDISTDIR/webapps/apiportal/index.html'
)
fileReplaceAll(
    PORTAL_FILE_NAME,
    #'$VORDEL_ROOT/src/webapps/emc/src/',
    r'<value>.*/src/webapps/emc/src/',
    '<value>$VDISTDIR/webapps/apiportal/'
)
fileReplaceAll(
    PORTAL_FILE_NAME, 
    #'$VORDEL_ROOT/docs/',
    r'<value>.*/docs/',
    '<value>$VDISTDIR/docs/'
)
fileReplaceAll(
    PORTAL_FILE_NAME, 
    '<value>any<',
    '<value>ipv4<'
)


fileReplaceAll(
    PORTALDEV_FILE_NAME, 
    '<value>ipv4<',
    '<value>any<'
)
fileReplaceAll(
    PORTALDEV_FILE_NAME, 
    #'$VDISTDIR/webapps/apiportal/login.html',
    r'<value>.*/webapps/apiportal/login.html',
    '<value>$VORDEL_ROOT/src/webapps/emc/src/vordel/apiportal/app-login/index.html'
)
fileReplaceAll(
    PORTALDEV_FILE_NAME, 
    #'$VDISTDIR/webapps/apiportal/index.html',
    r'<value>.*/webapps/apiportal/index.html',
    '<value>$VORDEL_ROOT/src/webapps/emc/src/vordel/apiportal/app/index.html'
)
fileReplaceAll(
    PORTALDEV_FILE_NAME, 
    #'$VDISTDIR/webapps/apiportal/',
    r'<value>.*/webapps/apiportal/',
    '<value>$VORDEL_ROOT/src/webapps/emc/src/'
)
fileReplaceAll(
    PORTALDEV_FILE_NAME, 
    #'$VDISTDIR/docs/',
    r'<value>.*/docs/',
    '<value>$VORDEL_ROOT/docs/'
)


print 'WARNING: This tool is not perfect!'
print '1. Modify portal.xml and search for ">/lib<"'
print '2. Delete the surrounding <entity> from portal.xml'
print '3. Modify portal.xml and search for ">/dojo/<"'
print '4. Delete the surrounding <entity> from portal.xml'
