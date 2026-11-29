# Generated Code Do Not Modify
# package views.generic.basket

class BasketView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null

    [void] initFields_BasketView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasketView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_BasketView()
        $this.request = $this.getPageContext_0().getRequest_0()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $inventoryEntity = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $basketInterface = $this.getWeblisketSession_0().getOrder_0().getBasket_0()
            $basketNode = $document.createElement_1([BasketData]::BASKET)
            $itemsAndNumberInBasket = $basketInterface.getItems_0()
            $numberOfResults = 1
            $items = $itemsAndNumberInBasket.keySet_0()
            $productArray = $items.toArray_0()
            $size = $productArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $product = [JString]::newString_1($productArray[$index])
                $itemInterface = $inventoryEntity.getItem_1($product)
                if ((-not [JR]::isNull($itemInterface))) {
                    $basicItemView = [BasicItemView]::new().jinit_BasicItemView_2($itemInterface, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
                    $node = $basicItemView.toXmlNode_1($document)
                    $numberInBasket = $basketInterface.getNumberOf_1($product).toString_0()
                    $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [BasketData]::ITEMTOTALINBASKET, $numberInBasket))
                    $itemPrice = $itemInterface.getPrice_0()
                    $itemTotal = [Money]::new().jinit_Money_1($itemPrice)
                    $itemTotal.multiply_1($basketInterface.getNumberOf_1($product).intValue_0())
                    $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [BasketData]::ITEMTOTAL, $itemTotal.toString_0()))
                    $basketNode.appendChild_1($node)
                } else {
                    $this.logUtil.putF_3(('Product Failed: ' + $product), $this, 'toXmlNode')
                }
                $numberOfResults++
            }
            $totalNumberNode = $document.createElement_1([SearchData]::TOTAL_NUMBER_ITEMS)
            $totalNumberTextNode = $document.createTextNode_1($basketInterface.getNumberOfItems_0().toString_0())
            $totalNumberNode.appendChild_1($totalNumberTextNode)
            $totalWeightNode = $document.createElement_1([BasketData]::TOTALWEIGHT)
            $totalWeightTextNode = $document.createTextNode_1($basketInterface.getTotalWeight_0().toString_0())
            $totalWeightNode.appendChild_1($totalWeightTextNode)
            $subTotalNode = $document.createElement_1([BasketData]::SUBTOTAL)
            $subTotalTextNode = $document.createTextNode_1($basketInterface.getSubTotal_0().toString_0())
            $subTotalNode.appendChild_1($subTotalTextNode)
            $basketNode.appendChild_1($totalNumberNode)
            $basketNode.appendChild_1($totalWeightNode)
            $basketNode.appendChild_1($subTotalNode)
            return $basketNode
        } catch {
            $jcaughtN74930 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74930, [Exception])) {
                $e = $jcaughtN74930
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74930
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
            $jcaughtN77023 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77023, [Exception])) {
                $e = $jcaughtN77023
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77023
            }
        }
        return $null
    }
}


