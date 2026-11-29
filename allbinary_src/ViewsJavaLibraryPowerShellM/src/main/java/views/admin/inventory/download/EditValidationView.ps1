# Generated Code Do Not Modify
# package views.admin.inventory.download

class EditValidationView : DownloadableInventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $downloadItemId = $null

    [void] initFields_EditValidationView() {
    }
    [object] jinit_EditValidationView_1($transformInfoInterface_l) {
        $this.jinit_DownloadableInventoryItemView_2($transformInfoInterface_l, [StringUtil]::getInstance_0().EMPTY_STRING)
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
        $this.downloadItemId = $hashMap.get_1([DownloadItemData]::ID)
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
            $vector = $downloadItemsEntity.getForItem_2($this.id, $this.downloadItemId)
            if (($vector.size_0() -ne 1)) {
                return $false
            }
            $this.downloadableItem = $vector.get_1(0)
        } else {
            return $false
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
        $downloadable = [JInteger]::parseInt_1($this.itemInterface.getDownloads_0())
        if (($downloadable -ne 0)) {
            if (([JR]::isNull($this.downloadableItem))) {
                $stringBuffer.append_1('DownloadableItem does not exist for item.<br />')
            }
        } else {
            $stringBuffer.append_1('Item should not have DownloadableItem.<br />')
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([DownloadableInventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


