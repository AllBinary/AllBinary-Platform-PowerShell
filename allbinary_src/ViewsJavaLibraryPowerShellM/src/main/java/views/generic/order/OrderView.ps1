# Generated Code Do Not Modify
# package views.generic.order

class OrderView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null
    [object] $order = $null
    [object] $orderHistory = $null
    [object] $basketReview = $null

    [void] initFields_OrderView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_OrderView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $id = $this.request.getParameter_1([OrderData]::ID)
        if (([JR]::isNull($id))) {
            $id = $this.getWeblisketSession_0().getOrder_0().getId_0()
        }
        $this.order = [Order]::new().jinit_Order_1([Basket]::new().jinit_Basket_0())
        $this.order.setId_1($id)
    }
    [object] toXmlNode_1($document) {
        try {
            $orderHistoryNode = $this.orderHistory.toXmlNode_1($document)
            $node = $document.createElement_1($this.orderHistory.getPaymentMethod_0())
            $orderHistoryNode.appendChild_1($this.basketReview.toXmlNode_1($document))
            $node.appendChild_1($orderHistoryNode)
            return $node
        } catch {
            $jcaughtN72668 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72668, [Exception])) {
                $e = $jcaughtN72668
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN72668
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
            $jcaughtN73165 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73165, [Exception])) {
                $e = $jcaughtN73165
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73165
            }
        }
        return $null
    }
}


