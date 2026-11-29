# Generated Code Do Not Modify
# package views.admin.inventory

class NewValidationView : InventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_NewValidationView() {
    }
    [object] jinit_NewValidationView_1($transformInfoInterface_l) {
        $this.jinit_InventoryItemView_2($transformInfoInterface_l, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_NewValidationView()
        $this.itemInterface = [BasicItem]::new().jinit_BasicItem_0()
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN70550 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70550, [Exception])) {
                $e = $jcaughtN70550
            return $false
            } else {
                throw $jcaughtN70550
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] validationInfo_0() {
        return 'Error Creating New Item'
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([InventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


