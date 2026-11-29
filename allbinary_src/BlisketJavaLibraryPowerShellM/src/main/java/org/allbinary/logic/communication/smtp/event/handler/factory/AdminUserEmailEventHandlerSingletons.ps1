# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory

class AdminUserEmailEventHandlerSingletons : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailEventHandlerHashMap = $null
    static [object] $instance = $null

    static AdminUserEmailEventHandlerSingletons() {
        [AdminUserEmailEventHandlerSingletons]::instance = [AdminUserEmailEventHandlerSingletons]::new().jinit_AdminUserEmailEventHandlerSingletons_0()
    }

    [void] initFields_AdminUserEmailEventHandlerSingletons() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.userEmailEventHandlerHashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }
    static [object] getInstance_0() {
        return [AdminUserEmailEventHandlerSingletons]::instance
        return $null
    }
    [object] jinit_AdminUserEmailEventHandlerSingletons_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdminUserEmailEventHandlerSingletons()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] getInstance_2($abeClientInformation, $userEmailEventNameData) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET_INSTANCE)
        }
        $userEmailEventHandler = $this.userEmailEventHandlerHashMap.get_1($userEmailEventNameData)
        if (([JR]::isNull($userEmailEventHandler))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Creating New Named UserEmailEventHandler', $this, $this.commonStrings.GET_INSTANCE)
            }
            $userVector = [UserEntityFactory]::getInstance_0().getAdministrators_0()
            $newUserEmailEventHandler = [EmailEventHandlerUtil]::getInstance_0().getEventHandler_3($abeClientInformation, $userEmailEventNameData, $userVector)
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


