# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android

class AndroidOS : GenericOperatingSystem {
    [object] $stringBuffer = $null
    [object] $DEVICE_ID = $null
    [object] $DEVICE_SOFTWARE_VERSION = $null
    [object] $LINE_1_NUMBER = $null
    [object] $OUYA = $null

    [void] initFields_AndroidOS() {
        $this.stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $this.DEVICE_ID = 'DeviceId'
        $this.DEVICE_SOFTWARE_VERSION = 'DeviceSoftwareVersion'
        $this.LINE_1_NUMBER = 'Line1Number'
        $this.OUYA = 'ouya'
    }
    [object] jinit_AndroidOS_0() {
        $this.jinit_GenericOperatingSystem_0()
        $this.initFields_AndroidOS()
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -gt 10)) {
            $this.scalable = $true
        }
        $properties = [AndroidSystemProperties]::getInstance_0()
        $commonStrings = [CommonSeps]::getInstance_0()
        $this.stringBuffer.append_1($this.DEVICE_ID)
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getDeviceId_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1($this.DEVICE_SOFTWARE_VERSION)
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getDeviceSoftwareVersion_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1($this.LINE_1_NUMBER)
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getLine1Number_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('NetworkCountryIso')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getNetworkCountryIso_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('NetworkOperator')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getNetworkOperator_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('NetworkOperatorName')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getNetworkOperatorName_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('NetworkType')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.appendint_1($properties.getNetworkType_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('PhoneType')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.appendint_1($properties.getPhoneType_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('SimCountryIso')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getSimCountryIso_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('SimOperator')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getSimOperator_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('SimOperatorName')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getSimOperatorName_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('SimSerialNumber')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getSimSerialNumber_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('SubscriberId')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getSubscriberId_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('VoiceMailAlphaTag')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getVoiceMailAlphaTag_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        $this.stringBuffer.append_1('VoiceMailNumber')
        $this.stringBuffer.append_1($commonStrings.EQUALS)
        $this.stringBuffer.append_1($properties.getVoiceMailNumber_0())
        $this.stringBuffer.append_1($commonStrings.SPACE)
        return $this
    }
    [object] isOverScan_0() {
        $properties = [AndroidSystemProperties]::getInstance_0()
        if (($properties.getDevice_0().toLowerCase_0().indexOf_1($this.OUYA) -ge 0)) {
            return $true
        }
        return $false
        return $null
    }
    [object] getOverScanXPercent_0() {
        return 90
        return $null
    }
    [object] getOverScanYPercent_0() {
        return 90
        return $null
    }
    [object] toString_0() {
        $osBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $osBuffer.append_1(([GenericOperatingSystem]$this).toString_0())
        $osBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $osBuffer.append_1("Other System Info: `n")
        $osBuffer.append_1($this.stringBuffer.toString_0())
        return $osBuffer.toString_0()
        return $null
    }
}


