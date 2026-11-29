# Generated Code Do Not Modify
# package views.admin.inventory.download

class DeleteFileValidationView : DownloadableInventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $downloadItemId = $null

    [void] initFields_DeleteFileValidationView() {
    }
    [object] jinit_DeleteFileValidationView_1($transformInfoInterface_l) {
        $this.jinit_DownloadableInventoryItemView_2($transformInfoInterface_l, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_DeleteFileValidationView()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $hashMap = [RequestParams]::new().jinit_RequestParams_1($this.request).toHashMap_0()
        if (([JR]::isNull($hashMap))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Request Params Found'))
        }
        $this.id = $hashMap.get_1($this.basicItemData.ID)
        $this.downloadItemId = $hashMap.get_1([DownloadItemData]::ID)
    }
    [object] isValid_0() {
        try {
            if ((([JR]::isNull($this.id)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.id)))) {
                return $false
            }
            $inventoryEntity = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $this.itemInterface = $inventoryEntity.getItem_1($this.id)
            if (([JR]::isNull($this.itemInterface))) {
                return $false
            }
            $downloadItemsEntity = [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0()
            $vector = $downloadItemsEntity.getForItem_2($this.id, $this.downloadItemId)
            if (($vector.size_0() -ne 1)) {
                return $false
            }
            return $true
        } catch {
            $jcaughtN74315 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74315, [Exception])) {
                $e = $jcaughtN74315
            return $false
            } else {
                throw $jcaughtN74315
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
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((([JR]::isNull($this.id)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.id)))) {
                $stringBuffer.append_1('Id is not valid.<br />')
            }
            if (([JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.id)))) {
                $stringBuffer.append_1('Item does not exist.<br />')
            }
            $downloadItemsEntity = [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0()
            $vector = $downloadItemsEntity.getForItem_2($this.id, $this.downloadItemId)
            if (($vector.size_0() -eq 0)) {
                $stringBuffer.append_1('DownloadItem does not exist.<br />')
            }
            if (($vector.size_0() -gt 1)) {
                $stringBuffer.append_1('To Many DownloadItems exist.<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN74942 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74942, [Exception])) {
                $e = $jcaughtN74942
            return 'Unkown Validation Error.<br />'
            } else {
                throw $jcaughtN74942
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([DownloadableInventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


