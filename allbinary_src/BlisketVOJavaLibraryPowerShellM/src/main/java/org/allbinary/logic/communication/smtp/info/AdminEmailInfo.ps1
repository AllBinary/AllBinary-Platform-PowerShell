# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info

class AdminEmailInfo : BasicEmailInfo {
    [object] $logUtil = $null

    [void] initFields_AdminEmailInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdminEmailInfo_2($subject_l, $textBody_l) {
        $this.jinit_BasicEmailInfo_2($subject_l, $textBody_l)
        $this.initFields_AdminEmailInfo()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $adminConfigurationInterface = [AdminConfiguration]::new().jinit_AdminConfiguration_0()
        $contextConfigurationInterface = $adminConfigurationInterface.getContextConfigurationInterface_0()
        $emailServerConfigurationInterface_l = $contextConfigurationInterface.getEmailServerConfigurationInterface_0()
        $this.setEmailServerConfigurationInterface_1($emailServerConfigurationInterface_l)
    }
}


