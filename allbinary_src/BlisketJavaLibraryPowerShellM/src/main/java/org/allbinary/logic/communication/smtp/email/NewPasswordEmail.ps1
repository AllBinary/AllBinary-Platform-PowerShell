# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.email

class NewPasswordEmail : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $userInterface = $null
    [object] $newPassword = $null

    [void] initFields_NewPasswordEmail() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_NewPasswordEmail_3($abeClientInformation_l, $userInterface_l, $newPassword_l) {
        $this.jinit_JObject_0()
        $this.initFields_NewPasswordEmail()
        $this.abeClientInformation = $abeClientInformation_l
        $this.userInterface = $userInterface_l
        $this.newPassword = $newPassword_l
        return $this
    }
    [void] process_0() {
        $this.notifyStoreAdmin_0()
        $this.notifyUser_0()
    }
    [void] notifyStoreAdmin_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('notifyStoreAdmin', $this, 'notifyStoreAdmin')
            }
            $emailSubject = ('New Password For User: ' + $this.userInterface.getUserName_0())
            $emailBody = ('New Password: ' + $this.newPassword)
            $basicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($emailSubject, $emailBody)
            $emailInfo = [EmailInfo]::new().jinit_EmailInfo_1($basicEmailInfo)
            $adminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, [UserEmailEventNameData]::NEWPASSWORD)
            $adminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::NEWPASSWORD, $emailInfo)
        } catch {
            $jcaughtN70752 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70752, [Exception])) {
                $e = $jcaughtN70752
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'emailAdmin', $e)
            }
            } else {
                throw $jcaughtN70752
            }
        }
    }
    [void] notifyUser_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Email User', $this, 'notifyUser()')
            }
            $subject = 'New Password'
            $body = ('New Password: ' + $this.newPassword)
            $basicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($subject, $body)
            $emailInfo = [EmailInfo]::new().jinit_EmailInfo_1($basicEmailInfo)
            $userEmailEventHandler = [UserEmailEventHandlerSingletons]::getInstance_0().getInstance_3($this.abeClientInformation, [UserEmailEventNameData]::NEWPASSWORD, $this.userInterface)
            $userEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::NEWPASSWORD, $emailInfo)
        } catch {
            $jcaughtN71413 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71413, [Exception])) {
                $e = $jcaughtN71413
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'notifyUser', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71413
            }
        }
    }
}


