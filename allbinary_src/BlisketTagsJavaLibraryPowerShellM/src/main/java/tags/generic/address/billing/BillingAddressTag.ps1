# Generated Code Do Not Modify
# package tags.generic.address.billing

class BillingAddressTag : StoreValidationTransformTag {

    [void] initFields_BillingAddressTag() {
    }
    [object] jinit_BillingAddressTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_BillingAddressTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.ValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.EditValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.NewValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.AddValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.DeleteValidationView')
                } elseif (($this.getCommand_0().compareTo_1([BillingAddressData]::SELECT) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.SelectValidationView')
                } elseif (($this.getCommand_0().compareTo_1([BillingAddressData]::SETTOSHIPPINGADDRESS) -eq 0)) {
                    $this.setName_1('Basic Billing Address View')
                    $this.setObjectFile_1('views.generic.address.billing.SetValidationView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67859 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67859, [LicensingException])) {
                $e = $jcaughtN67859
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BillingAddressTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67859, [Exception])) {
                $e = $jcaughtN67859
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BillingAddressTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67859
            }
        }
        return $null
    }
}


