# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class InApplicationPurchaseFactory : JObject {
    static [object] $instance = $null

    static InApplicationPurchaseFactory() {
        [InApplicationPurchaseFactory]::instance = [InApplicationPurchaseFactory]::new().jinit_InApplicationPurchaseFactory_0()
    }

    [void] initFields_InApplicationPurchaseFactory() {
    }
    static [object] getInstance_0() {
        return [InApplicationPurchaseFactory]::instance
        return $null
    }
    [object] jinit_InApplicationPurchaseFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InApplicationPurchaseFactory()
        return $this
    }
    [void] init_2($anyType, $stateObject) {
    }
    [void] onCreate_2($anyType, $stateObject) {
    }
    [void] onStart_0() {
    }
    [void] onResult_3($requestCode, $resultCode, $data) {
    }
    [void] onSaveState_1($anyType) {
    }
    [void] onStop_0() {
    }
    [void] onDestroy_0() {
    }
    [void] purchase_1($lockableFeature) {
    }
    [object] isPurchased_1($lockableFeature) {
        return $false
        return $null
    }
    [void] add_1($lockableFeature) {
    }
    [object] getUserName_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] isEnabled_0() {
        return $false
        return $null
    }
}


