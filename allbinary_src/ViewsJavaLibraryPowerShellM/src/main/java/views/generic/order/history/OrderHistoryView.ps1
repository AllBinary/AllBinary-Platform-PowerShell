# Generated Code Do Not Modify
# package views.generic.order.history

class OrderHistoryView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null
    [object] $shipped = $null
    [object] $partiallyShipped = $null
    [object] $processing = $null
    [object] $preprocessing = $null
    [object] $cancelled = $null

    [void] initFields_OrderHistoryView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_OrderHistoryView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.preprocessing = $this.request.getParameter_1([OrderHistoryData]::PREPROCESSINGNAME)
        $this.shipped = $this.request.getParameter_1([OrderHistoryData]::SHIPPEDNAME)
        $this.partiallyShipped = $this.request.getParameter_1([OrderHistoryData]::PARTIALLYSHIPPEDNAME)
        $this.processing = $this.request.getParameter_1([OrderHistoryData]::PROCESSINGNAME)
        $this.cancelled = $this.request.getParameter_1([OrderHistoryData]::CANCELLEDNAME)
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([OrderData]::ORDERS)
            $orderHistoryEntity = [OrderHistoryEntity]::new().jinit_OrderHistoryEntity_0()
            $orderReviewVector = $orderHistoryEntity.getOrders_1($this.getWeblisketSession_0().getUserName_0())
            $size = $orderReviewVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $orderHistory = $orderReviewVector.get_1($index)
                $orderHistoryNode = $orderHistory.toXmlNode_1($document)
                $orderNode = $document.createElement_1($orderHistory.getPaymentMethod_0())
                $node.appendChild_1($orderHistory.toXmlNode_1($document))
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Attempt to View a users order history', $this, 'view')
            }
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PREPROCESSINGNAME, [OrderHistoryData]::PREPROCESSING))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PROCESSINGNAME, [OrderHistoryData]::PROCESSING))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::CANCELLEDNAME, [OrderHistoryData]::CANCELLED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PARTIALLYSHIPPEDNAME, [OrderHistoryData]::PARTIALLYSHIPPED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::SHIPPEDNAME, [OrderHistoryData]::SHIPPED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [GLOBALS2]::VIEWNAME, [GLOBALS2]::VIEW))
            return $node
        } catch {
            $jcaughtN76177 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76177, [Exception])) {
                $e = $jcaughtN76177
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76177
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
            $jcaughtN77625 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77625, [Exception])) {
                $e = $jcaughtN77625
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77625
            }
        }
        return $null
    }
}


