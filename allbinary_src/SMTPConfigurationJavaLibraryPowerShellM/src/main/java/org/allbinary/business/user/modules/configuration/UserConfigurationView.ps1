# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration

class UserConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $userConfigurationInterface = $null

    [void] initFields_UserConfigurationView() {
    }
    [object] jinit_UserConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_UserConfigurationView()
        $this.userConfigurationInterface = [UserConfiguration]::new().jinit_UserConfiguration_0()
        $childNodeList = $node.getChildNodes_0()
        $emailConfigurationNode = [DomSearchHelper]::getNode_2([UserEmailConfigurationData]::NAME, $childNodeList)
        $userEmailConfigurationView = [UserEmailConfigurationView]::new().jinit_UserEmailConfigurationView_1($emailConfigurationNode)
        $userEmailConfigurationInterface = $userEmailConfigurationView.getEmailConfigurationInterface_0()
        $this.userConfigurationInterface.setUserEmailConfigurationInterface_1($userEmailConfigurationInterface)
        $timeCreatedNode = [DomSearchHelper]::getNode_2([EntryData]::getInstance_0().TIMECREATED, $childNodeList)
        $timeCreatedView = [TimeCreatedView]::new().jinit_TimeCreatedView_1($timeCreatedNode)
        $this.userConfigurationInterface.setTimeCreated_1($timeCreatedView.getTimeCreated_0())
        $timeLastModifiedNode = [DomSearchHelper]::getNode_2([EntryData]::getInstance_0().LASTMODIFIED, $childNodeList)
        $timeLastModifiedView = [TimeLastModifiedView]::new().jinit_TimeLastModifiedView_1($timeLastModifiedNode)
        $this.userConfigurationInterface.setTimeLastModified_1($timeLastModifiedView.getTimeLastModified_0())
        return $this
    }
    [object] jinit_UserConfigurationView_1([object]$userConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserConfigurationView()
        $this.userConfigurationInterface = $userConfigurationInterface_l
        return $this
    }
    [object] getUserConfigurationInterface_0() {
        return $this.userConfigurationInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([UserConfigurationData]::NAME)
        $userEmailConfigurationView = [UserEmailConfigurationView]::new().jinit_UserEmailConfigurationView_1($this.userConfigurationInterface.getUserEmailConfigurationInterface_0())
        $node.appendChild_1($userEmailConfigurationView.toXmlNode_1($document))
        $timeCreatedView = [TimeCreatedView]::new().jinit_TimeCreatedView_1($this.userConfigurationInterface.getTimeCreated_0())
        $node.appendChild_1($timeCreatedView.toXmlNode_1($document))
        $timeLastModifiedView = [TimeLastModifiedView]::new().jinit_TimeLastModifiedView_1($this.userConfigurationInterface.getTimeLastModified_0())
        $node.appendChild_1($timeLastModifiedView.toXmlNode_1($document))
        return $node
        return $null
    }
}


