# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $emailServerConfigurationInterface = $null

    [void] initFields_EmailServerConfigurationView() {
    }
    [object] jinit_EmailServerConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfigurationView()
        $childNodeList = $node.getChildNodes_0()
        $server = [DomNodeHelper]::getTextNodeValue_2([EmailServerConfigurationData]::SERVER, $childNodeList)
        $accountName = [DomNodeHelper]::getTextNodeValue_2([EmailServerConfigurationData]::ACCOUNT, $childNodeList)
        $password = [DomNodeHelper]::getTextNodeValue_2([EmailServerConfigurationData]::PASSWORD, $childNodeList)
        $this.emailServerConfigurationInterface = [EmailServerConfiguration]::new().jinit_EmailServerConfiguration_3($accountName, $password, $server)
        return $this
    }
    [object] jinit_EmailServerConfigurationView_1([object]$emailServerConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfigurationView()
        $this.emailServerConfigurationInterface = $emailServerConfigurationInterface_l
        return $this
    }
    [object] getEmailConfigurationInterface_0() {
        return $this.emailServerConfigurationInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $emailConfigurationMapping = [EmailServerConfigurationMapping]::new().jinit_EmailServerConfigurationMapping_1($this.emailServerConfigurationInterface)
        $hashMap = $emailConfigurationMapping.toHashMap_0()
        $node = [ModDomHelper]::createNodeWithValueNodes_3($document, [EmailServerConfigurationData]::NAME, $hashMap)
        return $node
        return $null
    }
}


