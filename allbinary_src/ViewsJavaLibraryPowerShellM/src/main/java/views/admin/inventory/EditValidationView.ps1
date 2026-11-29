# Generated Code Do Not Modify
# package views.admin.inventory

class EditValidationView : InventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $id = $null

    [void] initFields_EditValidationView() {
    }
    [object] jinit_EditValidationView_1($transformInfoInterface_l) {
        $this.jinit_InventoryItemView_2($transformInfoInterface_l, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_EditValidationView()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $hashMap = [RequestParams]::new().jinit_RequestParams_1($this.request).toHashMap_0()
        if (([JR]::isNull($hashMap))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Request Params Found'))
        }
        $this.id = $hashMap.get_1($this.basicItemData.ID)
    }
    [object] isValid_0() {
        if ((([JR]::isNull($this.id)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.id)))) {
            return $false
        }
        $this.itemInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.id)
        if (([JR]::isNull($this.itemInterface))) {
            return $false
        }
        $downloadable = [JInteger]::parseInt_1($this.itemInterface.getDownloads_0())
        if (($downloadable -ne 0)) {
            $downloadItemsEntity = [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0()
            $this.downloadableItemVector = $downloadItemsEntity.getForItem_1($this.itemInterface.getId_0())
        }
        return $true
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
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ((([JR]::isNull($this.id)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.id)))) {
            $stringBuffer.append_1('Id is not valid.<br />')
        }
        if (([JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.id)))) {
            $stringBuffer.append_1('Item does not exist.<br />')
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([InventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


