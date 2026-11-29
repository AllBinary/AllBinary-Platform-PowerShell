# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration

class LicenseRegistrationUtil : JObject {

    [void] initFields_LicenseRegistrationUtil() {
    }
    [object] jinit_LicenseRegistrationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseRegistrationUtil()
        return $this
    }
    static [void] process_2($abeClientInformation, $registrationId) {
        try {
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::put_3(([CommonLabels]::getInstance_0().START_LABEL + 'License Registration'), 'LicenseRegistrationUtil', $commonStrings.PROCESS)
            $registrationConfiguration = [RegistrationConfiguration]::getInstance_0()
            $registrationConfiguration.setRegistrationCode_1($registrationId)
            $registrationConfiguration.write_0()
            $hashtable = $abeClientInformation.toHashtable_0()
            $hashtable.put_2([RegistrationConfiguration]::getInstance_0().NAME, $registrationId)
            $hashtable.put_2('message', [SpecialMessageUtil]::getInstance_0().get_0())
            [XmlRpcRemoteLicenseRegistrationClient]::new().jinit_XmlRpcRemoteLicenseRegistrationClient_1($abeClientInformation).get_1($hashtable)
        } catch {
            $jcaughtN68330 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68330, [Exception])) {
                $e = $jcaughtN68330
            [PreLogUtil]::putOE_4('License Registration Exception', 'LicenseRegistrationUtil', 'License Registration', $e)
            } else {
                throw $jcaughtN68330
            }
        }
    }
}


