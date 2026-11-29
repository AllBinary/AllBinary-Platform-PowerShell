# Generated Code Do Not Modify
# package tags.generic.shipping

class ShippingMethodsTag : StoreValidationTransformTag {

    [void] initFields_ShippingMethodsTag() {
    }
    [object] jinit_ShippingMethodsTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_ShippingMethodsTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                $this.setName_1('Basic Shipping View')
                $this.setObjectFile_1('views.generic.shipping.ValidationView')
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67440 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67440, [LicensingException])) {
                $e = $jcaughtN67440
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingMethodsTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67440, [Exception])) {
                $e = $jcaughtN67440
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingMethodsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67440
            }
        }
        return $null
    }
}


