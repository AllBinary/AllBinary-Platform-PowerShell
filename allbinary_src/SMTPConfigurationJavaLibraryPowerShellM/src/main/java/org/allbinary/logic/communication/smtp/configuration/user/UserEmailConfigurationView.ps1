# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailConfigurationInterface = $null

    [void] initFields_UserEmailConfigurationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_UserEmailConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailConfigurationView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.userEmailConfigurationInterface = [UserEmailConfiguration]::new().jinit_UserEmailConfiguration_0()
        $childNodeList = $node.getChildNodes_0()
        $userEmailEventsConfigurationNode = [DomSearchHelper]::getNodeNoThrow_2([UserEmailEventsConfigurationData]::NAME, $childNodeList)
        $userEmailEventsConfigurationView = [UserEmailEventsConfigurationView]::new().jinit_UserEmailEventsConfigurationView_1($userEmailEventsConfigurationNode)
        $this.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface_1($userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface_0())
        return $this
    }
    [object] jinit_UserEmailConfigurationView_1([object]$userEmailConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailConfigurationView()
        $this.userEmailConfigurationInterface = $userEmailConfigurationInterface_l
        return $this
    }
    [object] getEmailConfigurationInterface_0() {
        return $this.userEmailConfigurationInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $emailConfigurationMapping = [UserEmailConfigurationMapping]::new().jinit_UserEmailConfigurationMapping_1($this.userEmailConfigurationInterface)
        $hashMap = $emailConfigurationMapping.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [UserEmailConfigurationData]::NAME, $hashMap)
        $userEmailConfigurationInterface_l = $this.getEmailConfigurationInterface_0()
        $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface_l.getUserEmailEventsConfigurationInterface_0()
        $userEmailEventsConfigurationView = [UserEmailEventsConfigurationView]::new().jinit_UserEmailEventsConfigurationView_1($userEmailEventsConfigurationInterface)
        $node.appendChild_1($userEmailEventsConfigurationView.toXmlNode_1($document))
        return $node
        return $null
    }
}


