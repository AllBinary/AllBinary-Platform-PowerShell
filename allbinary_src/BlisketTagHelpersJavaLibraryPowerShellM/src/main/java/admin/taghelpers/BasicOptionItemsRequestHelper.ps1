# Generated Code Do Not Modify
# package admin.taghelpers

class BasicOptionItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $optionOneTitle = $null
    [object] $defaultOptionItem = $null
    [object] $defaultOptionValue = $null
    [object] $optionItem = $null
    [object] $optionValue = $null
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_BasicOptionItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_BasicOptionItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_BasicOptionItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.optionItem = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.optionValue = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.optionOneTitle = $this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_TITLE)
        $this.defaultOptionItem = $this.request.getParameter_1([BasicOptionItemData]::DEFAULT_OPTION_ITEM)
        $this.defaultOptionValue = $this.request.getParameter_1([BasicOptionItemData]::DEFAULT_OPTION_VALUE)
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_ONE_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_ONE_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_TWO_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_TWO_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_THREE_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_THREE_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_FOUR_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_FOUR_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_FIVE_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_FIVE_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_SIX_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_SIX_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_SEVEN_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_SEVEN_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_EIGHT_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_EIGHT_VALUE))
        $this.optionItem.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_NINE_ITEM))
        $this.optionValue.add_1($this.request.getParameter_1([BasicOptionItemData]::OPTION_ONE_NINE_VALUE))
        $this.timeEntered = $this.request.getParameter_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $this.request.getParameter_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] getHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2($this.basicItemData.ID, $this.id)
        $values.put_2([BasicOptionItemData]::OPTION_ONE_ONE_ITEM, $this.optionItem.get_1(0))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_ONE_VALUE, $this.optionValue.get_1(0))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_TWO_ITEM, $this.optionItem.get_1(1))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_TWO_VALUE, $this.optionValue.get_1(1))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_THREE_ITEM, $this.optionItem.get_1(2))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_THREE_VALUE, $this.optionValue.get_1(2))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_FOUR_ITEM, $this.optionItem.get_1(3))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_FOUR_VALUE, $this.optionValue.get_1(3))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_FIVE_ITEM, $this.optionItem.get_1(4))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_FIVE_VALUE, $this.optionValue.get_1(4))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_SIX_ITEM, $this.optionItem.get_1(5))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_SIX_VALUE, $this.optionValue.get_1(5))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_SEVEN_ITEM, $this.optionItem.get_1(6))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_SEVEN_VALUE, $this.optionValue.get_1(6))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_EIGHT_ITEM, $this.optionItem.get_1(7))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_EIGHT_VALUE, $this.optionValue.get_1(7))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_NINE_ITEM, $this.optionItem.get_1(8))
        $values.put_2([BasicOptionItemData]::OPTION_ONE_NINE_VALUE, $this.optionValue.get_1(8))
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
            $size = $this.optionValue.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $values.add_1($this.optionValue.get_1($index))
                $values.add_1($this.optionItem.get_1($index))
            }
            $values.add_1($time)
            $values.add_1($time)
            [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0().insert_1($values)
            $success = (('Successfully inserted ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN74907 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74907, [Exception])) {
                $e = $jcaughtN74907
            $error_ = (('Failed to insert ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74907
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0().delete_1($this.id)
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN75903 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75903, [Exception])) {
                $e = $jcaughtN75903
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75903
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Pricing Successful'
            $values = $this.getHashMap_0()
            [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.id).append_1([CommonSeps]::getInstance_0().SPACE).append_1($success).toString_0(), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN76336 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76336, [Exception])) {
                $e = $jcaughtN76336
            $error_ = ('Failed to update: ' + $this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76336
            }
        }
        return $null
    }
}


