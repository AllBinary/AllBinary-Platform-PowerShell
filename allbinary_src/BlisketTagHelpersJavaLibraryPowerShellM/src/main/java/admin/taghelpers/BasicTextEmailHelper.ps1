# Generated Code Do Not Modify
# package admin.taghelpers

class BasicTextEmailHelper : TagHelper {
    [object] $abeClientInformation = $null
    [object] $hashMap = $null
    [object] $pageContext = $null

    [void] initFields_BasicTextEmailHelper() {
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_BasicTextEmailHelper_2($hashMap_l, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_BasicTextEmailHelper()
        $this.pageContext = $pageContext_l
        $this.hashMap = $hashMap_l
        return $this
    }
    [void] send_0() {
        $adminEmailSubject = $this.hashMap.get_1('Subject')
        $adminEmailTextBody = $this.hashMap.get_1('Body')
        $adminBasicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody)
        $adminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($adminBasicEmailInfo)
        $adminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, [UserEmailEventNameData]::INSTALLER)
        $adminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::INSTALLER, $adminEmailInfo)
    }
}


