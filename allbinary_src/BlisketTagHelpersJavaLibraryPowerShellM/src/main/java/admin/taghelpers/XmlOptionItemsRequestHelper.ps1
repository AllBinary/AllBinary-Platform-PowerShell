# Generated Code Do Not Modify
# package admin.taghelpers

class XmlOptionItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $request = $null
    [object] $id = $null
    [object] $xmlFileStatus = $null
    [object] $optionXmlFile = $null
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_XmlOptionItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_XmlOptionItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_XmlOptionItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.xmlFileStatus = $this.request.getParameter_1([XmlOptionItemData]::XML_FILE_STATUS)
        $this.optionXmlFile = $this.request.getParameter_1([XmlOptionItemData]::OPTION_XML_FILE)
        $this.timeEntered = $this.request.getParameter_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $this.request.getParameter_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] getHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2($this.basicItemData.ID, $this.id)
        $values.put_2([XmlOptionItemData]::XML_FILE_STATUS, $this.xmlFileStatus)
        $values.put_2([XmlOptionItemData]::OPTION_XML_FILE, $this.optionXmlFile)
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
            $values.add_1($this.xmlFileStatus)
            $values.add_1($this.optionXmlFile)
            $values.add_1($time)
            $values.add_1($time)
            [XmlOptionItemsEntityFactory]::getInstance_0().getXmlOptionItemsEntityInstance_0().insert_1($values)
            $success = (('Successfully inserted ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN72345 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72345, [Exception])) {
                $e = $jcaughtN72345
            $error_ = (('Failed to insert ' + $this.id) + ' into items table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72345
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [XmlOptionItemsEntityFactory]::getInstance_0().getXmlOptionItemsEntityInstance_0().delete_1($this.id)
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN73152 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73152, [Exception])) {
                $e = $jcaughtN73152
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73152
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Successful'
            $values = $this.getHashMap_0()
            [XmlOptionItemsEntityFactory]::getInstance_0().getXmlOptionItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.id).append_1([CommonSeps]::getInstance_0().SPACE).append_1($success).toString_0(), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN73585 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73585, [Exception])) {
                $e = $jcaughtN73585
            $error_ = ('Failed to update: ' + $this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73585
            }
        }
        return $null
    }
}


