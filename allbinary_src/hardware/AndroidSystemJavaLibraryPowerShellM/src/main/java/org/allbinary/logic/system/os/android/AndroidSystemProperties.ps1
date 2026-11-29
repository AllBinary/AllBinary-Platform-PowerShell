# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android

class AndroidSystemProperties : JObject {
    [object] $commonStrings = $null
    static [object] $SINGLETON = $null

    static AndroidSystemProperties() {
        [AndroidSystemProperties]::SINGLETON = [AndroidSystemProperties]::new().jinit_AndroidSystemProperties_1([ResourceUtil]::getInstance_0().getContext_0())
    }

    [void] initFields_AndroidSystemProperties() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AndroidSystemProperties]::SINGLETON
        return $null
    }
    [object] jinit_AndroidSystemProperties_1($context) {
        $this.jinit_JObject_0()
        $this.initFields_AndroidSystemProperties()
        return $this
    }
    [object] getDeviceId_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getDeviceSoftwareVersion_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getLine1Number_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getNetworkCountryIso_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getNetworkOperator_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getNetworkOperatorName_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getSimCountryIso_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getSimOperator_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getSimOperatorName_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getSimSerialNumber_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getSubscriberId_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getVoiceMailAlphaTag_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getVoiceMailNumber_0() {
        return $this.commonStrings.DISABLE
        return $null
    }
    [object] getNetworkType_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getPhoneType_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getBoard_0() {
        return [Build]::BOARD
        return $null
    }
    [object] getBrand_0() {
        return [Build]::BRAND
        return $null
    }
    [object] getDevice_0() {
        return [Build]::DEVICE
        return $null
    }
    [object] getFingerprint_0() {
        return [Build]::FINGERPRINT
        return $null
    }
    [object] getHost_0() {
        return [Build]::HOST
        return $null
    }
    [object] getId_0() {
        return [Build]::ID
        return $null
    }
    [object] getModel_0() {
        return [Build]::MODEL
        return $null
    }
    [object] getProduct_0() {
        return [Build]::PRODUCT
        return $null
    }
    [object] getTags_0() {
        return [Build]::TAGS
        return $null
    }
    [object] getTime_0() {
        return [Build]::TIME
        return $null
    }
    [object] getType_0() {
        return [Build]::TYPE
        return $null
    }
    [object] getUser_0() {
        return [Build]::USER
        return $null
    }
}


