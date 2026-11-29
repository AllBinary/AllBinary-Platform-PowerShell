# Generated Code Do Not Modify
# package views.admin.inventory

class InventoryItemView : HttpStoreComponentView {
    static [string] $jinterfaces = ' RequestMapInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $imageFileName = $null
    [object] $mediaData = $null
    [object] $itemInterface = $null
    [object] $downloadableItemVector = $null
    [object] $requestHashMap = $null
    static [object] $TYPE_ID = 10

    [void] initFields_InventoryItemView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_InventoryItemView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_InventoryItemView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [object] jinit_InventoryItemView_2($transformInfoInterface_l, $empty) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_InventoryItemView()
        $this.request = $this.getPageContext_0().getRequest_0()
        return $this
    }
    [object] getTypeId_0() {
        return [InventoryItemView]::TYPE_ID
        return $null
    }
    [void] getFormData_0() {
        $this.setRequestHashMap_1([MultipartRequestParams]::new().jinit_MultipartRequestParams_1($this.request).toHashMap_0())
        $imageFileItemObject = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
        if ([HttpFileUploadUtil]::getInstance_0().isValid_1($imageFileItemObject)) {
            $fileItem = $imageFileItemObject
            if (((-not [JR]::isNull($fileItem)) -and ($fileItem.getSize_0() -gt 1))) {
                $this.imageFileName = [HttpRequestUtil]::getInstance_0().generateFileName_1($fileItem.getName_0())
                $pathData = [AbPathData]::getInstance_0()
                $pathUtil = [PathUtil]::getInstance_0()
                $this.mediaData = [MediaData]::get_1($pathData.getExtension_1($this.imageFileName))
                $this.imageFileName = $pathUtil.getWithoutExtension_1($this.imageFileName)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Uploaded File Data: ')
                    $stringBuffer.append_1($this.imageFileName)
                    $stringBuffer.append_1(' Extension: ')
                    $stringBuffer.append_1($this.mediaData.getName_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getFormData()')
                }
            }
        }
        $this.itemInterface = [BasicItem]::new().jinit_BasicItem_1($this.getRequestHashMap_0())
    }
    [void] addDomNodeInterfaces_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $downloadableItem = $null
        $size = $this.downloadableItemVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $downloadableItem = $this.downloadableItemVector.get_1($index)
            $vector.add_1([DownloadableItemView]::new().jinit_DownloadableItemView_1($downloadableItem))
        }
        $this.addDomNodeInterface_1([BasicItemView]::new().jinit_BasicItemView_2($this.itemInterface, $vector))
    }
    [object] getItemInterface_0() {
        return $this.itemInterface
        return $null
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN76818 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76818, [Exception])) {
                $e = $jcaughtN76818
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76818
            }
        }
        return $null
    }
    [void] processImageFiles_0() {
        $set = $this.getRequestHashMap_0().keySet_0()
        $fieldNameArray = $set.toArray_0()
        $size = $fieldNameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $fieldName = $fieldNameArray[$index]
            if (($fieldName.compareTo_1($this.basicItemData.IMAGE) -eq 0)) {
                $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
                $inventoryUploadMediaUtil = [InventoryUploadMediaUtil]::new().jinit_InventoryUploadMediaUtil_2($storeFrontInterface, $this.itemInterface)
                $fileItem = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
                $this.itemInterface = $inventoryUploadMediaUtil.saveFiles_3($fileItem.get_0(), $this.imageFileName, $this.mediaData)
            }
        }
    }
    [void] setRequestHashMap_1($requestHashMap_l) {
        $this.requestHashMap = $requestHashMap_l
    }
    [object] getRequestHashMap_0() {
        return $this.requestHashMap
        return $null
    }
}


