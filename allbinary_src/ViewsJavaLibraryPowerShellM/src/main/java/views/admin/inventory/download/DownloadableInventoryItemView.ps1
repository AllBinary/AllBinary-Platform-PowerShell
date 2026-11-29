# Generated Code Do Not Modify
# package views.admin.inventory.download

class DownloadableInventoryItemView : HttpStoreComponentView {
    static [string] $jinterfaces = ' RequestMapInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $itemInterface = $null
    [object] $downloadableItem = $null
    [object] $requestHashMap = $null
    static [object] $TYPE_ID = 11

    [void] initFields_DownloadableInventoryItemView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_DownloadableInventoryItemView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_DownloadableInventoryItemView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [object] jinit_DownloadableInventoryItemView_2($transformInfoInterface_l, $empty) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_DownloadableInventoryItemView()
        $this.request = $this.getPageContext_0().getRequest_0()
        return $this
    }
    [object] getTypeId_0() {
        return [DownloadableInventoryItemView]::TYPE_ID
        return $null
    }
    [void] getFormData_0() {
        $this.setRequestHashMap_1([MultipartRequestParams]::new().jinit_MultipartRequestParams_1($this.request).toHashMap_0())
        $this.id = $this.getRequestHashMap_0().get_1($this.basicItemData.ID)
    }
    [void] addDomNodeInterfaces_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if ((-not [JR]::isNull($this.downloadableItem))) {
            $vector.add_1([DownloadableItemView]::new().jinit_DownloadableItemView_1($this.downloadableItem))
        }
        $this.addDomNodeInterface_1([BasicItemView]::new().jinit_BasicItemView_2($this.itemInterface, $vector))
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN77154 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77154, [Exception])) {
                $e = $jcaughtN77154
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77154
            }
        }
        return $null
    }
    [void] processFile_1($fileItem) {
        $fileName = $fileItem.getName_0()
        $fullPath = $this.getItemFilePath_0()
        $itemResourceFile = [AbFile]::createAbFile_1($fullPath)
        $itemResourceFile.mkdir_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($fullPath)
        $stringBuffer.append_1($fileName)
        $this.logUtil.putF_3(('FileName: ' + $fileName), $this, 'processFile()')
        $file = [AbFile]::createAbFile_1($stringBuffer.toString_0())
        $this.logUtil.putF_3($file.getPath_0(), $this, 'processFiles()')
        $file.createNewFile_0()
        $byteArray = $fileItem.get_0()
        [FileUtil]::getInstance_0().write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray), $file)
    }
    [void] unzip_1($fileItem) {
        $fileName = $fileItem.getName_0()
        $fullPath = $this.getItemFilePath_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($fullPath)
        $stringBuffer.append_1($fileName)
        $this.logUtil.putF_3(('FileName: ' + $fileName), $this, 'unzip()')
        $file = [AbFile]::createAbFile_1($stringBuffer.toString_0())
        $this.logUtil.putF_3($file.getPath_0(), $this, 'unzip()')
        [ZipFileUtil]::getInstance_0().unzip_3($fullPath, $file, $fileName)
    }
    [object] getItemFilePath_0() {
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
        $filePathData = [FilePathData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
        $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0())
        $stringBuffer.append_1($this.itemInterface.getCategory_0())
        $stringBuffer.appendchar_1($filePathData.SEPARATORCHAR)
        $stringBuffer.append_1($this.itemInterface.getId_0())
        $stringBuffer.appendchar_1($filePathData.SEPARATORCHAR)
        $stringBuffer.append_1($this.downloadableItem.getId_0())
        $stringBuffer.appendchar_1($filePathData.SEPARATORCHAR)
        return $stringBuffer.toString_0()
        return $null
    }
    [void] setRequestHashMap_1($requestHashMap_l) {
        $this.requestHashMap = $requestHashMap_l
    }
    [object] getRequestHashMap_0() {
        return $this.requestHashMap
        return $null
    }
    [object] getDownloadableItem_0() {
        return $this.downloadableItem
        return $null
    }
}


