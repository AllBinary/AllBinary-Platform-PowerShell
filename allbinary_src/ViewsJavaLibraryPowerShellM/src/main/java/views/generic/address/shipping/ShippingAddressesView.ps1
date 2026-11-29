# Generated Code Do Not Modify
# package views.generic.address.shipping

class ShippingAddressesView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null
    [object] $streetAddressList = $null

    [void] initFields_ShippingAddressesView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingAddressesView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_ShippingAddressesView()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $this.request = $httpTransformInfoInterface.getPageContext_0().getRequest_0()
        return $this
    }
    [object] getRequest_0() {
        return $this.request
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $billingAddressesNode = $document.createElement_1([ShippingAddressData]::MULTIPLE)
            $size = $this.streetAddressList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $streetAddress = $this.streetAddressList.get_1($index)
                $billingAddressesNode.appendChild_1($streetAddress.toXmlNode_1($document))
            }
            $billingAddressesNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [StreetAddressData]::NUMBEROFADDRESSES, $this.streetAddressList.size_0().toString_0()))
            return $billingAddressesNode
        } catch {
            $jcaughtN71250 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71250, [Exception])) {
                $e = $jcaughtN71250
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71250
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
            $jcaughtN71959 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71959, [Exception])) {
                $e = $jcaughtN71959
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71959
            }
        }
        return $null
    }
}


