# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment

class PaymentEntity : AbSqlBean {
    static [string] $jinterfaces = ' PaymentEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_PaymentEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'payment'
    }
    [object] jinit_PaymentEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_PaymentEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [object] getLastId_1($userName) {
        return ([AbSqlBean]$this).getLargestIntegerInColumnWhere_3([PaymentData]::ID, [UserData]::USERNAME, $userName)
        return $null
    }
    [void] setDefault_2($userName, $index) {
        try {
            $updateKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue.put_2([UserData]::USERNAME, $userName)
            $paymentInterface = $this.getDefault_1($userName)
            if ((-not [JR]::isNull($paymentInterface))) {
                $updateKeyAndValue.put_2([EntryData]::getInstance_0().DEFAULT, [StringUtil]::getInstance_0().EMPTY_STRING)
                $whereKeyAndValue.put_2([PaymentData]::ID, $paymentInterface.getId_0())
                ([AbSqlBean]$this).updateWhere_2($whereKeyAndValue, $updateKeyAndValue)
            }
            $updateKeyAndValue.put_2([EntryData]::getInstance_0().DEFAULT, [EntryData]::getInstance_0().DEFAULT)
            $whereKeyAndValue.put_2([PaymentData]::ID, $index.toString_0())
            ([AbSqlBean]$this).updateWhere_2($whereKeyAndValue, $updateKeyAndValue)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'setDefault')
            }
        } catch {
            $jcaughtN75781 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75781, [Exception])) {
                $e = $jcaughtN75781
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'setDefault', $e)
            }
            } else {
                throw $jcaughtN75781
            }
        }
    }
    [object] get_1($userName) {
        try {
            $paymentVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $keyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $keyAndValue.put_2([UserData]::USERNAME, $userName)
            $paymentList = ([AbSqlBean]$this).getRows_1($keyAndValue)
            $size = $paymentList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $paymentHashMap = $paymentList.get_1($index)
                $payment = [Payment]::new().jinit_Payment_1($paymentHashMap)
                if ((-not [JR]::isNull($payment))) {
                    $paymentVector.add_1($payment)
                }
            }
            return $paymentVector
        } catch {
            $jcaughtN76670 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76670, [Exception])) {
                $e = $jcaughtN76670
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN76670
            }
        }
        return $null
    }
    [object] getDefault_1($userName) {
        try {
            $paymentHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue.put_2([EntryData]::getInstance_0().DEFAULT, [EntryData]::getInstance_0().DEFAULT)
            $updateKeyAndValue.put_2([UserData]::USERNAME, $userName)
            $paymentHashMap = ([AbSqlBean]$this).getRow_1($updateKeyAndValue)
            if ((-not [JR]::isNull($paymentHashMap))) {
                $payment = [Payment]::new().jinit_Payment_1($paymentHashMap)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'getDefault')
                }
                return $payment
            } else {
                return $null
            }
        } catch {
            $jcaughtN77398 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77398, [Exception])) {
                $e = $jcaughtN77398
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getDefault', $e)
            }
            return $null
            } else {
                throw $jcaughtN77398
            }
        }
        return $null
    }
    [void] remove_2($userName, $index) {
        try {
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap.put_2([UserData]::USERNAME, $userName)
            $whereHashMap.put_2([PaymentData]::ID, $index.toString_0())
            ([AbSqlBean]$this).deleteWhere_1($whereHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'remove')
            }
        } catch {
            $jcaughtN78107 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78107, [Exception])) {
                $e = $jcaughtN78107
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'remove', $e)
            }
            } else {
                throw $jcaughtN78107
            }
        }
    }
    [void] add_2($userName, $paymentInterface) {
        try {
            $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $vector.add_1([PaymentIdGenerator]::new().jinit_PaymentIdGenerator_0().getNext_0())
            $vector.add_1($userName)
            $vector.add_1([StringUtil]::getInstance_0().EMPTY_STRING)
            $vector.add_1($paymentInterface.getName_0())
            $vector.add_1($paymentInterface.getType_0())
            $vector.add_1($paymentInterface.getExpiration_0())
            $random = [Random]::new().jinit_Random_0().nextInt_1([SuperCrypt]::KEYMAX)
            $vector.add_1([SuperCrypt]::new().jinit_SuperCrypt_1($random).encrypt_1($paymentInterface.getNumber_0()))
            $vector.add_1($random.toString_0())
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $vector.add_1($time)
            ([AbSqlBean]$this).insert_1($vector)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'add')
            }
        } catch {
            $jcaughtN78638 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78638, [Exception])) {
                $e = $jcaughtN78638
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN78638
            }
        }
    }
    [object] createTableStatement_0() {
        $entryData = [EntryData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1([PaymentData]::ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1([UserData]::USERNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.DEFAULT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PaymentData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PaymentData]::TYPE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PaymentData]::EXPIRATION).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PaymentData]::NUMBER).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.ENCRYPTION).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([PaymentData]::ID).append_1($this.sqlStrings.END)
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
    [void] insert_1($values) {
        ([AbSqlBean]$this).insert_1($values)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


