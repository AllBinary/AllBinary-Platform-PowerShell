# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.log

class LogUserEmailEventListenerModule : JObject {
    static [string] $jinterfaces = ' UserEmailEventListenerInterface '
    [object] $logUtil = $null

    [void] initFields_LogUserEmailEventListenerModule() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LogUserEmailEventListenerModule_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogUserEmailEventListenerModule()
        return $this
    }
    [void] onEmailSendRequest_1($userEmailInfoEvent) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $message = ("Logging EmailEvent - Temporary Listener for debugging.`n`n" + $userEmailInfoEvent.toString_0())
            $this.logUtil.putF_3($message, $this, 'onEmailSendRequest')
        }
    }
}


