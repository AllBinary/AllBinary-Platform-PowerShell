# Generated Code Do Not Modify
# package org.allbinary.business.installer

class InitDbCrypted : AbDatabaseManagement {
    [object] $logUtil = $null
    [object] $userDbInitInfo = $null
    [object] $inventoryDbInitInfo = $null
    [object] $historyDbInitInfo = $null
    [object] $staticpagesDbInitInfo = $null
    [object] $logDbInitInfo = $null
    [object] $SQL_FILE = $null

    [void] initFields_InitDbCrypted() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.SQL_FILE = 'initWeblisket.sql'
    }
    [object] jinit_InitDbCrypted_1($databaseConnectionInfoInterface) {
        $this.jinit_AbDatabaseManagement_1($databaseConnectionInfoInterface)
        $this.initFields_InitDbCrypted()
        return $this
    }
    [object] addUsers_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.METHOD_ADD_USERS)
            $this.userDbInitInfo = [UserDbInitInfo]::new().jinit_UserDbInitInfo_0()
            $this.inventoryDbInitInfo = [InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0()
            $this.historyDbInitInfo = [HistoryDbInitInfo]::new().jinit_HistoryDbInitInfo_0()
            $this.staticpagesDbInitInfo = [StaticPagesDbInitInfo]::new().jinit_StaticPagesDbInitInfo_0()
            $this.logDbInitInfo = [LogDbInitInfo]::new().jinit_LogDbInitInfo_0()
            $CUSTOMERDB = $this.userDbInitInfo.getName_0()
            $CUSTOMERDBUSER = $this.userDbInitInfo.getUserName_0()
            $CUSTOMERDBPASSWORD = $this.userDbInitInfo.getPassword_0()
            if ((-not $this.addDbUser_3($CUSTOMERDB, $CUSTOMERDBUSER, $CUSTOMERDBPASSWORD))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_USER) + $CUSTOMERDBUSER), $this, $this.METHOD_ADD_USERS)
                return $false
            }
            $INVENTORYDB = $this.inventoryDbInitInfo.getName_0()
            $INVENTORYDBUSER = $this.inventoryDbInitInfo.getUserName_0()
            $INVENTORYDBPASSWORD = $this.inventoryDbInitInfo.getPassword_0()
            if ((-not $this.addDbUser_3($INVENTORYDB, $INVENTORYDBUSER, $INVENTORYDBPASSWORD))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_USER) + $INVENTORYDBUSER), $this, $this.METHOD_ADD_USERS)
                return $false
            }
            $HISTORYDB = $this.historyDbInitInfo.getName_0()
            $HISTORYDBUSER = $this.historyDbInitInfo.getUserName_0()
            $HISTORYDBPASSWORD = $this.historyDbInitInfo.getPassword_0()
            if ((-not $this.addDbUser_3($HISTORYDB, $HISTORYDBUSER, $HISTORYDBPASSWORD))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_USER) + $HISTORYDBUSER), $this, $this.METHOD_ADD_USERS)
                return $false
            }
            $STATICPAGESDB = $this.staticpagesDbInitInfo.getName_0()
            $STATICPAGESDBUSER = $this.staticpagesDbInitInfo.getUserName_0()
            $STATICPAGESDBPASSWORD = $this.staticpagesDbInitInfo.getPassword_0()
            if ((-not $this.addDbUser_3($STATICPAGESDB, $STATICPAGESDBUSER, $STATICPAGESDBPASSWORD))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_USER) + $STATICPAGESDBUSER), $this, $this.METHOD_ADD_USERS)
                return $false
            }
            $LOGDB = $this.logDbInitInfo.getName_0()
            $LOGDBUSER = $this.logDbInitInfo.getUserName_0()
            $LOGDBPASSWORD = $this.logDbInitInfo.getPassword_0()
            if ((-not $this.addDbUser_3($LOGDB, $LOGDBUSER, $LOGDBPASSWORD))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_USER) + $LOGDBUSER), $this, $this.METHOD_ADD_USERS)
                return $false
            }
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.METHOD_ADD_USERS)
            return $true
        } catch {
            $jcaughtN76049 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76049, [Exception])) {
                $e = $jcaughtN76049
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.METHOD_ADD_USERS, $e)
            return $true
            } else {
                throw $jcaughtN76049
            }
        }
        return $null
    }
    [object] addDatabases_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.METHOD_ADD_DATABASES)
            $this.userDbInitInfo = [UserDbInitInfo]::new().jinit_UserDbInitInfo_0()
            $this.inventoryDbInitInfo = [InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0()
            $this.historyDbInitInfo = [HistoryDbInitInfo]::new().jinit_HistoryDbInitInfo_0()
            $this.staticpagesDbInitInfo = [StaticPagesDbInitInfo]::new().jinit_StaticPagesDbInitInfo_0()
            $this.logDbInitInfo = [LogDbInitInfo]::new().jinit_LogDbInitInfo_0()
            $CUSTOMERDB = $this.userDbInitInfo.getName_0()
            if ((-not $this.addDb_1($CUSTOMERDB))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_DATABASE) + $CUSTOMERDB), $this, $this.METHOD_ADD_DATABASES)
                return $false
            }
            $INVENTORYDB = $this.inventoryDbInitInfo.getName_0()
            if ((-not $this.addDb_1($INVENTORYDB))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_DATABASE) + $INVENTORYDB), $this, $this.METHOD_ADD_DATABASES)
                return $false
            }
            $HISTORYDB = $this.historyDbInitInfo.getName_0()
            if ((-not $this.addDb_1($HISTORYDB))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_DATABASE) + $HISTORYDB), $this, $this.METHOD_ADD_DATABASES)
                return $false
            }
            $STATICPAGESDB = $this.staticpagesDbInitInfo.getName_0()
            if ((-not $this.addDb_1($STATICPAGESDB))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_DATABASE) + $STATICPAGESDB), $this, $this.METHOD_ADD_DATABASES)
                return $false
            }
            $LOGDB = $this.logDbInitInfo.getName_0()
            if ((-not $this.addDb_1($LOGDB))) {
                $this.logUtil.putF_3(([JR]::str($this.UNABLE_TO_CREATE_DATABASE) + $LOGDB), $this, $this.METHOD_ADD_DATABASES)
                return $false
            }
            $file = [FileFactory]::getInstance_0().getInstance_1($this.SQL_FILE)
            $file.createNewFile_0()
            $idOutData = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($file)
            $idOutData.writeBytes_1($this.sqlCommandLog.toString_0())
            return $true
        } catch {
            $jcaughtN77890 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77890, [Exception])) {
                $e = $jcaughtN77890
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.METHOD_ADD_DATABASES, $e)
            return $true
            } else {
                throw $jcaughtN77890
            }
        }
        return $null
    }
    [object] addTables_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.METHOD_ADD_TABLES)
            $stringBuffer.append_1([UserEntityFactory]::getInstance_0().createTable_0())
            $stringBuffer.append_1([StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().createTable_0())
            $stringBuffer.append_1([BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.stringUtil.EMPTY_STRING).createTable_0())
            $stringBuffer.append_1([ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.stringUtil.EMPTY_STRING).createTable_0())
            $stringBuffer.append_1([PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0().createTable_0())
            $stringBuffer.append_1([QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0().createTable_0())
            $stringBuffer.append_1([OrderHistoryEntityFactory]::getInstance_0().createTable_0())
            $stringBuffer.append_1([OrderItemsEntityFactory]::getInstance_0().createTable_0())
            $stringBuffer.append_1([TransactionEntityFactory]::getInstance_0().getTransactionEntityInstance_0().createTable_0())
            $stringBuffer.append_1([TransactionResultEntityFactory]::getInstance_0().getTransactionResultEntityInstance_0().createTable_0())
            $stringBuffer.append_1([PaymentGatewayEntityFactory]::getInstance_0().createTable_0())
            $stringBuffer.append_1([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().createTable_0())
            $stringBuffer.append_1([InitInfoEntity]::new().jinit_InitInfoEntity_0().createTable_0())
            $stringBuffer.append_1([LogTableEntityFactory]::getInstance_0().getLogTableEntityInstance_0().createTable_0())
            $stringBuffer.append_1([StaticPagesEntityFactory]::getInstance_0().getStaticPagesEntityInstance_0().createTable_0())
            $stringBuffer.append_1([TransformInfoEntityBuilder]::getInstance_0().createTable_0())
            $this.logUtil.putF_3(([JR]::str($this.ADD_TABLES_RESULTS_LABEL) + $stringBuffer.toString_0()), $this, $this.METHOD_ADD_TABLES)
            return $true
        } catch {
            $jcaughtN79321 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79321, [Exception])) {
                $e = $jcaughtN79321
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.METHOD_ADD_TABLES, $e)
            return $false
            } else {
                throw $jcaughtN79321
            }
        }
        return $null
    }
}


