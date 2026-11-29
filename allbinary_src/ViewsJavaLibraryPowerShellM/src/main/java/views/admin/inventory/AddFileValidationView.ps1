# Generated Code Do Not Modify
# package views.admin.inventory

class AddFileValidationView : InventoryItemView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    static [object] $ADDPRODUCT = 'Add Product'
    static [object] $NEXTSTEP = $null

    static AddFileValidationView() {
        [AddFileValidationView]::NEXTSTEP = ([CommonLabels]::getInstance_0().NEXT + ' Step')
    }

    [void] initFields_AddFileValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_AddFileValidationView_1($transformInfoInterface_l) {
        $this.jinit_InventoryItemView_1($transformInfoInterface_l)
        $this.initFields_AddFileValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $command = $this.getRequestHashMap_0().get_1([GLOBALS2]::ADMINCOMMAND)
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($command) -or ((($command.compareTo_1([AddFileValidationView]::ADDPRODUCT) -ne 0) -and ($command.compareTo_1([AddFileValidationView]::NEXTSTEP) -ne 0))))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Invalid AdminCommand: ')
                    $stringBuffer.append_1($command)
                    $stringBuffer.append_1(' must be: ')
                    $stringBuffer.append_1([AddFileValidationView]::ADDPRODUCT)
                    $stringBuffer.append_1(' or ')
                    $stringBuffer.append_1([AddFileValidationView]::NEXTSTEP)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $basicItemValidation = [BasicItemValidation]::new().jinit_BasicItemValidation_1($this.itemInterface)
            if (([JR]::eq($basicItemValidation.isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3($basicItemValidation.validationInfo_0(), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
            $this.itemInterface.setCategory_1(($storeFrontInterface.getCategoryPath_0() + $this.itemInterface.getCategory_0()))
            $fullCategory = [StringMaker]::new().jinit_StringMaker_0().append_1([URLGLOBALS]::getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1($this.itemInterface.getCategory_0()).toString_0()
            $categoryFile = [AbFile]::createAbFile_1($fullCategory)
            if ((-not $categoryFile.isDirectory_0())) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Category Does Not Exist: ' + $fullCategory), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if ((-not [JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.itemInterface.getId_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Item Already Exists', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $imageFileItemObject = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($imageFileItemObject)) {
                $fileItem = $imageFileItemObject
                $fileName = $fileItem.getName_0()
                $size = $fileItem.getSize_0()
                [HttpFileUploadUtil]::log_1($fileItem)
                if (([JR]::eq($this.isValid_2($fileName, $size), $false))) {
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN75549 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75549, [Exception])) {
                $e = $jcaughtN75549
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Exception in validation', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN75549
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
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($command) -or ((($command.compareTo_1([AddFileValidationView]::ADDPRODUCT) -ne 0) -and ($command.compareTo_1([AddFileValidationView]::NEXTSTEP) -ne 0))))) {
                return [StringUtil]::getInstance_0().EMPTY_STRING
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
                $stringBuffer.append_1(' does not exist.<br />')
            }
            try {
                if ((-not [JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.itemInterface.getId_0())))) {
                    $stringBuffer.append_1('Id is already in use. Refresh the page for a valid id.<br/>')
                }
            } catch {
                $jcaughtN78728 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN78728, [MoneyException])) {
                    $e = $jcaughtN78728
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Existing Item With MoneyException', $this, 'validationInfo()')
                }
                } else {
                    throw $jcaughtN78728
                }
            }
            $anyType = $this.getRequestHashMap_0().get_1($this.basicItemData.IMAGE)
            if ([HttpFileUploadUtil]::getInstance_0().isValid_1($anyType)) {
                $fileItem = $anyType
                $fileName = $fileItem.getName_0()
                $fileItemFieldName = $fileItem.getFieldName_0()
                $size = $fileItem.getSize_0()
                $this.validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size)
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN77779 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77779, [Exception])) {
                $e = $jcaughtN77779
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN77779
            }
        }
        return $null
    }
    [object] isValid_2($fileName, $size) {
        $fileData = [FileData]::getInstance_0()
        if (($size -gt [long]($fileData.MINIMAGEFILESIZE))) {
            if (($size -lt [long]($fileData.MAXIMAGEFILESIZE))) {
                if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($fileName, $fileData.MINLEN, $fileData.MAXLEN))) {
                    return $false
                } else {
                    $pathData = [AbPathData]::getInstance_0()
                    $extension = $pathData.getExtension_1($fileName)
                    $uploadMedia = [UploadMediaSingleton]::getInstance_0()
                    if (((-not $uploadMedia.isWriterSupported_1($extension)) -and (-not $uploadMedia.isReaderSupported_1($extension)))) {
                        return $false
                    }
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
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('File Size To Small: ')
                $stringBuffer.appendlong_1($size)
                $stringBuffer.append_1('>')
                $stringBuffer.appendint_1($fileData.MINIMAGEFILESIZE)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            }
            return $false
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
                        $stringBuffer.append_1(' and <')
                        $stringBuffer.appendint_1($fileData.MAXLEN)
                        $stringBuffer.append_1('<br/>')
                    } else {
                        $pathData = [AbPathData]::getInstance_0()
                        $extension = $pathData.getExtension_1($fileName)
                        $uploadMedia = [UploadMediaSingleton]::getInstance_0()
                        if (((-not $uploadMedia.isWriterSupported_1($extension)) -and (-not $uploadMedia.isReaderSupported_1($extension)))) {
                            $stringBuffer.append_1('Image type: ')
                            $stringBuffer.append_1($extension)
                            $stringBuffer.append_1(' not supported.<br />')
                        }
                    }
                } else {
                    $stringBuffer.append_1('Image File Is To Large. ')
                    $stringBuffer.appendint_1($fileData.MINIMAGEFILESIZE)
                    $stringBuffer.append_1(' < > ')
                    $stringBuffer.appendint_1($fileData.MAXIMAGEFILESIZE)
                    $stringBuffer.append_1('<br/>')
                }
            }
        } else {
            $stringBuffer.append_1('Image File Is To Small. ')
            $stringBuffer.appendint_1($fileData.MINIMAGEFILESIZE)
            $stringBuffer.append_1(' < > ')
            $stringBuffer.appendint_1($fileData.MAXIMAGEFILESIZE)
            $stringBuffer.append_1('<br/>')
        }
    }
    [object] getTransformInfoInterface_0() {
        return ([InventoryItemView]$this).getTransformInfoInterface_0()
        return $null
    }
}


