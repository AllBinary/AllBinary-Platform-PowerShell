# Generated Code Do Not Modify
# package views.generic.address.billing

class BillingAddressView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $request = $null
    [object] $streetAddress = $null

    [void] initFields_BillingAddressView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BillingAddressView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_BillingAddressView()
        $this.request = $this.getPageContext_0().getRequest_0()
        return $this
    }
    [object] getRequest_0() {
        return $this.request
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $formNode = $document.createElement_1([StreetAddressData]::FORM)
            $formNode.appendChild_1($this.streetAddress.toXmlNode_1($document))
            return $formNode
        } catch {
            $jcaughtN70647 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70647, [Exception])) {
                $e = $jcaughtN70647
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70647
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
        $this.addDomNodeInterface_1([StatesView]::new().jinit_StatesView_0())
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71111 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71111, [Exception])) {
                $e = $jcaughtN71111
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71111
            }
        }
        return $null
    }
}


