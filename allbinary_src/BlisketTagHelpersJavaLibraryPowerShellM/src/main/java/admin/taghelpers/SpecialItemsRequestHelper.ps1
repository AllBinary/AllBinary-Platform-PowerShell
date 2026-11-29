# Generated Code Do Not Modify
# package admin.taghelpers

class SpecialItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $enabled = $null
    [object] $number = $null
    [object] $startTime = $null
    [object] $endTime = $null
    [object] $price = $null
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_SpecialItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_SpecialItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_SpecialItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.number = $this.request.getParameter_1($this.basicItemData.NUMBER)
        $this.enabled = $this.request.getParameter_1([EntryData]::getInstance_0().ENABLE)
        $this.startTime = $this.request.getParameter_1([SpecialItemData]::START_TIME)
        $this.endTime = $this.request.getParameter_1([SpecialItemData]::END_TIME)
        $this.price = $this.request.getParameter_1($this.basicItemData.PRICE)
        $this.timeEntered = $this.request.getParameter_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $this.request.getParameter_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] getHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2($this.basicItemData.ID, $this.id)
        $values.put_2($this.basicItemData.NUMBER, $this.number)
        $values.put_2([EntryData]::getInstance_0().ENABLE, $this.enabled)
        $values.put_2([SpecialItemData]::START_TIME, $this.startTime)
        $values.put_2([SpecialItemData]::END_TIME, $this.endTime)
        $values.put_2($this.basicItemData.PRICE, $this.price)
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
            $values.add_1($this.number)
            $values.add_1($this.enabled)
            $values.add_1($this.startTime)
            $values.add_1($this.endTime)
            $values.add_1($this.price)
            $values.add_1($time)
            $values.add_1($time)
            [SpecialItemsEntityFactory]::getInstance_0().getSpecialItemsEntityInstance_0().insert_1($values)
            $success = (('Successfully inserted ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN72790 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72790, [Exception])) {
                $e = $jcaughtN72790
            $error_ = (('Failed to insert ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72790
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [SpecialItemsEntityFactory]::getInstance_0().getSpecialItemsEntityInstance_0().delete_1($this.id)
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN73699 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73699, [Exception])) {
                $e = $jcaughtN73699
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73699
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Successful'
            $values = $this.getHashMap_0()
            [SpecialItemsEntityFactory]::getInstance_0().getSpecialItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.id).append_1([CommonSeps]::getInstance_0().SPACE).append_1($success).toString_0(), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN74132 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74132, [Exception])) {
                $e = $jcaughtN74132
            $error_ = ('Failed to update: ' + $this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74132
            }
        }
        return $null
    }
}


