# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info

class StoreEmailInfo : BasicEmailInfo {
    [object] $logUtil = $null
    [object] $storeFrontInterface = $null

    [void] initFields_StoreEmailInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreEmailInfo_3($storeFrontInterface_l, $subject_l, $textBody_l) {
        $this.jinit_BasicEmailInfo_2($subject_l, $textBody_l)
        $this.initFields_StoreEmailInfo()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.storeFrontInterface = $storeFrontInterface_l
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $contextConfigurationInterface = $this.storeFrontInterface.getContextConfigurationInterface_0()
        $emailServerConfigurationInterface_l = $contextConfigurationInterface.getEmailServerConfigurationInterface_0()
        $this.setEmailServerConfigurationInterface_1($emailServerConfigurationInterface_l)
    }
}


