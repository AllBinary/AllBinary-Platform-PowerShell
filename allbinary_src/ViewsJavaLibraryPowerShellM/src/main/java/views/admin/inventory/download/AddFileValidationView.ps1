# Generated Code Do Not Modify
# package views.admin.inventory.download

class AddFileValidationView : DownloadableInventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    static [object] $ADDPRODUCT = 'Finish'
    static [object] $ADDANOTHERDOWNLOADABLE = 'Add Another'

    [void] initFields_AddFileValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_AddFileValidationView_1($transformInfoInterface_l) {
        $this.jinit_DownloadableInventoryItemView_1($transformInfoInterface_l)
        $this.initFields_AddFileValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $command = $this.getRequestHashMap_0().get_1([GLOBALS2]::ADMINCOMMAND)
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($command) -or ((($command.compareTo_1([AddFileValidationView]::ADDPRODUCT) -ne 0) -and ($command.compareTo_1([AddFileValidationView]::ADDANOTHERDOWNLOADABLE) -ne 0))))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Invalid AdminCommand=' + $command), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            try {
                $inventoryEntity = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
                $this.itemInterface = $inventoryEntity.getItem_1($this.id)
            } catch {
                $jcaughtN78470 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN78470, [MoneyException])) {
                    $e = $jcaughtN78470
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.put_4('Existing Item With MoneyException', $this, $this.commonStrings.IS_VALID, $e)
                }
                } else {
                    throw $jcaughtN78470
                }
            }
            if (([JR]::isNull($this.itemInterface))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Item Does Not Exist', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if (([JR]::eq([BasicItemValidation]::new().jinit_BasicItemValidation_1($this.itemInterface).isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('BasicItem is not valid', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
            $fullCategory = [StringMaker]::new().jinit_StringMaker_0().append_1([URLGLOBALS]::getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1($this.itemInterface.getCategory_0()).toString_0()
            $categoryFile = [AbFile]::createAbFile_1($fullCategory)
            if ((-not $categoryFile.isDirectory_0())) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Category Does Not Exist: ' + $fullCategory), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $downloadableFileObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::FILE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($downloadableFileObject)) {
                $fileItem = $downloadableFileObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                [HttpFileUploadUtil]::log_1($fileItem)
                if (([JR]::eq($this.isValid_2($fileName, $size), $false))) {
                    return $false
                } else {
                    $this.processFile_1($fileItem)
                    $this.getRequestHashMap_0().put_2([DownloadItemData]::SIZE, [JLong]::toString_1($size))
                }
            } else {
                $this.getRequestHashMap_0().remove_1([DownloadItemData]::FILE)
            }
            $licenseFileObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::LICENSE_FILE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($licenseFileObject)) {
                $fileItem = $licenseFileObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                [HttpFileUploadUtil]::log_1($fileItem)
                if (([JR]::eq($this.isValid_2($fileName, $size), $false))) {
                } else {
                    $this.processFile_1($fileItem)
                }
            } else {
                $this.getRequestHashMap_0().remove_1([DownloadItemData]::LICENSE_FILE)
            }
            $extraFilesObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::EXTRA_FILES)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($extraFilesObject)) {
                $fileItem = $extraFilesObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                [HttpFileUploadUtil]::log_1($fileItem)
                if (([JR]::eq($this.isValid_2($fileName, $size), $false))) {
                } else {
                    $this.processFile_1($fileItem)
                    $this.unzip_1($fileItem)
                }
            } else {
                $this.getRequestHashMap_0().remove_1([DownloadItemData]::EXTRA_FILES)
            }
            $hashMap = $this.getRequestHashMap_0()
            $hashMap.put_2($this.basicItemData.ID, $this.itemInterface.getId_0())
            $licenseObject = $hashMap.get_1([DownloadItemData]::LICENSE_FILE)
            if ((-not [JR]::isNull($licenseObject))) {
                $hashMap.put_2([DownloadItemData]::LICENSE_FILE, ($licenseObject).getName_0())
            } else {
                $hashMap.put_2([DownloadItemData]::LICENSE_FILE, [StringUtil]::getInstance_0().EMPTY_STRING)
            }
            $fileObject = $hashMap.get_1([DownloadItemData]::FILE)
            if ((-not [JR]::isNull($fileObject))) {
                $hashMap.put_2([DownloadItemData]::FILE, ($fileObject).getName_0())
            } else {
                $hashMap.put_2([DownloadItemData]::FILE, [StringUtil]::getInstance_0().EMPTY_STRING)
            }
            $this.downloadableItem = [DownloadableItem]::new().jinit_DownloadableItem_1($hashMap)
            $downloadableItemValidation = [DownloadableItemValidation]::new().jinit_DownloadableItemValidation_1($this.downloadableItem)
            if (([JR]::eq($downloadableItemValidation.isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('DownloadableItem is not valid', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            return $true
        } catch {
            $jcaughtN78098 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78098, [Exception])) {
                $e = $jcaughtN78098
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Exception in validation', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN78098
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
            $command = $this.getRequestHashMap_0().get_1([GLOBALS2]::ADMINCOMMAND)
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($command) -or ((($command.compareTo_1([AddFileValidationView]::ADDPRODUCT) -ne 0) -and ($command.compareTo_1([AddFileValidationView]::ADDANOTHERDOWNLOADABLE) -ne 0))))) {
                return [StringUtil]::getInstance_0().EMPTY_STRING
            }
            if (([JR]::isNull($this.itemInterface))) {
                $ITEM_NOT_FOUND = 'Item Does Not Exist'
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3($ITEM_NOT_FOUND, $this, 'validationInfo()')
                }
                return $ITEM_NOT_FOUND
            }
            $basicItemValidation = [BasicItemValidation]::new().jinit_BasicItemValidation_1($this.itemInterface)
            if (([JR]::eq($basicItemValidation.isValid_0(), $false))) {
                $stringBuffer.append_1($basicItemValidation.validationInfo_0())
                $stringBuffer.append_1('<br/>')
            }
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
            $fullCategory = [StringMaker]::new().jinit_StringMaker_0().append_1([URLGLOBALS]::getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1($this.itemInterface.getCategory_0()).toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Category: ' + $fullCategory), $this, 'validationInfo()')
            }
            $categoryFile = [AbFile]::createAbFile_1($fullCategory)
            if ((-not $categoryFile.isDirectory_0())) {
                $stringBuffer.append_1('Category ')
                $stringBuffer.append_1($this.itemInterface.getCategory_0())
                $stringBuffer.append_1(' does not exist.')
                $stringBuffer.append_1('<br />')
            }
            $downloadableFileObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::FILE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($downloadableFileObject)) {
                $fileItem = $downloadableFileObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                $this.validationInfo_3($stringBuffer, $fileName, $size)
            } else {
                $stringBuffer.append_1('Download File Missing')
                $stringBuffer.append_1('<br/>')
            }
            $licenseFileObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::LICENSE_FILE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($licenseFileObject)) {
                $fileItem = $licenseFileObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                $this.validationInfo_3($stringBuffer, $fileName, $size)
            } else {
            }
            $extraFilesObject = $this.getRequestHashMap_0().get_1([DownloadItemData]::EXTRA_FILES)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($extraFilesObject)) {
                $fileItem = $extraFilesObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                $this.validationInfo_3($stringBuffer, $fileName, $size)
            } else {
            }
            if ((-not [JR]::isNull($this.downloadableItem))) {
                $downloadableItemValidation = [DownloadableItemValidation]::new().jinit_DownloadableItemValidation_1($this.downloadableItem)
                if (([JR]::eq($downloadableItemValidation.isValid_0(), $false))) {
                    $log = $downloadableItemValidation.validationInfo_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $this.logUtil.putF_3($log, $this, $this.commonStrings.IS_VALID)
                    }
                    $stringBuffer.append_1($log)
                    $stringBuffer.append_1('<br/>')
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN82046 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82046, [Exception])) {
                $e = $jcaughtN82046
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN82046
            }
        }
        return $null
    }
    [object] isValid_2($fileName, $size) {
        $fileData = [FileData]::getInstance_0()
        if (($size -gt [long]($fileData.MINDOWNLOADABLEFILESIZE))) {
            if (($size -lt [long]($fileData.MAXDOWNLOADABLEFILESIZE))) {
                if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($fileName, $fileData.MINLEN, $fileData.MAXLEN))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('File name is not valid: ')
                        $stringBuffer.append_1($fileName)
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                    }
                    return $false
                } else {
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('File Size To Large: ')
                    $stringBuffer.appendlong_1($size)
                    $stringBuffer.append_1('>')
                    $stringBuffer.appendint_1($fileData.MAXDOWNLOADABLEFILESIZE)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('File Size To Small: ')
                $stringBuffer.appendlong_1($size)
                $stringBuffer.append_1('>')
                $stringBuffer.appendint_1($fileData.MINDOWNLOADABLEFILESIZE)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            }
            return $false
        }
        return $true
        return $null
    }
    [void] validationInfo_3($stringBuffer, $fileName, $size) {
        $fileData = [FileData]::getInstance_0()
        if (($size -gt [long]($fileData.MINDOWNLOADABLEFILESIZE))) {
            if (($size -lt [long]($fileData.MAXDOWNLOADABLEFILESIZE))) {
                if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($fileName, $fileData.MINLEN, $fileData.MAXLEN))) {
                    $stringBuffer.append_1('File Name must be more than ')
                    $stringBuffer.appendint_1($fileData.MINLEN)
                    $stringBuffer.append_1(' and less than ')
                    $stringBuffer.appendint_1($fileData.MAXLEN)
                    $stringBuffer.append_1(' characters in length: ')
                    $stringBuffer.append_1($fileName)
                    $stringBuffer.append_1('<br/>')
                } else {
                }
            } else {
                $stringBuffer.append_1('File Is Not The Right Size. ')
                $stringBuffer.appendint_1($fileData.MINDOWNLOADABLEFILESIZE)
                $stringBuffer.append_1('< >')
                $stringBuffer.appendint_1($fileData.MAXDOWNLOADABLEFILESIZE)
                $stringBuffer.append_1('<br/>')
            }
        }
    }
    [object] getTransformInfoInterface_0() {
        return ([DownloadableInventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


