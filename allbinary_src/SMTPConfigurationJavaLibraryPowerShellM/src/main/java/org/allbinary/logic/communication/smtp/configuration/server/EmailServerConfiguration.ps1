# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfiguration : JObject {
    static [string] $jinterfaces = ' EmailServerConfigurationInterface '
    [object] $logUtil = $null
    [object] $accountName = $null
    [object] $password = $null
    [object] $smtpServer = $null

    [void] initFields_EmailServerConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EmailServerConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfiguration()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.setSmtpServer_1([StringUtil]::getInstance_0().EMPTY_STRING)
        return $this
    }
    [object] jinit_EmailServerConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfiguration()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, 'EmailServerConfiguration(HashMap)')
        }
        $this.setAccountName_1($hashMap.get_1([EmailServerConfigurationData]::ACCOUNT))
        $this.setPassword_1($hashMap.get_1([EmailServerConfigurationData]::PASSWORD))
        $this.setSmtpServer_1($hashMap.get_1([EmailServerConfigurationData]::SERVER))
        $this.log_0()
        return $this
    }
    [object] jinit_EmailServerConfiguration_3($account, $password_l, $server) {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfiguration()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, 'EmailServerConfiguration(HashMap)')
        }
        $this.setAccountName_1($account)
        $this.setPassword_1($password_l)
        $this.setSmtpServer_1($server)
        $this.log_0()
        return $this
    }
    [void] setSmtpServer_1($value) {
        $this.smtpServer = $value
    }
    [object] getSmtpServer_0() {
        return $this.smtpServer
        return $null
    }
    [object] getAccountName_0() {
        return $this.accountName
        return $null
    }
    [void] setAccountName_1($accountName_l) {
        $this.accountName = $accountName_l
    }
    [object] getPassword_0() {
        return $this.password
        return $null
    }
    [void] setPassword_1($password_l) {
        $this.password = $password_l
    }
    [void] log_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.toString_0(), $this, 'EmailServerConfiguration')
        }
    }
    [object] toString_0() {
        return (((((("Email Server Configuration:`n" + "Smtp Server: `n") + [JR]::str($this.getSmtpServer_0())) + "`nAccount Name: ") + [JR]::str($this.getAccountName_0())) + "`nPassword: ") + [JR]::str($this.getPassword_0()))
        return $null
    }
}


