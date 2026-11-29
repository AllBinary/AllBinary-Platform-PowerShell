# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css

class CssCustomizerView : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $styleValidationInterface = $null

    [void] initFields_CssCustomizerView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CssCustomizerView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_CssCustomizerView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.styleValidationInterface)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN69799 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69799, [Exception])) {
                $e = $jcaughtN69799
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69799
            }
        }
        return $null
    }
}


