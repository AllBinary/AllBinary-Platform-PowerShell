# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGateway : JObject {
    static [string] $jinterfaces = ' PaymentGatewayInterface '
    [object] $storeName = $null
    [object] $name = $null
    [object] $enable = $null
    [object] $paymentMethod = $null
    [object] $mode = $null
    [object] $testProtocol = $null
    [object] $testServer = $null
    [object] $testPort = $null
    [object] $testPath = $null
    [object] $serverProtocol = $null
    [object] $server = $null
    [object] $serverPort = $null
    [object] $serverPath = $null
    [object] $timeout = $null
    [object] $userName = $null
    [object] $password = $null
    [object] $proxyProtocol = $null
    [object] $proxyServer = $null
    [object] $proxyPort = $null
    [object] $proxyPath = $null
    [object] $proxyUserName = $null
    [object] $proxyPassword = $null
    [object] $proxyTimeout = $null
    [object] $special1 = $null
    [object] $special2 = $null
    [object] $special3 = $null
    [object] $special4 = $null
    [object] $special5 = $null
    [object] $special6 = $null
    [object] $special7 = $null
    [object] $special8 = $null
    [object] $special9 = $null
    [object] $lastModified = $null
    [object] $timeEntered = $null

    [void] initFields_PaymentGateway() {
    }
    [object] jinit_PaymentGateway_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGateway()
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $stringUtil = [StringUtil]::getInstance_0()
        $empty = $stringUtil.EMPTY_STRING
        $this.storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME.toString_0())
        $this.name = $hashMap.get_1([PaymentGatewayData]::NAME.toString_0())
        $this.enable = $stringUtil.getNonNull_1($hashMap.get_1([EntryData]::getInstance_0().ENABLE.toString_0()))
        $this.paymentMethod = $stringUtil.getNonNull_1($hashMap.get_1([PaymentData]::METHOD.toString_0()))
        $this.mode = $stringUtil.getNonNull_1($hashMap.get_1([PaymentGatewayData]::MODE.toString_0()))
        $this.testProtocol = $stringUtil.getNonNull_1($hashMap.get_1([PaymentGatewayData]::TESTPROTOCOL.toString_0()))
        $this.testServer = $stringUtil.getNonNull_1($hashMap.get_1([PaymentGatewayData]::TESTSERVER.toString_0()))
        $this.testPort = $stringUtil.getNonNull_1($hashMap.get_1([PaymentGatewayData]::TESTPORT.toString_0()))
        $this.testPath = $hashMap.get_1([PaymentGatewayData]::TESTPATH.toString_0())
        if (([JR]::isNull($this.testPath))) {
            $this.testPath = $empty
        }
        $this.serverProtocol = $hashMap.get_1([PaymentGatewayData]::SERVERPROTOCOL.toString_0())
        if (([JR]::isNull($this.serverProtocol))) {
            $this.serverProtocol = $empty
        }
        $this.server = $hashMap.get_1([PaymentGatewayData]::SERVER.toString_0())
        if (([JR]::isNull($this.server))) {
            $this.server = $empty
        }
        $this.serverPort = $hashMap.get_1([PaymentGatewayData]::SERVERPORT.toString_0())
        if (([JR]::isNull($this.serverPort))) {
            $this.serverPort = $empty
        }
        $this.serverPath = $hashMap.get_1([PaymentGatewayData]::SERVERPATH.toString_0())
        if (([JR]::isNull($this.serverPath))) {
            $this.serverPath = $empty
        }
        $this.userName = $hashMap.get_1([UserData]::USERNAME.toString_0())
        if (([JR]::isNull($this.userName))) {
            $this.userName = $empty
        }
        $this.password = $hashMap.get_1([UserData]::PASSWORD.toString_0())
        if (([JR]::isNull($this.password))) {
            $this.password = $empty
        }
        $this.timeout = $hashMap.get_1([PaymentGatewayData]::TIMEOUT.toString_0())
        if (([JR]::isNull($this.timeout))) {
            $this.timeout = $empty
        }
        $this.proxyProtocol = $hashMap.get_1([PaymentGatewayData]::PROXYPROTOCOL.toString_0())
        if (([JR]::isNull($this.proxyProtocol))) {
            $this.proxyProtocol = $empty
        }
        $this.proxyServer = $hashMap.get_1([PaymentGatewayData]::PROXYSERVER.toString_0())
        if (([JR]::isNull($this.proxyServer))) {
            $this.proxyServer = $empty
        }
        $this.proxyPort = $hashMap.get_1([PaymentGatewayData]::PROXYPORT.toString_0())
        if (([JR]::isNull($this.proxyPort))) {
            $this.proxyPort = $empty
        }
        $this.proxyPath = $hashMap.get_1([PaymentGatewayData]::PROXYPATH.toString_0())
        if (([JR]::isNull($this.proxyPath))) {
            $this.proxyPath = $empty
        }
        $this.proxyUserName = $hashMap.get_1([PaymentGatewayData]::PROXYUSERNAME.toString_0())
        if (([JR]::isNull($this.proxyUserName))) {
            $this.proxyUserName = $empty
        }
        $this.proxyPassword = $hashMap.get_1([PaymentGatewayData]::PROXYPASSWORD.toString_0())
        if (([JR]::isNull($this.proxyPassword))) {
            $this.proxyPassword = $empty
        }
        $this.proxyTimeout = $hashMap.get_1([PaymentGatewayData]::PROXYTIMEOUT.toString_0())
        if (([JR]::isNull($this.proxyTimeout))) {
            $this.proxyTimeout = $empty
        }
        $this.special1 = $hashMap.get_1([PaymentGatewayData]::SPECIAL1.toString_0())
        if (([JR]::isNull($this.special1))) {
            $this.special1 = $empty
        }
        $this.special2 = $hashMap.get_1([PaymentGatewayData]::SPECIAL2.toString_0())
        if (([JR]::isNull($this.special2))) {
            $this.special2 = $empty
        }
        $this.special3 = $hashMap.get_1([PaymentGatewayData]::SPECIAL3.toString_0())
        if (([JR]::isNull($this.special3))) {
            $this.special3 = $empty
        }
        $this.special4 = $hashMap.get_1([PaymentGatewayData]::SPECIAL4.toString_0())
        if (([JR]::isNull($this.special4))) {
            $this.special4 = $empty
        }
        $this.special5 = $hashMap.get_1([PaymentGatewayData]::SPECIAL5.toString_0())
        if (([JR]::isNull($this.special5))) {
            $this.special5 = $empty
        }
        $this.special6 = $hashMap.get_1([PaymentGatewayData]::SPECIAL6.toString_0())
        if (([JR]::isNull($this.special6))) {
            $this.special6 = $empty
        }
        $this.special7 = $hashMap.get_1([PaymentGatewayData]::SPECIAL7.toString_0())
        if (([JR]::isNull($this.special7))) {
            $this.special7 = $empty
        }
        $this.special8 = $hashMap.get_1([PaymentGatewayData]::SPECIAL8.toString_0())
        if (([JR]::isNull($this.special8))) {
            $this.special8 = $empty
        }
        $this.special9 = $hashMap.get_1([PaymentGatewayData]::SPECIAL9.toString_0())
        if (([JR]::isNull($this.special9))) {
            $this.special9 = $empty
        }
        $this.lastModified = $hashMap.get_1([EntryData]::getInstance_0().LASTMODIFIED.toString_0())
        if (([JR]::isNull($this.lastModified))) {
            $this.lastModified = $empty
        }
        $this.timeEntered = $hashMap.get_1([EntryData]::getInstance_0().TIMECREATED.toString_0())
        if (([JR]::isNull($this.timeEntered))) {
            $this.timeEntered = $empty
        }
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getEnable_0() {
        return $this.enable
        return $null
    }
    [object] getPaymentMethod_0() {
        return $this.paymentMethod
        return $null
    }
    [object] getMode_0() {
        return $this.mode
        return $null
    }
    [object] getTestProtocol_0() {
        return $this.testProtocol
        return $null
    }
    [object] getTestServer_0() {
        return $this.testServer
        return $null
    }
    [object] getTestPort_0() {
        return $this.testPort
        return $null
    }
    [object] getTestPath_0() {
        return $this.testPath
        return $null
    }
    [object] getServerProtocol_0() {
        return $this.serverProtocol
        return $null
    }
    [object] getServer_0() {
        return $this.server
        return $null
    }
    [object] getServerPort_0() {
        return $this.serverPort
        return $null
    }
    [object] getServerPath_0() {
        return $this.serverPath
        return $null
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getPassword_0() {
        return $this.password
        return $null
    }
    [object] getProxyProtocol_0() {
        return $this.proxyProtocol
        return $null
    }
    [object] getProxyServer_0() {
        return $this.proxyServer
        return $null
    }
    [object] getProxyPath_0() {
        return $this.proxyPath
        return $null
    }
    [object] getProxyPort_0() {
        return $this.proxyPort
        return $null
    }
    [object] getProxyUserName_0() {
        return $this.proxyUserName
        return $null
    }
    [object] getProxyPassword_0() {
        return $this.proxyPassword
        return $null
    }
    [object] getTimeout_0() {
        return $this.timeout
        return $null
    }
    [object] getProxyTimeout_0() {
        return $this.proxyTimeout
        return $null
    }
    [object] getSpecial1_0() {
        return $this.special1
        return $null
    }
    [object] getSpecial2_0() {
        return $this.special2
        return $null
    }
    [object] getSpecial3_0() {
        return $this.special3
        return $null
    }
    [object] getSpecial4_0() {
        return $this.special4
        return $null
    }
    [object] getSpecial5_0() {
        return $this.special5
        return $null
    }
    [object] getSpecial6_0() {
        return $this.special6
        return $null
    }
    [object] getSpecial7_0() {
        return $this.special7
        return $null
    }
    [object] getSpecial8_0() {
        return $this.special8
        return $null
    }
    [object] getSpecial9_0() {
        return $this.special9
        return $null
    }
    [object] getLastModified_0() {
        return $this.lastModified
        return $null
    }
    [object] getTimeEntered_0() {
        return $this.timeEntered
        return $null
    }
    [void] setEnable_1($value) {
        $this.enable = $value
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setPaymentMethod_1($value) {
        $this.paymentMethod = $value
    }
    [void] setMode_1($value) {
        $this.mode = $value
    }
    [void] setTestProtocol_1($value) {
        $this.testProtocol = $value
    }
    [void] setTestServer_1($value) {
        $this.testServer = $value
    }
    [void] setTestPort_1($value) {
        $this.testPort = $value
    }
    [void] setTestPath_1($value) {
        $this.testPath = $value
    }
    [void] setServerProtocol_1($value) {
        $this.serverProtocol = $value
    }
    [void] setServer_1($value) {
        $this.server = $value
    }
    [void] setServerPort_1($value) {
        $this.serverPort = $value
    }
    [void] setServerPath_1($value) {
        $this.serverPath = $value
    }
    [void] setTimeout_1($value) {
        $this.timeout = $value
    }
    [void] setUserName_1($value) {
        $this.userName = $value
    }
    [void] setPassword_1($value) {
        $this.password = $value
    }
    [void] setProxyProtocol_1($value) {
        $this.proxyProtocol = $value
    }
    [void] setProxyServer_1($value) {
        $this.proxyServer = $value
    }
    [void] setProxyPort_1($value) {
        $this.proxyPort = $value
    }
    [void] setProxyPath_1($value) {
        $this.proxyPath = $value
    }
    [void] setProxyUserName_1($value) {
        $this.proxyUserName = $value
    }
    [void] setProxyPassword_1($value) {
        $this.proxyPassword = $value
    }
    [void] setProxyTimeout_1($value) {
        $this.proxyTimeout = $value
    }
    [void] setSpecial1_1($value) {
        $this.special1 = $value
    }
    [void] setSpecial2_1($value) {
        $this.special2 = $value
    }
    [void] setSpecial3_1($value) {
        $this.special3 = $value
    }
    [void] setSpecial4_1($value) {
        $this.special4 = $value
    }
    [void] setSpecial5_1($value) {
        $this.special5 = $value
    }
    [void] setSpecial6_1($value) {
        $this.special6 = $value
    }
    [void] setSpecial7_1($value) {
        $this.special7 = $value
    }
    [void] setSpecial8_1($value) {
        $this.special8 = $value
    }
    [void] setSpecial9_1($value) {
        $this.special9 = $value
    }
    [void] setLastModified_1($value) {
        $this.lastModified = $value
    }
    [void] setTimeEntered_1($value) {
        $this.timeEntered = $value
    }
    [object] toHashMap_0() {
        return $this.toHashMap_1($true)
        return $null
    }
    [object] toHashMap_1($isEncrypted) {
        $paymentGatewayHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $paymentGatewayHashMap.put_2([EntryData]::getInstance_0().ENABLE, $this.enable)
        $paymentGatewayHashMap.put_2([StoreFrontData]::getInstance_0().NAME.toString_0(), $this.storeName)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::NAME.toString_0(), $this.getName_0())
        $paymentGatewayHashMap.put_2([PaymentData]::METHOD.toString_0(), $this.paymentMethod)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::MODE.toString_0(), $this.mode)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::TESTPROTOCOL.toString_0(), $this.testProtocol)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::TESTSERVER.toString_0(), $this.testServer)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::TESTPORT.toString_0(), $this.testPort)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::TESTPATH.toString_0(), $this.testPath)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::SERVERPROTOCOL.toString_0(), $this.serverProtocol)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::SERVER.toString_0(), $this.server)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::SERVERPORT.toString_0(), $this.serverPort)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::SERVERPATH.toString_0(), $this.serverPath)
        if ($isEncrypted) {
            $superCrypt = [SuperCrypt]::new().jinit_SuperCrypt_1([PaymentGatewayData]::CRYPTNUM)
            $paymentGatewayHashMap.put_2([UserData]::USERNAME.toString_0(), $superCrypt.encrypt_1($this.userName))
            $paymentGatewayHashMap.put_2([UserData]::PASSWORD.toString_0(), $superCrypt.encrypt_1($this.password))
        } else {
            $paymentGatewayHashMap.put_2([UserData]::USERNAME.toString_0(), $this.userName)
            $paymentGatewayHashMap.put_2([UserData]::PASSWORD.toString_0(), $this.password)
        }
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::TIMEOUT.toString_0(), $this.timeout)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYPROTOCOL.toString_0(), $this.proxyProtocol)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYSERVER.toString_0(), $this.proxyServer)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYPORT.toString_0(), $this.proxyPort)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYPATH.toString_0(), $this.proxyPath)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYUSERNAME.toString_0(), $this.proxyUserName)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYPASSWORD.toString_0(), $this.proxyPassword)
        $paymentGatewayHashMap.put_2([PaymentGatewayData]::PROXYTIMEOUT.toString_0(), $this.proxyTimeout)
        if ($isEncrypted) {
            $superCrypt = [SuperCrypt]::new().jinit_SuperCrypt_1([PaymentGatewayData]::CRYPTNUM)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL1.toString_0(), $superCrypt.encrypt_1($this.special1))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL2.toString_0(), $superCrypt.encrypt_1($this.special2))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL3.toString_0(), $superCrypt.encrypt_1($this.special3))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL4.toString_0(), $superCrypt.encrypt_1($this.special4))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL5.toString_0(), $superCrypt.encrypt_1($this.special5))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL6.toString_0(), $superCrypt.encrypt_1($this.special6))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL7.toString_0(), $superCrypt.encrypt_1($this.special7))
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL8.toString_0(), $superCrypt.encrypt_1($this.special8))
        } else {
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL1.toString_0(), $this.special1)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL2.toString_0(), $this.special2)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL3.toString_0(), $this.special3)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL4.toString_0(), $this.special4)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL5.toString_0(), $this.special5)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL6.toString_0(), $this.special6)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL7.toString_0(), $this.special7)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL8.toString_0(), $this.special8)
            $paymentGatewayHashMap.put_2([PaymentGatewayData]::SPECIAL9.toString_0(), $this.special9)
        }
        $paymentGatewayHashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED.toString_0(), $this.lastModified)
        return $paymentGatewayHashMap
        return $null
    }
    [object] toVector_0() {
        return $this.toVector_1($true)
        return $null
    }
    [object] toVector_1($isEncrypted) {
        $updateVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $updateVector.add_1($this.enable)
        $updateVector.add_1($this.storeName)
        $updateVector.add_1($this.getName_0())
        $updateVector.add_1($this.paymentMethod)
        $updateVector.add_1($this.mode)
        $updateVector.add_1($this.testProtocol)
        $updateVector.add_1($this.testServer)
        $updateVector.add_1($this.testPort)
        $updateVector.add_1($this.testPath)
        $updateVector.add_1($this.serverProtocol)
        $updateVector.add_1($this.server)
        $updateVector.add_1($this.serverPort)
        $updateVector.add_1($this.serverPath)
        if ($isEncrypted) {
            $superCrypt = [SuperCrypt]::new().jinit_SuperCrypt_1([PaymentGatewayData]::CRYPTNUM)
            $updateVector.add_1($superCrypt.encrypt_1($this.userName))
            $updateVector.add_1($superCrypt.encrypt_1($this.password))
        } else {
            $updateVector.add_1($this.userName)
            $updateVector.add_1($this.password)
        }
        $updateVector.add_1($this.timeout)
        $updateVector.add_1($this.proxyProtocol)
        $updateVector.add_1($this.proxyServer)
        $updateVector.add_1($this.proxyPort)
        $updateVector.add_1($this.proxyPath)
        $updateVector.add_1($this.proxyUserName)
        $updateVector.add_1($this.proxyPassword)
        $updateVector.add_1($this.proxyTimeout)
        if ($isEncrypted) {
            $superCrypt = [SuperCrypt]::new().jinit_SuperCrypt_1([PaymentGatewayData]::CRYPTNUM)
            $updateVector.add_1($superCrypt.encrypt_1($this.special1))
            $updateVector.add_1($superCrypt.encrypt_1($this.special2))
            $updateVector.add_1($superCrypt.encrypt_1($this.special3))
            $updateVector.add_1($superCrypt.encrypt_1($this.special4))
            $updateVector.add_1($superCrypt.encrypt_1($this.special5))
            $updateVector.add_1($superCrypt.encrypt_1($this.special6))
            $updateVector.add_1($superCrypt.encrypt_1($this.special7))
            $updateVector.add_1($superCrypt.encrypt_1($this.special8))
            $updateVector.add_1($superCrypt.encrypt_1($this.special9))
        } else {
            $updateVector.add_1($this.special1)
            $updateVector.add_1($this.special2)
            $updateVector.add_1($this.special3)
            $updateVector.add_1($this.special4)
            $updateVector.add_1($this.special5)
            $updateVector.add_1($this.special6)
            $updateVector.add_1($this.special7)
            $updateVector.add_1($this.special8)
            $updateVector.add_1($this.special9)
        }
        return $updateVector
        return $null
    }
    [object] getKey_0() {
        return [PaymentGatewayPrimaryKey]::new().jinit_PaymentGatewayPrimaryKey_2($this.getStoreName_0(), $this.getName_0())
        return $null
    }
}


