# Generated Code Do Not Modify
# package tags.generic.address.shipping

class TaxAddressTag : StoreValidationTransformTag {

    [void] initFields_TaxAddressTag() {
    }
    [object] jinit_TaxAddressTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_TaxAddressTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.TaxValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.NewValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.AddTaxValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.UpdateTaxValidationView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67445 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67445, [LicensingException])) {
                $e = $jcaughtN67445
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TaxAddressTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67445, [Exception])) {
                $e = $jcaughtN67445
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TaxAddressTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67445
            }
        }
        return $null
    }
}


