# Generated Code Do Not Modify
# package views.admin.storefront

class StoreFrontComponent : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $newStoreFrontInterface = $null

    [void] initFields_StoreFrontComponent() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontComponent_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_StoreFrontComponent()
        $this.newStoreFrontInterface = [StoreFront]::new().jinit_StoreFront_1($this.getPageContext_0().getRequest_0())
        if (([JR]::isNull($this.newStoreFrontInterface.getName_0()))) {
            $this.newStoreFrontInterface.setName_1($this.getWeblisketSession_0().getStoreName_0())
        }
        return $this
    }
    [object] view_0() {
        try {
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71117 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71117, [Exception])) {
                $e = $jcaughtN71117
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71117
            }
        }
        return $null
    }
}


