# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store

class NoThirdPartyStore : ThirdPartyStore {

    [void] initFields_NoThirdPartyStore() {
    }
    [object] jinit_NoThirdPartyStore_0() {
        $this.jinit_ThirdPartyStore_1([StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_NoThirdPartyStore()
        return $this
    }
    [void] authorize_1($clientInformationInterface) {
        $this.setAuthorized_1($true)
    }
}


