# Generated Code Do Not Modify
# package views.generic.basket.mini

class MiniBasketView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_MiniBasketView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MiniBasketView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_MiniBasketView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $basketInterface = $this.getWeblisketSession_0().getOrder_0().getBasket_0()
            $basketNode = $document.createElement_1([BasketData]::BASKET)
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
            $jcaughtN70601 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70601, [Exception])) {
                $e = $jcaughtN70601
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70601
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
            $jcaughtN71610 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71610, [Exception])) {
                $e = $jcaughtN71610
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71610
            }
        }
        return $null
    }
}


