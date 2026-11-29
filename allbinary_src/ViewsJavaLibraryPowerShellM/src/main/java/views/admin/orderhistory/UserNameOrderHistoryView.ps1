# Generated Code Do Not Modify
# package views.admin.orderhistory

class UserNameOrderHistoryView : HttpStoreComponentView {
    static [string] $jinterfaces = ' ValidationComponentInterface DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null
    [object] $userName = $null
    [object] $shipped = $null
    [object] $partiallyShipped = $null
    [object] $processing = $null
    [object] $preprocessing = $null
    [object] $cancelled = $null
    [object] $ON = $null

    [void] initFields_UserNameOrderHistoryView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.ON = 'on'
    }
    [object] jinit_UserNameOrderHistoryView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_UserNameOrderHistoryView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.userName = $this.request.getParameter_1([UserData]::USERNAME)
        $this.preprocessing = $this.request.getParameter_1([OrderHistoryData]::PREPROCESSINGNAME)
        $this.shipped = $this.request.getParameter_1([OrderHistoryData]::SHIPPEDNAME)
        $this.partiallyShipped = $this.request.getParameter_1([OrderHistoryData]::PARTIALLYSHIPPEDNAME)
        $this.processing = $this.request.getParameter_1([OrderHistoryData]::PROCESSINGNAME)
        $this.cancelled = $this.request.getParameter_1([OrderHistoryData]::CANCELLEDNAME)
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN76724 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76724, [Exception])) {
                $e = $jcaughtN76724
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76724
            }
        }
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([OrderData]::ORDERS)
            $orderHistoryEntity = [OrderHistoryEntity]::new().jinit_OrderHistoryEntity_0()
            $orderReviewVector = $orderHistoryEntity.getOrders_1($this.userName)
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
            $jcaughtN76971 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76971, [Exception])) {
                $e = $jcaughtN76971
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN76971
            }
        }
        return $null
    }
    [object] isValid_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3('Started', $this, $this.commonStrings.IS_VALID)
        }
        if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.userName), $true))) {
            return $true
        }
        return $false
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
        if (([JR]::isNull($this.userName))) {
            return 'No User Name Specified<br />'
        }
        if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.userName), $false))) {
            return 'Invalid User Name<br />'
        }
        return 'Unknown Error<br />'
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpStoreComponentView]$this).getTransformInfoInterface_0()
        return $null
    }
}


