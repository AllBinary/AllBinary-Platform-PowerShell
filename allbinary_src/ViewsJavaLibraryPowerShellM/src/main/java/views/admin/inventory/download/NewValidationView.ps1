# Generated Code Do Not Modify
# package views.admin.inventory.download

class NewValidationView : DownloadableInventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_NewValidationView() {
    }
    [object] jinit_NewValidationView_1($transformInfoInterface_l) {
        $this.jinit_DownloadableInventoryItemView_2($transformInfoInterface_l, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_NewValidationView()
        $this.itemInterface = [BasicItem]::new().jinit_BasicItem_0()
        $this.downloadableItem = [DownloadableItem]::new().jinit_DownloadableItem_1($this.itemInterface.getId_0())
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN70554 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70554, [Exception])) {
                $e = $jcaughtN70554
            return $false
            } else {
                throw $jcaughtN70554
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
        return 'Error Creating New Downloadable Item'
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([DownloadableInventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


