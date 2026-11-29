# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItemValidation : Validation {
    [object] $logUtil = $null
    [object] $downloadableItem = $null

    [void] initFields_DownloadableItemValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DownloadableItemValidation_1($downloadableItem_l) {
        $this.jinit_Validation_0()
        $this.initFields_DownloadableItemValidation()
        $this.downloadableItem = $downloadableItem_l
        return $this
    }
    [object] isValid_0() {
        try {
            if (((([JR]::isNull($this.downloadableItem.getId_0())) -or ($this.downloadableItem.getId_0().length_0() -lt 1)) -or ($this.downloadableItem.getId_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((-not [JR]::isNull($this.downloadableItem.getId_0())) -and (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.downloadableItem.getId_0())))) {
                return $false
            }
            if (((([JR]::isNull($this.downloadableItem.getSystem_0())) -or ($this.downloadableItem.getSystem_0().length_0() -lt 1)) -or ($this.downloadableItem.getSystem_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.downloadableItem.getPlatform_0())) -or ($this.downloadableItem.getPlatform_0().length_0() -lt 1)) -or ($this.downloadableItem.getPlatform_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.downloadableItem.getSpecialName_0())) -or ($this.downloadableItem.getSpecialName_0().length_0() -lt 0)) -or ($this.downloadableItem.getSpecialName_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.downloadableItem.getVersion_0())) -or ($this.downloadableItem.getVersion_0().length_0() -lt 1)) -or ($this.downloadableItem.getVersion_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.downloadableItem.getChanges_0())) -or ($this.downloadableItem.getChanges_0().length_0() -lt 1)) -or ($this.downloadableItem.getChanges_0().length_0() -gt [AbSqlData]::MAXBLOB))) {
                return $false
            }
            if (([JR]::isNull($this.downloadableItem.getSize_0()))) {
                return $false
            } else {
                $size = $this.downloadableItem.getSize_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    return $false
                }
            }
            if (([JR]::isNull($this.downloadableItem.getValidTime_0()))) {
                return $false
            } else {
                $size = $this.downloadableItem.getValidTime_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    return $false
                }
            }
            if (([JR]::isNull($this.downloadableItem.getRetries_0()))) {
                return $false
            } else {
                $size = $this.downloadableItem.getRetries_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN69765 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69765, [Exception])) {
                $e = $jcaughtN69765
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69765
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (((([JR]::isNull($this.downloadableItem.getId_0())) -or ($this.downloadableItem.getId_0().length_0() -lt 1)) -or ($this.downloadableItem.getId_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1('Id is invalid. Must be number < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXNUM)
                $stringBuffer.append_1(' and > 0 digits.<br/>')
            }
            if (((-not [JR]::isNull($this.downloadableItem.getId_0())) -and (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.downloadableItem.getId_0())))) {
                $stringBuffer.append_1('Id is invalid. Must be > 0.<br/>')
            }
            if (((([JR]::isNull($this.downloadableItem.getSystem_0())) -or ($this.downloadableItem.getSystem_0().length_0() -lt 1)) -or ($this.downloadableItem.getSystem_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1('System value is invalid. Must be < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXSTRING)
                $stringBuffer.append_1(' and > 0 characters long.<br/>')
            }
            if (((([JR]::isNull($this.downloadableItem.getPlatform_0())) -or ($this.downloadableItem.getPlatform_0().length_0() -lt 1)) -or ($this.downloadableItem.getPlatform_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1('Platform value is invalid. Must be < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXSTRING)
                $stringBuffer.append_1(' and > 0 characters long.<br/>')
            }
            if (((([JR]::isNull($this.downloadableItem.getSpecialName_0())) -or ($this.downloadableItem.getSpecialName_0().length_0() -lt 0)) -or ($this.downloadableItem.getSpecialName_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1('Special Name value is invalid. Must be < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXSTRING)
                $stringBuffer.append_1(' and > 0 characters long.<br/>')
            }
            if (((([JR]::isNull($this.downloadableItem.getVersion_0())) -or ($this.downloadableItem.getVersion_0().length_0() -lt 1)) -or ($this.downloadableItem.getVersion_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1('Version value is invalid. Must be < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXSTRING)
                $stringBuffer.append_1(' and > 0 characters long.<br/>')
            }
            if (((([JR]::isNull($this.downloadableItem.getChanges_0())) -or ($this.downloadableItem.getChanges_0().length_0() -lt 0)) -or ($this.downloadableItem.getChanges_0().length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1('Changes value is invalid. Must be < ')
                $stringBuffer.appendint_1([AbSqlData]::MAXBLOB)
                $stringBuffer.append_1(' and >= 0 characters long.<br/>')
            }
            if (([JR]::isNull($this.downloadableItem.getSize_0()))) {
                $stringBuffer.append_1('File Size is null')
            } else {
                $size = $this.downloadableItem.getSize_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    $stringBuffer.append_1('File Size is invalid. Must be number < ')
                    $stringBuffer.appendint_1([AbSqlData]::MAXNUM)
                    $stringBuffer.append_1(' and > 0 digits.<br/>')
                }
            }
            if (([JR]::isNull($this.downloadableItem.getValidTime_0()))) {
                $stringBuffer.append_1('Valid Time is null')
            } else {
                $size = $this.downloadableItem.getValidTime_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    $stringBuffer.append_1('Valid Time is invalid. Must be number < ')
                    $stringBuffer.appendint_1([AbSqlData]::MAXNUM)
                    $stringBuffer.append_1(' and > 0 digits.<br/>')
                }
            }
            if (([JR]::isNull($this.downloadableItem.getRetries_0()))) {
                $stringBuffer.append_1('Retries is null')
            } else {
                $size = $this.downloadableItem.getRetries_0().toString_0()
                if ((($size.length_0() -lt 1) -or ($size.length_0() -gt [AbSqlData]::MAXNUM))) {
                    $stringBuffer.append_1('Retries is invalid. Must be number < ')
                    $stringBuffer.appendint_1([AbSqlData]::MAXNUM)
                    $stringBuffer.append_1(' and > 0 digits.<br/>')
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71680 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71680, [Exception])) {
                $e = $jcaughtN71680
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71680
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
}


