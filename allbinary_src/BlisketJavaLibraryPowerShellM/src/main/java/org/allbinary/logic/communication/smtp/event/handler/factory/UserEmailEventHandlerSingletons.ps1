# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory

class UserEmailEventHandlerSingletons : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailEventHandlerHashMap = $null
    static [object] $instance = $null

    static UserEmailEventHandlerSingletons() {
        [UserEmailEventHandlerSingletons]::instance = [UserEmailEventHandlerSingletons]::new().jinit_UserEmailEventHandlerSingletons_0()
    }

    [void] initFields_UserEmailEventHandlerSingletons() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.userEmailEventHandlerHashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }
    static [object] getInstance_0() {
        return [UserEmailEventHandlerSingletons]::instance
        return $null
    }
    [object] jinit_UserEmailEventHandlerSingletons_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventHandlerSingletons()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] getInstance_3($abeClientInformation, $userEmailEventNameData, $userInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET_INSTANCE)
        }
        $userEmailEventHandler = $this.userEmailEventHandlerHashMap.get_1($userEmailEventNameData)
        if (([JR]::isNull($userEmailEventHandler))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Creating New Named UserEmailEventHandler', $this, $this.commonStrings.GET_INSTANCE)
            }
            $newUserEmailEventHandler = [UserEmailEventHandler]::new().jinit_UserEmailEventHandler_0()
            $vector = [EmailEventHandlerUtil]::getUserEmailEventListenerVector_3($abeClientInformation, $userEmailEventNameData, $userInterface)
            $newUserEmailEventHandler.addListener_1($vector)
            $newUserEmailEventHandler.addListener_1([LogUserEmailEventListenerModule]::new().jinit_LogUserEmailEventListenerModule_0())
            $this.userEmailEventHandlerHashMap.put_2($userEmailEventNameData, $newUserEmailEventHandler)
            return $newUserEmailEventHandler
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Returning existing UserEmailEventHandler', $this, $this.commonStrings.GET_INSTANCE)
            }
            return $userEmailEventHandler
        }
        return $null
    }
}


