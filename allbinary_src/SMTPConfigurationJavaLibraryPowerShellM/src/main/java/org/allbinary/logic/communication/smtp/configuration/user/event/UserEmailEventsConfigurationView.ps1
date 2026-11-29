# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailEventsConfigurationInterface = $null

    [void] initFields_UserEmailEventsConfigurationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_UserEmailEventsConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventsConfigurationView()
        $this.userEmailEventsConfigurationInterface = [UserEmailEventsConfiguration]::new().jinit_UserEmailEventsConfiguration_0()
        $childNodeList = $node.getChildNodes_0()
        $emailEventConfigurationNodeVector = [DomSearchHelper]::getAllNodesNoThrow_2([UserEmailEventConfigurationData]::NAME, $childNodeList)
        $size = $emailEventConfigurationNodeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userEmailConfigurationNode = $emailEventConfigurationNodeVector.get_1($index)
            $userEmailEventConfigurationView = [UserEmailEventConfigurationView]::new().jinit_UserEmailEventConfigurationView_1($userEmailConfigurationNode)
            $this.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration_1($userEmailEventConfigurationView.getUserEmailEventConfigurationInterface_0())
        }
        return $this
    }
    [object] jinit_UserEmailEventsConfigurationView_1([object]$userEmailEventsConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventsConfigurationView()
        $this.userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface_l
        return $this
    }
    [object] getUserEmailEventsConfigurationInterface_0() {
        return $this.userEmailEventsConfigurationInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $userEmailConfigurationMapping = [UserEmailEventsConfigurationMapping]::new().jinit_UserEmailEventsConfigurationMapping_1($this.userEmailEventsConfigurationInterface)
        $node = $document.createElement_1([UserEmailEventsConfigurationData]::NAME)
        $emailEventHashMap = $this.getUserEmailEventsConfigurationInterface_0().getEventConfigurationHashMap_0()
        $set = $emailEventHashMap.keySet_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3(('Number Of Email Events Specified in file: ' + [JR]::str($set.size_0())), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $eventNameArray = $set.toArray_0()
        $size = $eventNameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $eventName = $eventNameArray[$index]
            $userEmailEventsConfigurationInterface_l = $emailEventHashMap.get_1($eventName)
            $userEmailEventConfigurationView = [UserEmailEventConfigurationView]::new().jinit_UserEmailEventConfigurationView_1($userEmailEventsConfigurationInterface_l)
            $node.appendChild_1($userEmailEventConfigurationView.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


