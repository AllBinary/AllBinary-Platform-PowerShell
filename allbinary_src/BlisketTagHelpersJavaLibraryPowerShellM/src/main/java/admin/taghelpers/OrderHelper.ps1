# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHelper : TagHelper {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null
    [object] $request = $null

    [void] initFields_OrderHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHelper_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_OrderHelper()
        $this.propertiesHashMap = $propertiesHashMap_l
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $storeName = $propertiesHashMap_l.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        }
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($this.propertiesHashMap, $this.pageContext)
        return $this
    }
    [object] setPaymentGateway_0() {
        try {
            $paymentGatewayBoolean = $false
            $orderInterface = $this.weblisketSession.getOrder_0()
            $requestPaymentGateway = $this.request.getParameter_1([PaymentGatewayData]::NAME.toString_0())
            if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($requestPaymentGateway))) {
                $this.weblisketSession.setPaymentMethod_1($requestPaymentGateway)
                $orderInterface.setPaymentMethod_1($requestPaymentGateway)
                $paymentGatewayBoolean = $true
            }
            $paymentGatewayEntityInterface = [PaymentGatewayEntityFactory]::getInstance_0()
            $paymentTypeVector = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1($this.weblisketSession.getStoreName_0())
            if (($paymentTypeVector.size_0() -eq 1)) {
                $paymentType = $paymentTypeVector.get_1(0)
                $paymentGatewayInterface = $paymentGatewayEntityInterface.getPaymentGatewayInterface_2($this.weblisketSession.getStoreName_0(), $paymentType)
                $paymentGateway = $paymentGatewayInterface.getName_0()
                $this.weblisketSession.setPaymentMethod_1($paymentGateway)
                $orderInterface.setPaymentMethod_1($paymentGateway)
                $paymentGatewayBoolean = $true
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Successfully set PaymentGateway Order: ')
                $stringBuffer.append_1($orderInterface.getId_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($orderInterface.getPaymentMethod_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'setPaymentGateway()')
            }
            return $paymentGatewayBoolean
        } catch {
            $jcaughtN75909 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75909, [Exception])) {
                $e = $jcaughtN75909
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Failed to set PaymentGateway for Order: ')
                try {
                    $orderInterface = $this.weblisketSession.getOrder_0()
                    if ((-not [JR]::isNull($orderInterface))) {
                        $stringBuffer.append_1($orderInterface.getId_0())
                        $stringBuffer.append_1(' to: ')
                        $stringBuffer.append_1($orderInterface.getPaymentMethod_0())
                    }
                } catch {
                    $jcaughtN77123 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN77123, [Exception])) {
                        $ex = $jcaughtN77123
                    $stringBuffer.append_1(' Exception Getting')
                    } else {
                        throw $jcaughtN77123
                    }
                }
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'setPaymentGateway()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75909
            }
        }
        return $null
    }
    [object] process_0() {
        try {
            $order = $this.weblisketSession.getOrder_0()
            $order.setStoreName_1($this.storeFrontInterface.getName_0())
            $result = [OrderProcessorUtil]::getInstance_0().process_2($this.weblisketSession.getUserName_0(), $order)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3(('Successfully Processed Order: ' + $result), $this, 'processOrder()')
            }
            return $result
        } catch {
            $jcaughtN77502 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77502, [Exception])) {
                $e = $jcaughtN77502
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Failed to Process Order: ')
            try {
                $stringBuffer.append_1($this.weblisketSession.getOrder_0().getId_0())
            } catch {
                $jcaughtN77904 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN77904, [Exception])) {
                    $ex = $jcaughtN77904
                $stringBuffer.append_1(' Exception Getting Id')
                } else {
                    throw $jcaughtN77904
                }
            }
            $error_ = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            return $error_
            } else {
                throw $jcaughtN77502
            }
        }
        return $null
    }
}


