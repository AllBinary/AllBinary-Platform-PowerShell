# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionResultEntity : AbSqlBean {
    static [string] $jinterfaces = ' TransactionResultEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_TransactionResultEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'vresults'
    }
    [object] jinit_TransactionResultEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_TransactionResultEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] remove_2($userName, $orderNumber) {
        try {
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap.put_2([OrderData]::ID, $orderNumber)
            $whereHashMap.put_2([UserData]::USERNAME, $userName)
            ([AbSqlBean]$this).deleteWhere_1($whereHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'remove')
            }
        } catch {
            $jcaughtN74421 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74421, [Exception])) {
                $e = $jcaughtN74421
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'remove', $e)
            }
            } else {
                throw $jcaughtN74421
            }
        }
    }
    [void] add_3($userName, $orderNumber, $transactionResultInterface) {
        try {
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($orderNumber)
            $values.add_1($userName)
            $values.addAllList_1($transactionResultInterface.getValues_0())
            $calendar = [Calendar]::getInstance_0()
            $time = $calendar.getTimeInMillis_0().toString_0()
            $values.add_1($time)
            $values.add_1($time)
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'add')
            }
        } catch {
            $jcaughtN74944 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74944, [Exception])) {
                $e = $jcaughtN74944
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN74944
            }
        }
    }
    [object] getTransactionResultInterface_1($orderNumber) {
        try {
            $resultHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $updateKeyAndValue.put_2([OrderData]::ID, $orderNumber)
            $resultHashMap = ([AbSqlBean]$this).getRow_1($updateKeyAndValue)
            if ((-not [JR]::isNull($resultHashMap))) {
                $transactionResult = [TransactionResult]::new().jinit_TransactionResult_1($resultHashMap)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'getTransactionResultInterface')
                }
                return $transactionResult
            } else {
                return $null
            }
        } catch {
            $jcaughtN75638 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75638, [Exception])) {
                $e = $jcaughtN75638
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getTransactionResultInterface', $e)
            }
            return $null
            } else {
                throw $jcaughtN75638
            }
        }
        return $null
    }
    [object] createTableStatement_0() {
        $paymentTransactionKeysFactory = [PaymentTransactionKeysFactory]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1([OrderData]::ID).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([UserData]::USERNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.RESULT.toString_0()).append_1($this.sqlTypeStrings.MAX_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.PNREF.toString_0()).append_1($this.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.RESPMSG.toString_0()).append_1($this.sqlTypeStrings.BLOB_NOT_NULL).append_1($paymentTransactionKeysFactory.AUTHCODE.toString_0()).append_1($this.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.AVSADDR.toString_0()).append_1($this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.AVSZIP.toString_0()).append_1($this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ORIGRESULT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.STATUS.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.FRAUDCODE.toString_0()).append_1($this.sqlTypeStrings.TWO_INT_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.FRAUDMSG.toString_0()).append_1($this.sqlTypeStrings.MAX_INT_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.ERRCODE.toString_0()).append_1($this.sqlTypeStrings.MAX_INT_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.SCORE.toString_0()).append_1($this.sqlTypeStrings.THREE_INT_NOT_NULL)
        $stringBuffer.append_1($paymentTransactionKeysFactory.REASON1.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.REASON2.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.REASON3.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION1.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION2.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION3.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION4.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION5.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION6.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1($paymentTransactionKeysFactory.EXCEPTION7.toString_0()).append_1($this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([OrderData]::ID).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


