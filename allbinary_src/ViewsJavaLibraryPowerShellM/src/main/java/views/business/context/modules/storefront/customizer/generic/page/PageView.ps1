# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.generic.page

class PageView : HttpStoreComponentView {
    [object] $logUtil = $null

    [void] initFields_PageView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PageView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_PageView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] view_0() {
        try {
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN69645 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69645, [Exception])) {
                $e = $jcaughtN69645
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69645
            }
        }
        return $null
    }
}


