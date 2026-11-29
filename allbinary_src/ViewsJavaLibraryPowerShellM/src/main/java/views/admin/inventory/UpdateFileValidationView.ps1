# Generated Code Do Not Modify
# package views.admin.inventory

class UpdateFileValidationView : InventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    static [object] $UPDATEPRODUCT = $null

    static UpdateFileValidationView() {
        [UpdateFileValidationView]::UPDATEPRODUCT = [CommonStrings]::getInstance_0().UPDATE
    }

    [void] initFields_UpdateFileValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UpdateFileValidationView_1($transformInfoInterface_l) {
        $this.jinit_InventoryItemView_1($transformInfoInterface_l)
        $this.initFields_UpdateFileValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $command = $this.getRequestHashMap_0().get_1([GLOBALS2]::ADMINCOMMAND)
            if ((([JR]::isNull($command)) -or ($command.compareTo_1([UpdateFileValidationView]::UPDATEPRODUCT) -ne 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Invalid AdminCommand=' + $command), $this, $this.commonStrings.IS_VALID)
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
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0())
            $stringBuffer.append_1($this.itemInterface.getCategory_0())
            $fullCategory = $stringBuffer.toString_0()
            $categoryFile = [AbFile]::createAbFile_1($fullCategory)
            if ((-not $categoryFile.isDirectory_0())) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Category Does Not Exist: ' + $fullCategory), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $inventoryEntity = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            if (([JR]::isNull($inventoryEntity.getItem_1($this.itemInterface.getId_0())))) {
                return $false
            }
            $anyType = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($anyType)) {
                $fileItem = $anyType
                $size = $fileItem.getSize_0()
                $fileName = $fileItem.getName_0()
                [HttpFileUploadUtil]::log_1($fileItem)
                if (([JR]::eq($this.isValid_2($fileName, $size), $false))) {
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN77570 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77570, [Exception])) {
                $e = $jcaughtN77570
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.put_4('Exception in validation', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN77570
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
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $command = $this.getRequestHashMap_0().get_1([GLOBALS2]::ADMINCOMMAND)
        if ((([JR]::isNull($command)) -or ($command.compareTo_1([UpdateFileValidationView]::UPDATEPRODUCT) -ne 0))) {
            return [CommonSeps]::getInstance_0().SPACE
        }
        $stringBuffer.append_1([BasicItemValidation]::new().jinit_BasicItemValidation_1($this.itemInterface).validationInfo_0())
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
        $fullCategory = (([JR]::str([URLGLOBALS]::getWebappPath_0()) + $storeFrontInterface.getCurrentHostNamePath_0()) + $this.itemInterface.getCategory_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Category: ' + $fullCategory), $this, 'validationInfo()')
        }
        try {
            if (([JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.itemInterface.getId_0())))) {
                $stringBuffer.append_1('Item does not exist.<br>')
            }
        } catch {
            $jcaughtN79941 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79941, [MoneyException])) {
                $e = $jcaughtN79941
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Existing Item With MoneyException', $this, 'validationInfo()')
            }
            } else {
                throw $jcaughtN79941
            }
        }
        $anyType = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
        if ([HttpFileUploadUtil]::getInstance_0().isValid_1($anyType)) {
            $fileItem = $anyType
            $size = $fileItem.getSize_0()
            $fileName = $fileItem.getName_0()
            $fileItemFieldName = $fileItem.getFieldName_0()
            $this.validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] isValid_2($fileName, $size) {
        $fileData = [FileData]::getInstance_0()
        if (($size -gt [long]($fileData.MINIMAGEFILESIZE))) {
            if (($size -lt [long]($fileData.MAXIMAGEFILESIZE))) {
                if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($fileName, $fileData.MINLEN, $fileData.MAXLEN))) {
                    return $false
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('File Size To Large: ')
                    $stringBuffer.appendlong_1($size)
                    $stringBuffer.append_1('>')
                    $stringBuffer.appendint_1($fileData.MAXIMAGEFILESIZE)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $this.processImageFiles_0()
        }
        return $true
        return $null
    }
    [void] validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size) {
        $fileData = [FileData]::getInstance_0()
        if (($size -gt [long]($fileData.MINIMAGEFILESIZE))) {
            if (($fileItemFieldName.compareTo_1($this.basicItemData.IMAGE) -eq 0)) {
                if (($size -lt [long]($fileData.MAXIMAGEFILESIZE))) {
                    if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($fileName, $fileData.MINLEN, $fileData.MAXLEN))) {
                        $stringBuffer.append_1('FileName must be >')
                        $stringBuffer.appendint_1($fileData.MINLEN)
                        $stringBuffer.append_1('and <')
                        $stringBuffer.appendint_1($fileData.MAXLEN)
                        $stringBuffer.append_1('<br />')
                    }
                } else {
                    $stringBuffer.append_1('Image File Is Not The Right Size. ')
                    $stringBuffer.appendint_1($fileData.MINIMAGEFILESIZE)
                    $stringBuffer.append_1('< > ')
                    $stringBuffer.appendint_1($fileData.MAXIMAGEFILESIZE)
                    $stringBuffer.append_1('<br />')
                }
            }
        }
    }
    [object] getTransformInfoInterface_0() {
        return ([InventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


