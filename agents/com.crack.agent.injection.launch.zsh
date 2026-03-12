#!/usr/bin/env zsh

launchctl setenv IDEA_VM_OPTIONS /path/to/your/idea.vmoptions
# Node runs out of memory when IDEA is open
launchctl setenv NODE_OPTIONS "--max-old-space-size=8192"

#launchctl setenv CLION_VM_OPTIONS /path/to/your/clion.vmoptions
#launchctl setenv PHPSTORM_VM_OPTIONS /path/to/your/phpstorm.vmoptions
#launchctl setenv GOLAND_VM_OPTIONS /path/to/your/goland.vmoptions
#launchctl setenv PYCHARM_VM_OPTIONS /path/to/your/pycharm.vmoptions
#launchctl setenv WEBSTORM_VM_OPTIONS /path/to/your/webstorm.vmoptions
#launchctl setenv WEBIDE_VM_OPTIONS /path/to/your/webide.vmoptions
#launchctl setenv RIDER_VM_OPTIONS /path/to/your/rider.vmoptions
#launchctl setenv DATAGRIP_VM_OPTIONS /path/to/your/datagrip.vmoptions
#launchctl setenv RUBYMINE_VM_OPTIONS /path/to/your/rubymine.vmoptions
#launchctl setenv APPCODE_VM_OPTIONS /path/to/your/appcode.vmoptions
#launchctl setenv DATASPELL_VM_OPTIONS /path/to/your/dataspell.vmoptions
#launchctl setenv GATEWAY_VM_OPTIONS /path/to/your/gateway.vmoptions
#launchctl setenv JETBRAINS_CLIENT_VM_OPTIONS /path/to/your/jetbrains_client.vmoptions
#launchctl setenv JETBRAINSCLIENT_VM_OPTIONS /path/to/your/jetbrainsclient.vmoptions
#launchctl setenv STUDIO_VM_OPTIONS /path/to/your/studio.vmoptions
#launchctl setenv DEVECOSTUDIO_VM_OPTIONS /path/to/your/devecostudio.vmoptions
