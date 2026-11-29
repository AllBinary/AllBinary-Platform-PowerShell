# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler

class EmailEventHandlerUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static EmailEventHandlerUtil() {
        [EmailEventHandlerUtil]::instance = [EmailEventHandlerUtil]::new().jinit_EmailEventHandlerUtil_0()
    }

    [void] initFields_EmailEventHandlerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [EmailEventHandlerUtil]::instance
        return $null
    }
    [object] jinit_EmailEventHandlerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_EmailEventHandlerUtil()
        return $this
    }
    [object] getEventHandler_3($abeClientInformation, $userEmailEventNameData, $userVector) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Returning UserEmailEventHandler for ')
            $stringBuffer.appendint_1($userVector.size_0())
            $stringBuffer.append_1(' users.')
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getEventHandler')
        }
        $userEmailEventHandler = [UserEmailEventHandler]::new().jinit_UserEmailEventHandler_0()
        $userEmailEventHandler.addListener_1([LogUserEmailEventListenerModule]::new().jinit_LogUserEmailEventListenerModule_0())
        $size = $userVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userInterface = $userVector.get_1($index)
            $vector = [EmailEventHandlerUtil]::getUserEmailEventListenerVector_3($abeClientInformation, $userEmailEventNameData, $userInterface)
            $userEmailEventHandler.addListener_1($vector)
        }
        return $userEmailEventHandler
        return $null
    }
    static [object] getUserEmailEventListenerVector_3($abeClientInformation, $userEmailEventNameData, $userInterface) {
        $userConfigurationInterface = $userInterface.getUserConfigurationInterface_0()
        $userEmailConfigurationInterface = $userConfigurationInterface.getUserEmailConfigurationInterface_0()
        $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0()
        $userEmailEventListenerInterface = $userEmailEventsConfigurationInterface.getEventListener_3($abeClientInformation, $userEmailEventNameData, $userInterface)
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($userEmailEventListenerInterface)
        return $vector
        return $null
    }
}


