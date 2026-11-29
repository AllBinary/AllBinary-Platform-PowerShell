# Generated Code Do Not Modify
# package views.generic.shipping

class ShippingMethodsView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $shippingMethods = $null
    [object] $storeFrontInterface = $null

    [void] initFields_ShippingMethodsView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingMethodsView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_ShippingMethodsView()
        $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getTransformInfoInterface_0().getStoreName_0())
        $this.shippingMethods = [ShippingMethods]::new().jinit_ShippingMethods_2($this.abeClientInformation, $this.storeFrontInterface)
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $shippingMethodsNode = $document.createElement_1([ShippingMethodsData]::SHIPPINGMETHODSORDERSUMMARIES)
            $order = $this.getWeblisketSession_0().getOrder_0()
            $basket = $this.getWeblisketSession_0().getOrder_0().getBasket_0()
            $shippingAddressesEntityInterface = [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.getWeblisketSession_0().getUserName_0())
            $streetAddress = $shippingAddressesEntityInterface.getDefault_0()
            $shippingVector = $this.shippingMethods.get_0()
            $size = $shippingVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $shippingMethodNode = $document.createElement_1([ShippingMethodsData]::SHIPPINGMETHODORDERSUMMARY)
                $shipping = $shippingVector.get_1($index)
                $shippingView = $shipping
                $shippingMethodNode.appendChild_1($shippingView.toXmlNode_1($document))
                $shippingCost = $shipping.getCost_1($order)
                $subTotal = $basket.getSubTotal_0()
                $taxRate = [TaxFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $this.storeFrontInterface).getTaxRate_2($streetAddress, $this.storeFrontInterface)
                $tax = [Money]::new().jinit_Money_0()
                $total = [Money]::new().jinit_Money_0()
                $total.add_1($shippingCost.toString_0())
                $total.add_1($subTotal.toString_0())
                $tax.add_1($total.toString_0())
                $tax.multiply_1($taxRate)
                $total.add_1($tax.toString_0())
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodsData]::SHIPPINGCOST, $shippingCost.toString_0()))
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodsData]::TAXRATE, $taxRate.toString_0()))
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodsData]::SUBTOTAL, $subTotal.toString_0()))
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodsData]::TAX, $tax.toString_0()))
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodsData]::TOTAL, $total.toString_0()))
                $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [EntryData]::getInstance_0().DEFAULT, $this.shippingMethods.getDefault_0().getName_0()))
                $shippingMethodsNode.appendChild_1($shippingMethodNode)
            }
            return $shippingMethodsNode
        } catch {
            $jcaughtN73372 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73372, [Exception])) {
                $e = $jcaughtN73372
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73372
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN75352 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75352, [Exception])) {
                $e = $jcaughtN75352
            $error_ = 'Failed to view ShippingMethods'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75352
            }
        }
        return $null
    }
}


