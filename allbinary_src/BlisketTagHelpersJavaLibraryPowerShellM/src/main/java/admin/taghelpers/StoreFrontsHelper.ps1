# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontsHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null
    [object] $commonPhoneStrings = $null
    static [object] $CLASS = 'class'
    static [object] $TEXT = 'text'

    [void] initFields_StoreFrontsHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
    }
    [object] jinit_StoreFrontsHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_StoreFrontsHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN70760 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70760, [Exception])) {
                $e = $jcaughtN70760
            $error_ = 'Failed to drop storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN70760
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN71201 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71201, [Exception])) {
                $e = $jcaughtN71201
            $error_ = 'Failed to create new storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71201
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN71609 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71609, [Exception])) {
                $e = $jcaughtN71609
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71609
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN72092 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72092, [Exception])) {
                $e = $jcaughtN72092
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72092
            }
        }
        return $null
    }
    [object] generateSelect_0() {
        try {
            $success = [CommonSeps]::getInstance_0().SPACE
            $storeNamesVector = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().getStoreFrontNames_0()
            $storeSelect = [HtmlSelect]::new().jinit_HtmlSelect_4([StringUtil]::getInstance_0().EMPTY_STRING, $this.commonPhoneStrings.ONE, [StoreFrontData]::getInstance_0().SELECTSTORENAME, [StringUtil]::getInstance_0().EMPTY_STRING)
            $storeSelect.addAttribute_2([StoreFrontsHelper]::CLASS, [StoreFrontsHelper]::TEXT)
            $size = $storeNamesVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $storeName = $storeNamesVector.get_1($index)
                $storeSelect.addOption_1($storeName)
            }
            $success = ([JR]::str($success) + [JR]::str($storeSelect))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'generateSelect()')
            }
            return $success
        } catch {
            $jcaughtN72698 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72698, [Exception])) {
                $e = $jcaughtN72698
            $error_ = 'Failed to generate storefronts select'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateSelect()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72698
            }
        }
        return $null
    }
}


