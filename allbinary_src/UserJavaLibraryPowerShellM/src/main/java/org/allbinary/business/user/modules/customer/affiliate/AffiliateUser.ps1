# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.affiliate

class AffiliateUser : User {
    [object] $affiliateSales = $null

    [void] initFields_AffiliateUser() {
    }
    [object] jinit_AffiliateUser_0() {
        $this.jinit_User_0()
        $this.initFields_AffiliateUser()
        $this.affiliateSales = [AffiliateSales]::new().jinit_AffiliateSales_0()
        return $this
    }
    [object] jinit_AffiliateUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_AffiliateUser()
        $this.affiliateSales = [AffiliateSales]::new().jinit_AffiliateSales_0()
        return $this
    }
    [void] validateSession_1($weblisketSession) {
        ([User]$this).validateSession_1($weblisketSession)
        $this.updateSession_1($weblisketSession)
    }
    [void] updateSession_1($weblisketSession) {
        $weblisketSession.setStoreName_1($this.getPermissions_0())
    }
    [object] isSessionValid_0() {
        return $this.affiliateSales.isValid_0()
        return $null
    }
}


