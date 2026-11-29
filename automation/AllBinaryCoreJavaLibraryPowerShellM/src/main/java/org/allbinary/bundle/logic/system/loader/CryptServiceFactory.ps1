# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader

class CryptServiceFactory : JObject {
    static [string] $jinterfaces = ' ServiceFactory '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $cryptService = $null

    [void] initFields_CryptServiceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.cryptService = [CryptService]::new().jinit_CryptService_0()
    }
    [object] jinit_CryptServiceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CryptServiceFactory()
        return $this
    }
    [object] getService_2($bundle, $registration) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getService')
        return $this.cryptService
        return $null
    }
    [void] ungetService_3($bundle, $registration, $service) {
    }
}


