# Generated Code Do Not Modify
# package tags.generic.address.shipping

class ShippingAddressTag : StoreValidationTransformTag {
    [object] $value = $null

    [void] initFields_ShippingAddressTag() {
    }
    [object] jinit_ShippingAddressTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_ShippingAddressTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.ViewShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.EditShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.NewShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.AddShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.DeleteShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1([ShippingAddressData]::SELECT) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.SelectShippingAddressesView')
                } elseif (($this.getCommand_0().compareTo_1([ShippingAddressData]::SETTOBILLINGADDRESS) -eq 0)) {
                    $this.setName_1('Basic Shipping Address View')
                    $this.setObjectFile_1('views.generic.address.shipping.SetShippingAddressesView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67880 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67880, [LicensingException])) {
                $e = $jcaughtN67880
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingAddressTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67880, [Exception])) {
                $e = $jcaughtN67880
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingAddressTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67880
            }
        }
        return $null
    }
}


