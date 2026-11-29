# Generated Code Do Not Modify
# package tags.generic.order

class OrderTag : StoreValidationTransformTag {

    [void] initFields_OrderTag() {
    }
    [object] jinit_OrderTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_OrderTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Basic Order View')
            $this.setObjectFile_1('views.generic.order.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67426 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67426, [Exception])) {
                $e = $jcaughtN67426
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67426
            }
        }
        return $null
    }
}


