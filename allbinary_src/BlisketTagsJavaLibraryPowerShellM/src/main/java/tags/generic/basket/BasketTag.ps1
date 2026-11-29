# Generated Code Do Not Modify
# package tags.generic.basket

class BasketTag : StoreValidationTransformTag {

    [void] initFields_BasketTag() {
    }
    [object] jinit_BasketTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_BasketTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Basic Basket View')
            $this.setObjectFile_1('views.generic.basket.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67377 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67377, [Exception])) {
                $e = $jcaughtN67377
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BasketTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67377
            }
        }
        return $null
    }
}


