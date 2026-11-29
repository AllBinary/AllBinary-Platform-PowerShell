# Generated Code Do Not Modify
# package tags.admin.inventory

class InventoryTag : StoreValidationTransformTag {

    [void] initFields_InventoryTag() {
    }
    [object] jinit_InventoryTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_InventoryTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Add Inventory Item Validation View')
                    $this.setObjectFile_1('views.admin.inventory.AddFileValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Delete Inventory Item Validation View')
                    $this.setObjectFile_1('views.admin.inventory.DeleteFileValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Edit Inventory Item Validation View')
                    $this.setObjectFile_1('views.admin.inventory.EditValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('New Inventory Item Validation View')
                    $this.setObjectFile_1('views.admin.inventory.NewValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                    $this.setName_1('Update Inventory Item Validation View')
                    $this.setObjectFile_1('views.admin.inventory.UpdateFileValidationView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67719 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67719, [LicensingException])) {
                $e = $jcaughtN67719
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67719, [Exception])) {
                $e = $jcaughtN67719
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67719
            }
        }
        return $null
    }
}


