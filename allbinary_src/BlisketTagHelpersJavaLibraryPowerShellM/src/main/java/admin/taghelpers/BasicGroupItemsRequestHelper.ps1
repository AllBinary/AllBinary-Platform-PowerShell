# Generated Code Do Not Modify
# package admin.taghelpers

class BasicGroupItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $itemOne = $null
    [object] $itemTwo = $null
    [object] $itemThree = $null
    [object] $itemFour = $null
    [object] $itemFive = $null
    [object] $itemSix = $null
    [object] $itemSeven = $null
    [object] $itemEight = $null
    [object] $itemNine = $null
    [object] $itemTen = $null
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_BasicGroupItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_BasicGroupItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_BasicGroupItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.itemOne = $this.request.getParameter_1([BasicGroupItemData]::ITEM_ONE)
        $this.itemTwo = $this.request.getParameter_1([BasicGroupItemData]::ITEM_TWO)
        $this.itemThree = $this.request.getParameter_1([BasicGroupItemData]::ITEM_THREE)
        $this.itemFour = $this.request.getParameter_1([BasicGroupItemData]::ITEM_FOUR)
        $this.itemFive = $this.request.getParameter_1([BasicGroupItemData]::ITEM_FIVE)
        $this.itemSix = $this.request.getParameter_1([BasicGroupItemData]::ITEM_SIX)
        $this.itemSeven = $this.request.getParameter_1([BasicGroupItemData]::ITEM_SEVEN)
        $this.itemEight = $this.request.getParameter_1([BasicGroupItemData]::ITEM_EIGHT)
        $this.itemNine = $this.request.getParameter_1([BasicGroupItemData]::ITEM_NINE)
        $this.itemTen = $this.request.getParameter_1([BasicGroupItemData]::ITEM_TEN)
        $this.timeEntered = $this.request.getParameter_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $this.request.getParameter_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] getHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2($this.basicItemData.ID, $this.id)
        $values.put_2([BasicGroupItemData]::ITEM_ONE, $this.itemOne)
        $values.put_2([BasicGroupItemData]::ITEM_TWO, $this.itemTwo)
        $values.put_2([BasicGroupItemData]::ITEM_THREE, $this.itemThree)
        $values.put_2([BasicGroupItemData]::ITEM_FOUR, $this.itemFour)
        $values.put_2([BasicGroupItemData]::ITEM_FIVE, $this.itemFive)
        $values.put_2([BasicGroupItemData]::ITEM_SIX, $this.itemSix)
        $values.put_2([BasicGroupItemData]::ITEM_SEVEN, $this.itemSeven)
        $values.put_2([BasicGroupItemData]::ITEM_EIGHT, $this.itemEight)
        $values.put_2([BasicGroupItemData]::ITEM_NINE, $this.itemNine)
        $values.put_2([BasicGroupItemData]::ITEM_TEN, $this.itemTen)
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
            $values.add_1($this.itemOne)
            $values.add_1($this.itemTwo)
            $values.add_1($this.itemThree)
            $values.add_1($this.itemFour)
            $values.add_1($this.itemFive)
            $values.add_1($this.itemSix)
            $values.add_1($this.itemSeven)
            $values.add_1($this.itemEight)
            $values.add_1($this.itemNine)
            $values.add_1($this.itemTen)
            $values.add_1($time)
            $values.add_1($time)
            [BasicGroupItemsEntityFactory]::getInstance_0().getBasicGroupItemsEntityInstance_0().insert_1($values)
            $success = (('Successfully inserted ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN73526 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73526, [Exception])) {
                $e = $jcaughtN73526
            $error_ = (('Failed to insert ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73526
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [BasicGroupItemsEntityFactory]::getInstance_0().getBasicGroupItemsEntityInstance_0().delete_1($this.id)
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN74605 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74605, [Exception])) {
                $e = $jcaughtN74605
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74605
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Pricing Successful'
            $values = $this.getHashMap_0()
            [BasicGroupItemsEntityFactory]::getInstance_0().getBasicGroupItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.id).append_1([CommonSeps]::getInstance_0().SPACE).append_1($success).toString_0(), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN75038 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75038, [Exception])) {
                $e = $jcaughtN75038
            $error_ = ('Failed to update: ' + $this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75038
            }
        }
        return $null
    }
}


