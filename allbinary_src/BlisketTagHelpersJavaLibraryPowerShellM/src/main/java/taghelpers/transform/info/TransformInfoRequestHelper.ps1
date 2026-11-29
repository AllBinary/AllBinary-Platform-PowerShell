# Generated Code Do Not Modify
# package taghelpers.transform.info

class TransformInfoRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $transformInfoInterface = $null

    [void] initFields_TransformInfoRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoRequestHelper_2($propertiesHashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_TransformInfoRequestHelper()
        $this.transformInfoInterface = [TransformInfoHttpStoreNoManipulation]::new().jinit_TransformInfoHttpStoreNoManipulation_2($propertiesHashMap, $pageContext)
        return $this
    }
    [object] update_0() {
        try {
            $success = 'Updated Successfully'
            $hashMapData = $this.transformInfoInterface.toHashMap_0()
            [TransformInfoEntityBuilder]::getInstance_0().update_1($hashMapData)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN70757 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70757, [Exception])) {
                $e = $jcaughtN70757
            $error_ = 'Failed to update storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70757
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $success = 'Added TransformInfo Successfully'
            $values = $this.transformInfoInterface.toVector_0()
            [TransformInfoEntityBuilder]::getInstance_0().insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN71225 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71225, [Exception])) {
                $e = $jcaughtN71225
            $error_ = 'Failed to add storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71225
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Delete Successfully'
            [TransformInfoEntityBuilder]::getInstance_0().delete_1($this.transformInfoInterface.getKey_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN71693 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71693, [Exception])) {
                $e = $jcaughtN71693
            $error_ = 'Failed to delete storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71693
            }
        }
        return $null
    }
}


