# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme

class ThemeCustomizerView : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $validationInterface = $null

    [void] initFields_ThemeCustomizerView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ThemeCustomizerView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_ThemeCustomizerView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.validationInterface)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN69790 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69790, [Exception])) {
                $e = $jcaughtN69790
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69790
            }
        }
        return $null
    }
}


