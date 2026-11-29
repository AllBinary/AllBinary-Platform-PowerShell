# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $contextConfigurationInterface = $null

    [void] initFields_ContextConfigurationView() {
    }
    [object] jinit_ContextConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationView()
        $childNodeList = $node.getChildNodes_0()
        $this.contextConfigurationInterface = [ContextConfiguration]::new().jinit_ContextConfiguration_0()
        $emailConfigurationNode = [DomSearchHelper]::getNode_2([EmailServerConfigurationData]::NAME, $childNodeList)
        $emailServerConfigurationView = [EmailServerConfigurationView]::new().jinit_EmailServerConfigurationView_1($emailConfigurationNode)
        $this.contextConfigurationInterface.setEmailServerConfigurationInterface_1($emailServerConfigurationView.getEmailConfigurationInterface_0())
        return $this
    }
    [object] jinit_ContextConfigurationView_1([object]$contextConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationView()
        $this.contextConfigurationInterface = $contextConfigurationInterface_l
        return $this
    }
    [object] getContextConfigurationInterface_0() {
        return $this.contextConfigurationInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([ContextConfigurationData]::getInstance_0().NAME)
        $emailServerConfigurationView = [EmailServerConfigurationView]::new().jinit_EmailServerConfigurationView_1($this.getContextConfigurationInterface_0().getEmailServerConfigurationInterface_0())
        $node.appendChild_1($emailServerConfigurationView.toXmlNode_1($document))
        return $node
        return $null
    }
}


