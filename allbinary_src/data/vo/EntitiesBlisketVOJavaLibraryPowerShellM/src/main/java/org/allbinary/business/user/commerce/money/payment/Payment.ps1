# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment

class Payment : JObject {
    static [string] $jinterfaces = ' PaymentInterface DomNodeInterface '
    [object] $name = $null
    [object] $expiration = $null
    [object] $encryption = $null
    [object] $number = $null
    [object] $id = $null
    [object] $type = $null
    [object] $tenderType = $null
    [object] $transactionType = $null
    [object] $aba = $null
    [object] $account = $null
    [object] $accountType = $null
    [object] $authorizationCode = $null
    [object] $checkNumber = $null
    [object] $checkType = $null
    [object] $driversLicense = $null
    [object] $magneticInkCheckReader = $null
    [object] $isDefault = $false

    [void] initFields_Payment() {
        $this.isDefault = $false
    }
    [object] jinit_Payment_1([object]$payment) {
        $this.jinit_JObject_0()
        $this.initFields_Payment()
        $this.name = $payment.get_1([PaymentData]::NAME)
        $this.type = $payment.get_1([PaymentData]::TYPE)
        $this.expiration = $payment.get_1([PaymentData]::EXPIRATION)
        $this.encryption = $payment.get_1([EntryData]::getInstance_0().ENCRYPTION)
        $this.number = [SuperCrypt]::new().jinit_SuperCrypt_1($this.encryption.intValue_0()).decrypt_1($payment.get_1([PaymentData]::NUMBER))
        $this.id = $payment.get_1([PaymentData]::ID)
        $def = $payment.get_1([EntryData]::getInstance_0().DEFAULT)
        if (((-not [JR]::isNull($def)) -and ($def.compareTo_1([EntryData]::getInstance_0().DEFAULT) -eq 0))) {
            $this.isDefault = $true
        } else {
            $this.isDefault = $false
        }
        $this.tenderType = $payment.get_1([PaymentData]::TENDERTYPE)
        $this.transactionType = $payment.get_1([PaymentData]::TRANSACTIONTYPE)
        $this.aba = $payment.get_1([PaymentData]::ABA)
        $this.account = $payment.get_1([PaymentData]::ACCOUNT)
        $this.accountType = $payment.get_1([PaymentData]::ACCOUNTTYPE)
        $this.authorizationCode = $payment.get_1([PaymentData]::AUTHORIZATIONCODE)
        $this.checkNumber = $payment.get_1([PaymentData]::CHECKNUMBER)
        $this.checkType = $payment.get_1([PaymentData]::CHECKTYPE)
        $this.driversLicense = $payment.get_1([PaymentData]::DRIVERSLICENSE)
        $this.magneticInkCheckReader = $payment.get_1([PaymentData]::MAGNETICINKCHECKREADER)
        return $this
    }
    [object] jinit_Payment_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_Payment()
        $this.name = $request.getParameter_1([PaymentData]::NAME)
        $this.type = $request.getParameter_1([PaymentData]::TYPE)
        $this.expiration = $request.getParameter_1([PaymentData]::EXPIRATION)
        $this.number = $request.getParameter_1([PaymentData]::NUMBER)
        $this.tenderType = $request.getParameter_1([PaymentData]::TENDERTYPE)
        $this.transactionType = $request.getParameter_1([PaymentData]::TRANSACTIONTYPE)
        $this.aba = $request.getParameter_1([PaymentData]::ABA)
        $this.account = $request.getParameter_1([PaymentData]::ACCOUNT)
        $this.accountType = $request.getParameter_1([PaymentData]::ACCOUNTTYPE)
        $this.authorizationCode = $request.getParameter_1([PaymentData]::AUTHORIZATIONCODE)
        $this.checkNumber = $request.getParameter_1([PaymentData]::CHECKNUMBER)
        $this.checkType = $request.getParameter_1([PaymentData]::CHECKTYPE)
        $this.driversLicense = $request.getParameter_1([PaymentData]::DRIVERSLICENSE)
        $this.magneticInkCheckReader = $request.getParameter_1([PaymentData]::MAGNETICINKCHECKREADER)
        return $this
    }
    [object] jinit_Payment_0() {
        $this.jinit_JObject_0()
        $this.initFields_Payment()
        return $this
    }
    [object] isValid_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $aFalse = $false
        if ((([JR]::isNull($this.name)) -or ($this.name.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) {
            return $aFalse
        }
        if ((([JR]::isNull($this.type)) -or ($this.type.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) {
            return $aFalse
        }
        if ((([JR]::isNull($this.expiration)) -or ($this.expiration.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) {
            return $aFalse
        }
        if ((([JR]::isNull($this.number)) -or ($this.number.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) {
            return $aFalse
        }
        if (($this.number.length_0() -gt [CreditCardType]::MAXLEN)) {
            return $aFalse
        }
        return $true
        return $null
    }
    [void] setTenderType_1($value) {
        $this.tenderType = $value
    }
    [void] setTransactionType_1($value) {
        $this.transactionType = $value
    }
    [void] setAuthorizationCode_1($value) {
        $this.authorizationCode = $value
    }
    [void] setCheckType_1($value) {
        $this.checkType = $value
    }
    [void] setCheckNumber_1($value) {
        $this.checkNumber = $value
    }
    [void] setDriversLicense_1($value) {
        $this.driversLicense = $value
    }
    [void] setMagneticInkCheckReader_1($value) {
        $this.magneticInkCheckReader = $value
    }
    [void] setAba_1($value) {
        $this.aba = $value
    }
    [void] setAccountType_1($value) {
        $this.accountType = $value
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setType_1($value) {
        $this.type = $value
    }
    [void] setExpiration_1($value) {
        $this.expiration = $value
    }
    [void] setNumber_1($value) {
        $this.number = $value
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] getExpiration_0() {
        return $this.expiration
        return $null
    }
    [object] getEncryption_0() {
        return $this.encryption
        return $null
    }
    [object] getNumber_0() {
        return $this.number
        return $null
    }
    [object] getTenderType_0() {
        return $this.tenderType
        return $null
    }
    [object] getTransactionType_0() {
        return $this.transactionType
        return $null
    }
    [object] getAba_0() {
        return $this.aba
        return $null
    }
    [object] getAccount_0() {
        return $this.account
        return $null
    }
    [object] getAccountType_0() {
        return $this.accountType
        return $null
    }
    [object] getAuthorizationCode_0() {
        return $this.authorizationCode
        return $null
    }
    [object] getCheckNumber_0() {
        return $this.checkNumber
        return $null
    }
    [object] getCheckType_0() {
        return $this.checkType
        return $null
    }
    [object] getDriversLicense_0() {
        return $this.driversLicense
        return $null
    }
    [object] getMagneticInkCheckReader_0() {
        return $this.magneticInkCheckReader
        return $null
    }
    [object] getLastFour_0() {
        if ((($this.number.length_0() -gt [PaymentData]::MIN) -and ($this.number.length_0() -le [PaymentData]::MAX))) {
            return $this.number.substring_1([JR]::i32($this.number.length_0() - 4))
        } else {
            return 'Invalid #'
        }
        return $null
    }
    [object] isDefault_0() {
        return $this.isDefault
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([PaymentData]::NAME, $this.name)
        $hashMap.put_2([PaymentData]::TYPE, $this.type)
        $hashMap.put_2([PaymentData]::EXPIRATION, $this.expiration)
        $hashMap.put_2([PaymentData]::NUMBER, $this.getLastFour_0())
        $hashMap.put_2([PaymentData]::TENDERTYPE, $this.tenderType)
        $hashMap.put_2([PaymentData]::TRANSACTIONTYPE, $this.transactionType)
        $hashMap.put_2([PaymentData]::ABA, $this.aba)
        $hashMap.put_2([PaymentData]::ACCOUNT, $this.account)
        $hashMap.put_2([PaymentData]::ACCOUNTTYPE, $this.accountType)
        $hashMap.put_2([PaymentData]::AUTHORIZATIONCODE, $this.authorizationCode)
        $hashMap.put_2([PaymentData]::CHECKNUMBER, $this.checkNumber)
        $hashMap.put_2([PaymentData]::DRIVERSLICENSE, $this.driversLicense)
        $hashMap.put_2([PaymentData]::MAGNETICINKCHECKREADER, $this.magneticInkCheckReader)
        if ($this.isDefault) {
            $hashMap.put_2([EntryData]::getInstance_0().DEFAULT, [EntryData]::getInstance_0().DEFAULT)
        } else {
            $hashMap.put_2([EntryData]::getInstance_0().DEFAULT, [StringUtil]::getInstance_0().EMPTY_STRING)
        }
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [PaymentData]::PAYMENT, $hashMap)
        return $node
        return $null
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] validationInfo_0() {
        return $null
        return $null
    }
}


