# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class PaymentTransactionInterfaceRequestFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static PaymentTransactionInterfaceRequestFactory() {
        [PaymentTransactionInterfaceRequestFactory]::instance = [PaymentTransactionInterfaceRequestFactory]::new().jinit_PaymentTransactionInterfaceRequestFactory_0()
    }

    [void] initFields_PaymentTransactionInterfaceRequestFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PaymentTransactionInterfaceRequestFactory]::instance
        return $null
    }
    [object] jinit_PaymentTransactionInterfaceRequestFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentTransactionInterfaceRequestFactory()
        return $this
    }
    [object] getInstance_1($transformInfoInterface) {
        try {
            $httpTransformInfoInterface = $transformInfoInterface
            $pageContext = $httpTransformInfoInterface.getPageContext_0()
            $httpServletRequest = $pageContext.getRequest_0()
            $command = $httpServletRequest.getParameter_1([GLOBALS2]::ADMINCOMMAND)
            if (((-not [JR]::isNull($command)) -and ($command.compareTo_1([GLOBALS2]::AUTHORIZEFORMEVALBODYONERROR) -eq 0))) {
                return $this.generateFromTestData_1($transformInfoInterface)
            } else {
                $propertiesHashMap = $httpTransformInfoInterface.getPropertiesHashMap_0()
                $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($propertiesHashMap, $pageContext)
                $storeFrontInterface = [StoreFrontFactory]::getInstance_1($weblisketSession.getStoreName_0())
                $order = $weblisketSession.getOrder_0()
                $orderId = $order.getId_0()
                $orderHistoryEntityInterface = [OrderHistoryEntityFactory]::getInstance_0()
                $orderReview = $orderHistoryEntityInterface.getOrder_1($orderId)
                $orderPaymentInfo = $orderReview.getPaymentInfo_0()
                $orderPaymentInfo.setTransactionType_1([TransactionTypeFactory]::getInstance_0().SALE.toString_0())
                $orderPaymentInfo.setTenderType_1([TenderTypeFactory]::getInstance_0().CREDITCARD.toString_0())
                $orderReview.setPaymentInfo_1($orderPaymentInfo)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                    $this.logUtil.putF_3($orderReview.getId_0(), $this, 'getPaymentTransactionInterface()')
                }
                $paymentTransactionInterface = [PaymentTransactionInterfaceFactory]::getInstance_0().getInstance_1($orderReview)
                return $paymentTransactionInterface
            }
        } catch {
            $jcaughtN75989 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75989, [Exception])) {
                $e = $jcaughtN75989
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getPaymentTransactionInterface()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75989
            }
        }
        return $null
    }
    [object] generateFromTestData_1($transformInfoInterface) {
        try {
            $httpTransformInfoInterface = $transformInfoInterface
            $propertiesHashMap = $httpTransformInfoInterface.getPropertiesHashMap_0()
            $pageContext = $httpTransformInfoInterface.getPageContext_0()
            $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($propertiesHashMap, $pageContext)
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($weblisketSession.getStoreName_0())
            $httpServletRequest = $pageContext.getRequest_0()
            $gatewayName = $weblisketSession.getPaymentMethod_0()
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($gatewayName)) {
                $gatewayName = $httpServletRequest.getParameter_1([PaymentGatewayData]::NAME.toString_0())
            }
            $transactionType = $httpServletRequest.getParameter_1([PaymentData]::TRANSACTIONTYPE)
            $tenderType = $httpServletRequest.getParameter_1([PaymentData]::TENDERTYPE)
            $payment = [Payment]::new().jinit_Payment_0()
            $payment.setTransactionType_1($transactionType)
            $payment.setTenderType_1($tenderType)
            $orderReview = [OrderHistory]::new().jinit_OrderHistory_1([Basket]::new().jinit_Basket_0())
            $orderReview.setStoreName_1($storeFrontInterface.getName_0())
            $orderReview.setPaymentMethod_1($gatewayName)
            $orderReview.setUserName_1('testing')
            $orderId = $httpServletRequest.getParameter_1('orderNumber')
            if ((([JR]::isNull($orderId)) -or ($orderId.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -eq 0))) {
                $orderId = [OrderIdGenerator]::new().jinit_OrderIdGenerator_0().getNext_0()
                $orderReview.setId_1($orderId)
                $account = $httpServletRequest.getParameter_1('account')
                $expirationDate = $httpServletRequest.getParameter_1('expirationDate')
                $checkNumber = $httpServletRequest.getParameter_1('checkNumber')
                $driversLicense = $httpServletRequest.getParameter_1('driversLicense')
                $magneticInkCheckReader = $httpServletRequest.getParameter_1('magneticInkCheckReader')
                $aba = $httpServletRequest.getParameter_1('aba')
                $accountType = $httpServletRequest.getParameter_1('accountType')
                $name = $httpServletRequest.getParameter_1('name')
                $payment.setName_1($name)
                $payment.setNumber_1($account)
                $payment.setExpiration_1($expirationDate)
                $payment.setCheckNumber_1($checkNumber)
                $payment.setDriversLicense_1($driversLicense)
                $payment.setMagneticInkCheckReader_1($magneticInkCheckReader)
                $payment.setAba_1($aba)
                $payment.setAccountType_1($accountType)
                $street = $httpServletRequest.getParameter_1('street')
                $city = $httpServletRequest.getParameter_1('city')
                $state = $httpServletRequest.getParameter_1('state')
                $zip = $httpServletRequest.getParameter_1('zip')
                $streetAddress = [StreetAddress]::new().jinit_StreetAddress_0()
                $streetAddress.setName_1($name)
                $streetAddress.setStreet_1($street)
                $streetAddress.setCity_1($city)
                $streetAddress.setState_1($state)
                $streetAddress.setCode_1($zip)
                $email = $httpServletRequest.getParameter_1('email')
                $amount = $httpServletRequest.getParameter_1('amount')
                $orderReview.setTotal_1([Money]::new().jinit_Money_1($amount))
                $orderReview.setBillingAddress_1($streetAddress)
            } else {
                $orderReview.setId_1($orderId)
            }
            $orderReview.setPaymentInfo_1($payment)
            $paymentTransactionInterface = [PaymentTransactionInterfaceFactory]::getInstance_0().getInstance_1($orderReview)
            return $paymentTransactionInterface
        } catch {
            $jcaughtN77265 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77265, [Exception])) {
                $e = $jcaughtN77265
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generatePaymentTransactionInterfaceFromTestData()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77265
            }
        }
        return $null
    }
}


