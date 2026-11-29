# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.event.user

class UserEmailEventListenerModule : JObject {
    static [string] $jinterfaces = ' UserEmailEventListenerInterface '
    [object] $logUtil = $null
    [object] $userInterface = $null

    [void] initFields_UserEmailEventListenerModule() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserEmailEventListenerModule_1($userInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventListenerModule()
        $this.userInterface = $userInterface_l
        return $this
    }
    [void] onEmailSendFailure_1($emailEvent) {
        $to = $this.userInterface.getSecondaryEmail_0()
        $email = [BasicEmail]::new().jinit_BasicEmail_2($emailEvent.getEmailInfo_0(), $to)
        [EmailQueueFactory]::getInstance_0().offer_1($email.getEmail_0())
    }
    [void] onEmailSendRequest_1($emailEvent) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3(('Add Email To Que For Sending: ' + $emailEvent.toString_0()), $this, 'onEmailSendRequest')
        }
        $to = $this.userInterface.getMainEmail_0()
        $email = [BasicEmail]::new().jinit_BasicEmail_2($emailEvent.getEmailInfo_0(), $to)
        [EmailQueueFactory]::getInstance_0().offer_1($email.getEmail_0())
    }
}


