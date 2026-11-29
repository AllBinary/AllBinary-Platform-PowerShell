# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class PaymentTypeUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $PAYMENTGATEWAYFILEPATHSTRING = $null
    [object] $SHIPPINGMETHODSFILENAME = $null
    [object] $defaultName = $null
    [object] $paymentTypeVector = $null
    static [object] $instance = $null

    static PaymentTypeUtil() {
        [PaymentTypeUtil]::instance = [PaymentTypeUtil]::new().jinit_PaymentTypeUtil_0()
    }

    [void] initFields_PaymentTypeUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.SHIPPINGMETHODSFILENAME = 'paymentGatewayTypes.xml'
        $this.defaultName = $null
        $this.paymentTypeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    
    static [object] getInstance_0() {
        return [PaymentTypeUtil]::instance
        return $null
    }
    [object] jinit_PaymentTypeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentTypeUtil()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $sep = [AbPathData]::getInstance_0().SEPARATOR
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('generic')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('user')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('commerce')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('money')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('payment')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('gateway')
        $stringBuffer.append_1($sep)
        $this.PAYMENTGATEWAYFILEPATHSTRING = $stringBuffer.toString_0()
        return $this
    }
    [void] add_1($paymentType) {
        $this.paymentTypeVector.add_1($paymentType)
    }
    [object] get_1($paymentTypeString) {
        $size = $this.paymentTypeVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $paymentType = $this.paymentTypeVector.get_1($i)
            if (($paymentType.getBasicPaymentType_0().getName_0().compareTo_1($paymentTypeString) -eq 0)) {
                return $paymentType
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unknown PaymentType: ' + $paymentTypeString)))
        return $null
    }
    [void] initDefault_1($storeName) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
            $this.logUtil.putF_3(('initDefault Payment: ' + $this.defaultName), $this, 'initDefault')
        }
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.defaultName)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
            $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
            $stringBuffer.append_1($storeName)
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $stringBuffer.append_1($this.PAYMENTGATEWAYFILEPATHSTRING)
            $abPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), $this.SHIPPINGMETHODSFILENAME)
            $data = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectConfigData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectConfigData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($abPath)
            $document = [DomDocumentHelper]::create_1($data)
            $nodeList = $document.getElementsByTagName_1([PaymentGatewaysData]::NAME)
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $node = $nodeList.item_1($index)
                $defaultPaymentGatewayNode = [DomSearchHelper]::getNode_2([EntryData]::getInstance_0().DEFAULT, $node.getChildNodes_0())
                $defaultPaymentGatewayNodeValue = [DomNodeHelper]::getTextNodeValue_1($defaultPaymentGatewayNode)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                    $this.logUtil.putF_3(('DefaultPaymentGatewayNodeValue: ' + $defaultPaymentGatewayNodeValue), $this, 'initDefault')
                }
                if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($defaultPaymentGatewayNodeValue))) {
                    $this.defaultName = $defaultPaymentGatewayNodeValue
                }
            }
        }
    }
    [object] getDefault_1($storeName) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'getDefault')
        }
        $this.initDefault_1($storeName)
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($this.defaultName))) {
            return $this.get_1($this.defaultName)
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Default: ' + $this.defaultName)))
        return $null
    }
    [object] isContain_1($paymentType) {
        return $this.paymentTypeVector.contains_1($paymentType)
        return $null
    }
    [object] difference_1($a_PaymentTypeVector) {
        $diff = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $this.paymentTypeVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $paymentType = $this.paymentTypeVector.get_1($i)
            if ((-not $a_PaymentTypeVector.contains_1($paymentType))) {
                $diff.add_1($paymentType)
            }
        }
        return $diff
        return $null
    }
}


