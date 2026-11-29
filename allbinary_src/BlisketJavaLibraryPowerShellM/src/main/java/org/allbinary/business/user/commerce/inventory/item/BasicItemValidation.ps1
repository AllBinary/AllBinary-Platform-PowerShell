# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class BasicItemValidation : Validation {
    [object] $logUtil = $null
    [object] $MAXWEIGHT = 0
    [object] $MAXPRICE = 0
    [object] $itemInterface = $null

    [void] initFields_BasicItemValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.MAXWEIGHT = 14
        $this.MAXPRICE = 14
    }
    [object] jinit_BasicItemValidation_1($itemInterface_l) {
        $this.jinit_Validation_0()
        $this.initFields_BasicItemValidation()
        $this.itemInterface = $itemInterface_l
        return $this
    }
    [object] isValid_0() {
        try {
            if (((([JR]::isNull($this.itemInterface.getId_0())) -or ($this.itemInterface.getId_0().length_0() -lt 1)) -or ($this.itemInterface.getId_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if (((-not [JR]::isNull($this.itemInterface.getId_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getId_0())))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getNumber_0())) -or ($this.itemInterface.getNumber_0().length_0() -lt 1)) -or ($this.itemInterface.getNumber_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((-not [JR]::isNull($this.itemInterface.getNumber_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getNumber_0())))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getInBaskets_0())) -or ($this.itemInterface.getInBaskets_0().length_0() -lt 1)) -or ($this.itemInterface.getInBaskets_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((-not [JR]::isNull($this.itemInterface.getInBaskets_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getInBaskets_0())))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getWeight_0())) -or ($this.itemInterface.getWeight_0().length_0() -lt 1)) -or ($this.itemInterface.getWeight_0().length_0() -gt $this.MAXWEIGHT))) {
                return $false
            }
            if (((-not [JR]::isNull($this.itemInterface.getWeight_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getWeight_0())))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getEnabled_0())) -or ($this.itemInterface.getEnabled_0().length_0() -lt 1)) -or ($this.itemInterface.getEnabled_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getNewOrUsed_0())) -or ($this.itemInterface.getNewOrUsed_0().length_0() -lt 1)) -or ($this.itemInterface.getNewOrUsed_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getSummary_0())) -or ($this.itemInterface.getSummary_0().length_0() -lt 1)) -or ($this.itemInterface.getSummary_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getDescription_0())) -or ($this.itemInterface.getDescription_0().length_0() -lt 1)) -or ($this.itemInterface.getDescription_0().length_0() -gt [AbSqlData]::MAXBLOB))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getKeywords_0())) -or ($this.itemInterface.getKeywords_0().length_0() -lt 1)) -or ($this.itemInterface.getKeywords_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getCategory_0())) -or ($this.itemInterface.getCategory_0().length_0() -lt 1)) -or ($this.itemInterface.getCategory_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getType_0())) -or ($this.itemInterface.getType_0().length_0() -lt 1)) -or ($this.itemInterface.getType_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                return $false
            }
            if ((([JR]::isNull($this.itemInterface.getPrice_0())) -or (-not $this.itemInterface.getPrice_0().isValid_0()))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getCustoms_0())) -or ($this.itemInterface.getCustoms_0().length_0() -lt 1)) -or ($this.itemInterface.getCustoms_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getDownloads_0())) -or ($this.itemInterface.getDownloads_0().length_0() -lt 1)) -or ($this.itemInterface.getDownloads_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getGroups_0())) -or ($this.itemInterface.getGroups_0().length_0() -lt 1)) -or ($this.itemInterface.getGroups_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getOptions_0())) -or ($this.itemInterface.getOptions_0().length_0() -lt 1)) -or ($this.itemInterface.getOptions_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getPermissions_0())) -or ($this.itemInterface.getPermissions_0().length_0() -lt 1)) -or ($this.itemInterface.getPermissions_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            if (((([JR]::isNull($this.itemInterface.getSpecials_0())) -or ($this.itemInterface.getSpecials_0().length_0() -lt 1)) -or ($this.itemInterface.getSpecials_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                return $false
            }
            return $true
        } catch {
            $jcaughtN70084 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70084, [Exception])) {
                $e = $jcaughtN70084
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70084
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (((([JR]::isNull($this.itemInterface.getId_0())) -or ($this.itemInterface.getId_0().length_0() -lt 1)) -or ($this.itemInterface.getId_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Id is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if (((-not [JR]::isNull($this.itemInterface.getId_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getId_0())))) {
                $stringBuffer.append_1('Id is invalid. Must be > 0.<br />')
            }
            if (((([JR]::isNull($this.itemInterface.getNumber_0())) -or ($this.itemInterface.getNumber_0().length_0() -lt 1)) -or ($this.itemInterface.getNumber_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Number of items is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((-not [JR]::isNull($this.itemInterface.getNumber_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getNumber_0())))) {
                $stringBuffer.append_1('Number of items value is not a valid number.<br />')
            }
            if (((([JR]::isNull($this.itemInterface.getInBaskets_0())) -or ($this.itemInterface.getInBaskets_0().length_0() -lt 1)) -or ($this.itemInterface.getInBaskets_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Number in baskets is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((-not [JR]::isNull($this.itemInterface.getInBaskets_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getInBaskets_0())))) {
                $stringBuffer.append_1('In Baskets value is not a valid number.<br />')
            }
            if (((([JR]::isNull($this.itemInterface.getWeight_0())) -or ($this.itemInterface.getWeight_0().length_0() -lt 1)) -or ($this.itemInterface.getWeight_0().length_0() -gt $this.MAXWEIGHT))) {
                $stringBuffer.append_1((('Weight value is invalid. Must be < ' + [JR]::str($this.MAXWEIGHT)) + ' and > 0 digits.<br />'))
            }
            if (((-not [JR]::isNull($this.itemInterface.getWeight_0())) -and (-not $stringValidationUtil.isNumber_1($this.itemInterface.getWeight_0())))) {
                $stringBuffer.append_1('Weight value is not a valid number.<br />')
            }
            if (((([JR]::isNull($this.itemInterface.getEnabled_0())) -or ($this.itemInterface.getEnabled_0().length_0() -lt 1)) -or ($this.itemInterface.getEnabled_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('For Sale value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getNewOrUsed_0())) -or ($this.itemInterface.getNewOrUsed_0().length_0() -lt 1)) -or ($this.itemInterface.getNewOrUsed_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('New Or Used value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getSummary_0())) -or ($this.itemInterface.getSummary_0().length_0() -lt 1)) -or ($this.itemInterface.getSummary_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('Summary value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getDescription_0())) -or ($this.itemInterface.getDescription_0().length_0() -lt 1)) -or ($this.itemInterface.getDescription_0().length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Description value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getKeywords_0())) -or ($this.itemInterface.getKeywords_0().length_0() -lt 1)) -or ($this.itemInterface.getKeywords_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('Keywords value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getCategory_0())) -or ($this.itemInterface.getCategory_0().length_0() -lt 1)) -or ($this.itemInterface.getCategory_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('Category value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getType_0())) -or ($this.itemInterface.getType_0().length_0() -lt 1)) -or ($this.itemInterface.getType_0().length_0() -gt [AbSqlData]::MAXSTRING))) {
                $stringBuffer.append_1((('Type value is invalid. Must be < ' + [JR]::str([AbSqlData]::MAXSTRING)) + ' and > 0 characters long.<br />'))
            }
            if ((([JR]::isNull($this.itemInterface.getPrice_0())) -or (-not $this.itemInterface.getPrice_0().isValid_0()))) {
                $stringBuffer.append_1((('Price value is invalid. Must be < ' + [JR]::str($this.MAXPRICE)) + ' and > 0 in length.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getCustoms_0())) -or ($this.itemInterface.getCustoms_0().length_0() -lt 1)) -or ($this.itemInterface.getCustoms_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Custom items value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getDownloads_0())) -or ($this.itemInterface.getDownloads_0().length_0() -lt 1)) -or ($this.itemInterface.getDownloads_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Downloadable item value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getGroups_0())) -or ($this.itemInterface.getGroups_0().length_0() -lt 1)) -or ($this.itemInterface.getGroups_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Group item value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getOptions_0())) -or ($this.itemInterface.getOptions_0().length_0() -lt 1)) -or ($this.itemInterface.getOptions_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Option item value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getPermissions_0())) -or ($this.itemInterface.getPermissions_0().length_0() -lt 1)) -or ($this.itemInterface.getPermissions_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Permission item value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            if (((([JR]::isNull($this.itemInterface.getSpecials_0())) -or ($this.itemInterface.getSpecials_0().length_0() -lt 1)) -or ($this.itemInterface.getSpecials_0().length_0() -gt [AbSqlData]::MAXNUM))) {
                $stringBuffer.append_1((('Special item value is invalid. Must be number < ' + [JR]::str([AbSqlData]::MAXNUM)) + ' and > 0 digits.<br />'))
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN73471 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73471, [Exception])) {
                $e = $jcaughtN73471
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN73471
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


