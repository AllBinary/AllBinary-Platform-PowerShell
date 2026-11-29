# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address

class StreetAddressesEntity : AbSqlBean {
    static [string] $jinterfaces = ' StreetAddressesEntityInterface '
    [object] $logUtil = $null
    [object] $userName = $null

    [void] initFields_StreetAddressesEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StreetAddressesEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_StreetAddressesEntity()
        return $this
    }
    [object] jinit_StreetAddressesEntity_1($userName_l) {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_StreetAddressesEntity()
        $this.userName = $userName_l
        return $this
    }
    [void] remove_1($index) {
        try {
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap.put_2([UserData]::USERNAME, $this.userName)
            $whereHashMap.put_2([StreetAddressData]::ID, $index.toString_0())
            ([AbSqlBean]$this).deleteWhere_1($whereHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'remove')
            }
        } catch {
            $jcaughtN74323 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74323, [Exception])) {
                $e = $jcaughtN74323
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'remove', $e)
            }
            } else {
                throw $jcaughtN74323
            }
        }
    }
    [void] add_1($address) {
        $this.add_2($address, [TableDataFactory]::getInstance_0().INTEGER_MAX_VALUE_STRING)
    }
    [void] add_2($address, $index) {
        try {
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($index)
            $values.add_1($this.userName)
            $values.add_1([StringUtil]::getInstance_0().EMPTY_STRING)
            $values.add_1($address.getName_0())
            $values.add_1($address.getStreet_0())
            $values.add_1($address.getCity_0())
            $values.add_1($address.getState_0())
            $values.add_1($address.getCode_0())
            $values.add_1($address.getCountry_0())
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $values.add_1($time)
            ([AbSqlBean]$this).insert_1($values)
            $this.setDefault_1($this.getLastId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'add')
            }
        } catch {
            $jcaughtN74935 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74935, [Exception])) {
                $e = $jcaughtN74935
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN74935
            }
        }
    }
    [void] update_1($address) {
        try {
            $addressHashMap = $address.toHashMap_0()
            $whereKeyValuePairs = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyValuePairs.put_2([StreetAddressData]::ID, $address.getId_0())
            $whereKeyValuePairs.put_2([UserData]::USERNAME, $this.userName)
            ([AbSqlBean]$this).updateWhere_2($whereKeyValuePairs, $addressHashMap)
            $this.setDefault_1($address.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'update')
            }
        } catch {
            $jcaughtN75867 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75867, [Exception])) {
                $e = $jcaughtN75867
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN75867
            }
        }
    }
    [object] getLastId_0() {
        return ([AbSqlBean]$this).getLargestIntegerInColumnWhere_3([StreetAddressData]::ID, [UserData]::USERNAME, $this.userName)
        return $null
    }
    [object] get_0() {
        try {
            $streetAddressVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $keyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $keyAndValue.put_2([UserData]::USERNAME, $this.userName)
            $addressList = ([AbSqlBean]$this).getRows_1($keyAndValue)
            $size = $addressList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $addressHashMap = $addressList.get_1($index)
                $streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($addressHashMap)
                if ((-not [JR]::isNull($streetAddress))) {
                    $streetAddressVector.add_1($streetAddress)
                }
            }
            return $streetAddressVector
        } catch {
            $jcaughtN76549 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76549, [Exception])) {
                $e = $jcaughtN76549
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN76549
            }
        }
        return $null
    }
    [object] get_1($index) {
        try {
            $keyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $keyAndValue.put_2([UserData]::USERNAME, $this.userName)
            $keyAndValue.put_2([StreetAddressData]::ID, $index.toString_0())
            $addressHashMap = ([AbSqlBean]$this).getRow_1($keyAndValue)
            if ((-not [JR]::isNull($addressHashMap))) {
                return [StreetAddress]::new().jinit_StreetAddress_1($addressHashMap)
            } else {
                return $null
            }
        } catch {
            $jcaughtN77264 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77264, [Exception])) {
                $e = $jcaughtN77264
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN77264
            }
        }
        return $null
    }
    [object] getDefault_0() {
        try {
            $addressHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue.put_2([StreetAddressData]::DEFAULT, [StreetAddressData]::DEFAULT)
            $updateKeyAndValue.put_2([UserData]::USERNAME, $this.userName)
            $addressHashMap = ([AbSqlBean]$this).getRow_1($updateKeyAndValue)
            if ((-not [JR]::isNull($addressHashMap))) {
                $streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($addressHashMap)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'getDefault')
                }
                return $streetAddress
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3('No Default Address Found', $this, 'getDefault')
                }
                return $null
            }
        } catch {
            $jcaughtN77777 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77777, [Exception])) {
                $e = $jcaughtN77777
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getDefault', $e)
            }
            return $null
            } else {
                throw $jcaughtN77777
            }
        }
        return $null
    }
    [void] setDefault_1($value) {
        try {
            $updateKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue.put_2([UserData]::USERNAME, $this.userName)
            $streetAddress = $this.getDefault_0()
            if ((-not [JR]::isNull($streetAddress))) {
                $updateKeyAndValue.put_2([StreetAddressData]::DEFAULT, [StringUtil]::getInstance_0().EMPTY_STRING)
                $whereKeyAndValue.put_2([StreetAddressData]::ID, $streetAddress.getId_0())
                ([AbSqlBean]$this).updateWhere_2($whereKeyAndValue, $updateKeyAndValue)
            }
            $whereKeyAndValue.put_2([StreetAddressData]::ID, $value)
            $updateKeyAndValue.put_2([StreetAddressData]::DEFAULT, [StreetAddressData]::DEFAULT)
            ([AbSqlBean]$this).updateWhere_2($whereKeyAndValue, $updateKeyAndValue)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'setDefault')
            }
        } catch {
            $jcaughtN78540 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78540, [Exception])) {
                $e = $jcaughtN78540
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'setShippingAddress', $e)
            }
            } else {
                throw $jcaughtN78540
            }
        }
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.getTableName_0()).append_1($this.sqlStrings.START).append_1([StreetAddressData]::ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1([UserData]::USERNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([StreetAddressData]::DEFAULT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([StreetAddressData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([StreetAddressData]::STREET).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([StreetAddressData]::CITY).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([StreetAddressData]::STATE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([StreetAddressData]::CODE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([StreetAddressData]::COUNTRY).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([StreetAddressData]::ID).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] drop_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


