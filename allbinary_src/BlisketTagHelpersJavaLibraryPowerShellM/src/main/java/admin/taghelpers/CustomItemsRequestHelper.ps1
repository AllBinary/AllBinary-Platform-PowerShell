# Generated Code Do Not Modify
# package admin.taghelpers

class CustomItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $className = $null
    [object] $packageName = $null
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_CustomItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_CustomItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_CustomItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.className = $this.request.getParameter_1([DynamicObjectData]::NAME)
        $this.packageName = $this.request.getParameter_1([CustomItemData]::PACKAGE)
        $this.timeEntered = $this.request.getParameter_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $this.request.getParameter_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] getHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2($this.basicItemData.ID, $this.id)
        $values.put_2([DynamicObjectData]::NAME, $this.className)
        $values.put_2([CustomItemData]::PACKAGE, $this.packageName)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $values
        return $null
    }
    [object] insert_0() {
        try {
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($this.id)
            $values.add_1($this.className)
            $values.add_1($this.packageName)
            $values.add_1($time)
            $values.add_1($time)
            [CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0().insert_1($values)
            $success = (('Successfully inserted ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN72381 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72381, [Exception])) {
                $e = $jcaughtN72381
            $error_ = (('Failed to insert ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72381
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0().delete_1($this.id)
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN73188 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73188, [Exception])) {
                $e = $jcaughtN73188
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73188
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Pricing Successful'
            $values = $this.getHashMap_0()
            [CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.id).append_1([CommonSeps]::getInstance_0().SPACE).append_1($success).toString_0(), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN73621 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73621, [Exception])) {
                $e = $jcaughtN73621
            $error_ = ('Failed to update: ' + $this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73621
            }
        }
        return $null
    }
}


