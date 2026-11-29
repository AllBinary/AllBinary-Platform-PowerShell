# Generated Code Do Not Modify
# package tags.generic.basket

class MiniBasketTag : StoreValidationTransformTag {

    [void] initFields_MiniBasketTag() {
    }
    [object] jinit_MiniBasketTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_MiniBasketTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Mini Basket View')
            $this.setObjectFile_1('views.generic.basket.mini.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67436 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67436, [LicensingException])) {
                $e = $jcaughtN67436
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([MiniBasketTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67436, [Exception])) {
                $e = $jcaughtN67436
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([MiniBasketTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67436
            }
        }
        return $null
    }
}


