# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class AbeClientInformation : ClientInformation {
    [object] $logUtil = $null

    [void] initFields_AbeClientInformation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AbeClientInformation_4($name_l, $version_l, $specialName_l, $shortName_l) {
        $this.jinit_ClientInformation_4($name_l, $version_l, $specialName_l, $shortName_l)
        $this.initFields_AbeClientInformation()
        return $this
    }
    [void] init_0() {
        try {
            $this.setOperatingSystemInterface_1([OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0())
            $licenseInitInfo = [LicenseInitInfoUtil]::getInstance_0().read_0()
            $this.setLicenseId_1($licenseInitInfo.getLicenseId_0())
            $this.setLicenseServers_1($licenseInitInfo.getServerList_0())
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if ($stringValidationUtil.isEmpty_1($this.getLicenseId_0())) {
                $NONE = 'No License Id'
                $this.setLicenseId_1($NONE)
            }
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Special Name: ').append_1($this.getSpecialName_0()).toString_0(), $this, $commonStrings.CONSTRUCTOR)
        } catch {
            $jcaughtN67786 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67786, [Exception])) {
                $e = $jcaughtN67786
            $logUtil_l = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil_l.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67786
            }
        }
    }
}


