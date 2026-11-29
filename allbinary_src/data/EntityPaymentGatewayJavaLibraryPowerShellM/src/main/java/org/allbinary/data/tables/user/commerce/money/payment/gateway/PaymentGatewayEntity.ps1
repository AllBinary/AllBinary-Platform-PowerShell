# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

class PaymentGatewayEntity : AbSqlBean {
    static [string] $jinterfaces = ' PaymentGatewayEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_PaymentGatewayEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'paymentgateways'
    }
    [object] jinit_PaymentGatewayEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_PaymentGatewayEntity()
        $this.setTableName_1($this.tableName)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] add_1($paymentGatewayInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'add')
            }
            $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $vector.add_1([PaymentGatewayIdGenerator]::new().jinit_PaymentGatewayIdGenerator_0().getNext_0())
            $vector.addAllList_1([PaymentGatewayEncryptedMapping]::new().jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface).toVector_0())
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $vector.add_1($time)
            $vector.add_1($time)
            ([AbSqlBean]$this).insert_1($vector)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.END, $this, 'add')
            }
        } catch {
            $jcaughtN76180 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76180, [Exception])) {
                $e = $jcaughtN76180
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'add', $e)
            }
            } else {
                throw $jcaughtN76180
            }
        }
    }
    [void] update_1($paymentGatewayInterface) {
        try {
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $paymentGatewayInterface.setLastModified_1($time)
            $whereKeyValuePairs = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyValuePairs.put_2([StoreFrontData]::getInstance_0().NAME.toString_0(), $paymentGatewayInterface.getStoreName_0())
            $whereKeyValuePairs.put_2([PaymentGatewayData]::NAME.toString_0(), $paymentGatewayInterface.getName_0())
            if ((-not [JR]::isNull($whereKeyValuePairs.get_1([EntryData]::getInstance_0().TIMECREATED)))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Don''t update TimeCreated for update'))
            }
            $updateHashMap = [PaymentGatewayEncryptedMapping]::new().jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface).toHashMap_0()
            ([AbSqlBean]$this).updateWhere_2($whereKeyValuePairs, $updateHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'update')
            }
        } catch {
            $jcaughtN76969 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76969, [Exception])) {
                $e = $jcaughtN76969
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'update', $e)
            }
            } else {
                throw $jcaughtN76969
            }
        }
    }
    [object] getPaymentGatewayInterface_2($storeName, $paymentType) {
        try {
            $paymentGatewayHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $whereKeyAndValue.put_2([StoreFrontData]::getInstance_0().NAME.toString_0(), $storeName)
            $whereKeyAndValue.put_2([PaymentGatewayData]::NAME.toString_0(), $paymentType.getName_0())
            $paymentGatewayHashMap = ([AbSqlBean]$this).getRow_1($whereKeyAndValue)
            if ((-not [JR]::isNull($paymentGatewayHashMap))) {
                $userName = $paymentGatewayHashMap.get_1([UserData]::USERNAME.toString_0())
                $password = $paymentGatewayHashMap.get_1([UserData]::PASSWORD.toString_0())
                $special1 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL1.toString_0())
                $special2 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL2.toString_0())
                $special3 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL3.toString_0())
                $special4 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL4.toString_0())
                $special5 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL5.toString_0())
                $special6 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL6.toString_0())
                $special7 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL7.toString_0())
                $special8 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL8.toString_0())
                $special9 = $paymentGatewayHashMap.get_1([PaymentGatewayData]::SPECIAL9.toString_0())
                $superCrypt = [SuperCrypt]::new().jinit_SuperCrypt_1([PaymentGatewayData]::CRYPTNUM)
                $paymentGatewayHashMap.put_2([UserData]::USERNAME.toString_0(), $superCrypt.decrypt_1($userName))
                $paymentGatewayHashMap.put_2([UserData]::PASSWORD.toString_0(), $superCrypt.decrypt_1($password))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL1.toString_0(), $superCrypt.decrypt_1($special1))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL2.toString_0(), $superCrypt.decrypt_1($special2))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL3.toString_0(), $superCrypt.decrypt_1($special3))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL4.toString_0(), $superCrypt.decrypt_1($special4))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL5.toString_0(), $superCrypt.decrypt_1($special5))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL6.toString_0(), $superCrypt.decrypt_1($special6))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL7.toString_0(), $superCrypt.decrypt_1($special7))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL8.toString_0(), $superCrypt.decrypt_1($special8))
                $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL9.toString_0(), $superCrypt.decrypt_1($special9))
                $paymentGatewayInterface = [PaymentGatewayInterfaceFactory]::new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($paymentGatewayHashMap)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'getPaymentGatewayInterface()')
                }
                return $paymentGatewayInterface
            } else {
                return [PaymentGatewayInterfaceFactory]::new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($paymentType)
            }
        } catch {
            $jcaughtN77809 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77809, [Exception])) {
                $e = $jcaughtN77809
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4(('Command Failed for paymentType: ' + $paymentType.getName_0()), $this, 'getPaymentGatewayInterface', $e)
            }
            return $null
            } else {
                throw $jcaughtN77809
            }
        }
        return $null
    }
    [object] findPaymentTypeVectorByStore_1($storeName) {
        try {
            $paymentGatewayNameVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $paymentGatewayNameVector = ([AbSqlBean]$this).getColumnWhere_3([PaymentGatewayData]::NAME.toString_0(), [StoreFrontData]::getInstance_0().NAME.toString_0(), $storeName)
            if ((-not [JR]::isNull($paymentGatewayNameVector))) {
                $paymentGatewayVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $size = $paymentGatewayNameVector.size_0()
                $i = 0
                for (; ($i -lt $size); $i++) {
                    $paymentTypeString = $paymentGatewayNameVector.get_1($i)
                    $paymentType = [BasicPaymentTypeUtil]::getInstance_0().get_1($paymentTypeString)
                    $paymentGatewayVector.add_1($paymentType)
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'findPaymentTypeVectorByStore()')
                }
                return $paymentGatewayVector
            } else {
                return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            }
        } catch {
            $jcaughtN80347 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80347, [Exception])) {
                $e = $jcaughtN80347
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'findPaymentTypeVectorByStore', $e)
            }
            return $null
            } else {
                throw $jcaughtN80347
            }
        }
        return $null
    }
    [void] remove_2($storeName, $paymentType) {
        try {
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap.put_2([StoreFrontData]::getInstance_0().NAME.toString_0(), $storeName)
            $whereHashMap.put_2([PaymentGatewayData]::NAME.toString_0(), $paymentType.getName_0())
            ([AbSqlBean]$this).deleteWhere_1($whereHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'remove')
            }
        } catch {
            $jcaughtN81193 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81193, [Exception])) {
                $e = $jcaughtN81193
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'remove', $e)
            }
            } else {
                throw $jcaughtN81193
            }
        }
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1([PaymentGatewayData]::ID.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().ENABLE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([StoreFrontData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::NAME.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentData]::METHOD)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::MODE.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::TESTPROTOCOL.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::TESTSERVER.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::TESTPORT.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::TESTPATH.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SERVERPROTOCOL.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SERVER.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SERVERPORT.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SERVERPATH.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([UserData]::USERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([UserData]::PASSWORD)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::TIMEOUT.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYPROTOCOL.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYSERVER.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYPORT.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYPATH.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYUSERNAME.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYPASSWORD.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::PROXYTIMEOUT.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL1.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL2.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL3.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL4.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL5.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL6.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL7.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL8.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentGatewayData]::SPECIAL9.toString_0())
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().LASTMODIFIED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().TIMECREATED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1([PaymentGatewayData]::ID.toString_0())
        $stringBuffer.append_1($this.sqlStrings.END)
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


