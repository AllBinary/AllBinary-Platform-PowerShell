# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration

class RegistrationConfiguration : JObject {
    [object] $registrationCode = $null
    [object] $NAME = $null
    static [object] $SINGLETON = $null

    static RegistrationConfiguration() {
        [RegistrationConfiguration]::SINGLETON = [RegistrationConfiguration]::new().jinit_RegistrationConfiguration_0()
    }

    [void] initFields_RegistrationConfiguration() {
        $this.registrationCode = 'No Registration Code'
        $this.NAME = 'registrationid'
    }
    [object] jinit_RegistrationConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_RegistrationConfiguration()
        return $this
    }
    static [object] getInstance_0() {
        return [RegistrationConfiguration]::SINGLETON
        return $null
    }
    [void] read_0() {
    }
    [void] write_0() {
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('Registration Code: ').append_1($this.getRegistrationCode_0()).toString_0()
        return $null
    }
    [void] setRegistrationCode_1($registrationCode_l) {
        $this.registrationCode = $registrationCode_l
    }
    [object] getRegistrationCode_0() {
        return $this.registrationCode
        return $null
    }
}


