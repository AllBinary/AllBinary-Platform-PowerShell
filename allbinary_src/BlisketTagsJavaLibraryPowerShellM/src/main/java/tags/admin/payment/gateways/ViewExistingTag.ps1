# Generated Code Do Not Modify
# package tags.admin.payment.gateways

class ViewExistingTag : StoreValidationTransformTag {

    [void] initFields_ViewExistingTag() {
    }
    [object] jinit_ViewExistingTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_ViewExistingTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation User View')
                    $this.setObjectFile_1('views.admin.payment.gateways.SelectExistingValidationView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67382 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67382, [Exception])) {
                $e = $jcaughtN67382
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ViewExistingTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67382
            }
        }
        return $null
    }
}


