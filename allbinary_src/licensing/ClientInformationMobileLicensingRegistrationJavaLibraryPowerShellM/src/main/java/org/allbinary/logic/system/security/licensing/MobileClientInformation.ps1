# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class MobileClientInformation : AbeClientInformation {
    static [object] $DESC = 'Mobile'
    static [object] $ANDROID_DESC = $null

    static MobileClientInformation() {
        [MobileClientInformation]::ANDROID_DESC = ('Android' + [MobileClientInformation]::DESC)
    }

    [void] initFields_MobileClientInformation() {
    }
    [object] jinit_MobileClientInformation_4($name_l, $version_l, $specialName_l, $shortName_l) {
        $this.jinit_AbeClientInformation_4($name_l, $version_l, [StringMaker]::new().jinit_StringMaker_0().append_1($specialName_l).append_1([CommonSeps]::getInstance_0().SPACE).append_1([PartnerIdentifierFileUtil]::getInstance_0().get_0()).toString_0(), $shortName_l)
        $this.initFields_MobileClientInformation()
        $string = $this.getSpecialName_0()
        $number = $string.substring_1([JR]::i32($string.length_0() - 1))
        if (([JR]::isNull([JInteger]::getInteger_1($number)))) {
            $this.setHardSale_1($false)
        }
        $commonStrings = [CommonStrings]::getInstance_0()
        if ($this.isHardSale_0()) {
            $this.logUtil.putF_3('Use Hard Coded Selling', $this, $commonStrings.CONSTRUCTOR)
        } else {
            $this.logUtil.putF_3('Don''t Use Hard Coded Selling', $this, $commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] toHashtable_0() {
        $hashtable = ([AbeClientInformation]$this).toHashtable_0()
        $registrationConfiguration = [RegistrationConfiguration]::getInstance_0()
        $hashtable.put_2($registrationConfiguration.NAME, $registrationConfiguration.getRegistrationCode_0())
        return $hashtable
        return $null
    }
}


