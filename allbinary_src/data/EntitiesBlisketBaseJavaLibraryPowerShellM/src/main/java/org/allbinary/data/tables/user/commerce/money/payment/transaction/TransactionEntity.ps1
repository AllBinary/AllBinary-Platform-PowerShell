# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionEntity : AbSqlBean {
    static [string] $jinterfaces = ' TransactionEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_TransactionEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'vtrans'
    }
    [object] jinit_TransactionEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_TransactionEntity()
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
            $jcaughtN75004 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75004, [Exception])) {
                $e = $jcaughtN75004
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'remove', $e)
            }
            } else {
                throw $jcaughtN75004
            }
        }
    }
    [void] add_3($userName, $orderNumber, $paymentTransactionInterface) {
        try {
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($orderNumber)
            $values.add_1($userName)
            $values.addAllList_1($paymentTransactionInterface.toVector_0())
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $values.add_1($time)
            $values.add_1($time)
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'add')
            }
        } catch {
            $jcaughtN75527 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75527, [Exception])) {
                $e = $jcaughtN75527
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN75527
            }
        }
    }
    [object] createTableStatement_0() {
        $paymentTransactionKeysFactory = [PaymentTransactionKeysFactory]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1([OrderData]::ID).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([UserData]::USERNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.TRXTYPE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.TENDER.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ACCT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.EXPDATE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.AMT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.AUTHCODE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.MICR.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.CHECKNUM.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.NAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.STREET.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.CITY.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.STATE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ZIP.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DL.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.EMAIL.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.COMMENT1.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.COMMENT2.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ORIGID.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.PONUM.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DESC.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DESC1TO4.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.INVNUM.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOZIP.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SWIPE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.TAXAMT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.COMMCARD.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DUTYAMT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.FREIGHTAMT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ORDERDATE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.TAXEXEMPT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.COUNTRYCODE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.CUSTCODE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.CVV2.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ABA.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.ACCTTYPE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DISCOUNT.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.FIRSTNAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.LASTNAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPFROMZIP.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.PRENOTE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.CHKTYPE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.DOB.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.PHONENUM.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SS.toString_0()).append_1(' VARCHAR(30) NOT NULL,').append_1($paymentTransactionKeysFactory.COMPANYNAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.COUNTRY.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOCITY.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOFIRSTNAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOLASTNAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOSTATE.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SHIPTOSTREET.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SPECIAL1.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SPECIAL2.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($paymentTransactionKeysFactory.SPECIAL3.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([OrderData]::ID).append_1($this.sqlStrings.END)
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


