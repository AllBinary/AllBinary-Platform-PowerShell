# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory

class StoreAdminUserEmailEventHandlerSingletons : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailEventHandlerHashMap = $null
    static [object] $instance = $null

    static StoreAdminUserEmailEventHandlerSingletons() {
        [StoreAdminUserEmailEventHandlerSingletons]::instance = [StoreAdminUserEmailEventHandlerSingletons]::new().jinit_StoreAdminUserEmailEventHandlerSingletons_0()
    }

    [void] initFields_StoreAdminUserEmailEventHandlerSingletons() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.userEmailEventHandlerHashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }
    static [object] getInstance_0() {
        return [StoreAdminUserEmailEventHandlerSingletons]::instance
        return $null
    }
    [object] jinit_StoreAdminUserEmailEventHandlerSingletons_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreAdminUserEmailEventHandlerSingletons()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] getInstance_3($userEmailEventNameData, $abeClientInformation, $storeFrontInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET_INSTANCE)
        }
        $userEmailEventHandler = $this.userEmailEventHandlerHashMap.get_1($userEmailEventNameData)
        if (([JR]::isNull($userEmailEventHandler))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Creating New Named UserEmailEventHandler', $this, $this.commonStrings.GET_INSTANCE)
            }
            $userVector = [UserEntityFactory]::getInstance_0().getStoreManagers_1($storeFrontInterface)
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


