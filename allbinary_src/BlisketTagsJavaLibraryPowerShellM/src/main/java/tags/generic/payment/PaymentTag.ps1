# Generated Code Do Not Modify
# package tags.generic.payment

class PaymentTag : StoreValidationTransformTag {

    [void] initFields_PaymentTag() {
    }
    [object] jinit_PaymentTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_PaymentTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Basic Payment View')
            $this.setObjectFile_1('views.generic.payment.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (((($this.getCommand_0().compareTo_1([PaymentData]::VIEW) -eq 0) -or ($this.getCommand_0().compareTo_1([PaymentData]::CHANGE) -eq 0)) -or ($this.getCommand_0().compareTo_1([PaymentData]::ADDNEW) -eq 0))) {
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    return $this.EVAL_BODY_INCLUDE
                } elseif (($this.getCommand_0().compareTo_1([PaymentData]::SELECT) -eq 0)) {
                    return $this.EVAL_BODY_INCLUDE
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67529 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67529, [LicensingException])) {
                $e = $jcaughtN67529
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67529, [Exception])) {
                $e = $jcaughtN67529
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67529
            }
        }
        return $null
    }
}


