# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfiguration : JObject {
    static [string] $jinterfaces = ' ContextConfigurationInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $emailServerConfigurationInterface = $null

    [void] initFields_ContextConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ContextConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfiguration()
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'ContextConfiguration')
        $this.setEmailServerConfigurationInterface_1([EmailServerConfiguration]::new().jinit_EmailServerConfiguration_0())
        return $this
    }
    [object] jinit_ContextConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfiguration()
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'ContextConfiguration(HashMap)')
        $this.setEmailServerConfigurationInterface_1([EmailServerConfiguration]::new().jinit_EmailServerConfiguration_1($hashMap))
        return $this
    }
    [object] getEmailServerConfigurationInterface_0() {
        return $this.emailServerConfigurationInterface
        return $null
    }
    [void] setEmailServerConfigurationInterface_1($emailServerConfigurationInterface_l) {
        $this.emailServerConfigurationInterface = $emailServerConfigurationInterface_l
    }
}


