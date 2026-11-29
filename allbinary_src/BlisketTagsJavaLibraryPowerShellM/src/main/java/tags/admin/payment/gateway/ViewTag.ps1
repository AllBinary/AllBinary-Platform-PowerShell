# Generated Code Do Not Modify
# package tags.admin.payment.gateway

class ViewTag : StoreValidationTransformTag {

    [void] initFields_ViewTag() {
    }
    [object] jinit_ViewTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_ViewTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation Gateway View')
                    $this.setObjectFile_1('views.admin.payment.gateway.GatewayValidationView')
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
            return [JR]::getStatic([ViewTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67382
            }
        }
        return $null
    }
}


