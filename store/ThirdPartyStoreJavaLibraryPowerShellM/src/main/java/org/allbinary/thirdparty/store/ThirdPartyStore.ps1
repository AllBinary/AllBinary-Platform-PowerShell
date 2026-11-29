# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store

class ThirdPartyStore : JObject {
    [object] $authorized = $false
    [object] $name = $null

    [void] initFields_ThirdPartyStore() {
    }
    [object] jinit_ThirdPartyStore_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_ThirdPartyStore()
        $this.name = $name_l
        return $this
    }
    [void] authorize_1($clientInformationInterface) {
    }
    [object] isAuthorized_0() {
        return $this.authorized
        return $null
    }
    [void] setAuthorized_1($authorized_l) {
        $this.authorized = $authorized_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


