# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class BasicViewData : JObject {
    [object] $GENERICDIR = $null
    [object] $USERDIR = $null
    [object] $ADDRESSDIR = $null
    [object] $BILLINGADDRESSDIR = $null
    [object] $SHIPPINGADDRESSDIR = $null
    [object] $COMMERCEDIR = $null
    [object] $INVENTORYDIR = $null
    [object] $BASKETDIR = $null
    [object] $ITEMDIR = $null
    [object] $MONEYDIR = $null
    [object] $SHIPPINGDIR = $null
    [object] $ORDERDIR = $null
    [object] $ORDEREMAILDIR = $null
    [object] $ORDERHISTORYDIR = $null
    [object] $ORDERREVIEWDIR = $null
    [object] $PAYMENTDIR = $null
    [object] $GENERATIONDIR = $null
    [object] $PRODUCTSDIR = $null
    [object] $IGNOREXMLXSL = $null
    [object] $REVIEWORDERVIEWXSL = $null
    [object] $ORDERVIEWXSL = $null
    [object] $INVENTORYXSL = $null
    [object] $BASKETXSL = $null
    [object] $CHECKOUTBASKETXSL = $null
    [object] $MINIBASKETXSL = $null
    [object] $BILLINGADDRESSCHANGEFORMXSL = $null
    [object] $BILLINGADDRESSINPUTFORMXSL = $null
    [object] $BILLINGADDRESSVIEWXSL = $null
    [object] $SHIPPINGADDRESSCHANGEFORMXSL = $null
    [object] $SHIPPINGADDRESSINPUTFORMXSL = $null
    [object] $SHIPPINGADDRESSVIEWXSL = $null
    [object] $NEWTAXADDRESSXSL = $null
    [object] $EDITTAXADDRESSXSL = $null
    [object] $SHIPPINGMETHODSXSL = $null
    [object] $ORDERCUSTOMEREMAILVIEWXSL = $null
    [object] $ORDERMANAGEREMAILVIEWXSL = $null
    [object] $EDITCUSTOMERXSL = $null
    [object] $ORDERHISTORYXSL = $null
    [object] $PAYMENTVIEWXSL = $null
    [object] $SUMMARYXSL = $null
    [object] $PAYMENTGATEWAYOPTIONSXSL = $null
    [object] $MAKEPAYMENTVIEWXSL = $null
    static [object] $instance = $null

    static BasicViewData() {
        [BasicViewData]::instance = [BasicViewData]::new().jinit_BasicViewData_0()
    }

    [void] initFields_BasicViewData() {
        $this.GENERICDIR = 'generic/'
        $this.USERDIR = ($this.GENERICDIR + 'user/')
        $this.ADDRESSDIR = ($this.USERDIR + 'address/')
        $this.BILLINGADDRESSDIR = ($this.ADDRESSDIR + 'billing/')
        $this.SHIPPINGADDRESSDIR = ($this.ADDRESSDIR + 'shipping/')
        $this.COMMERCEDIR = ($this.USERDIR + 'commerce/')
        $this.INVENTORYDIR = ($this.COMMERCEDIR + 'inventory/')
        $this.BASKETDIR = ($this.INVENTORYDIR + 'basket/')
        $this.ITEMDIR = ($this.INVENTORYDIR + 'item/')
        $this.MONEYDIR = ($this.COMMERCEDIR + 'money/')
        $this.SHIPPINGDIR = ($this.COMMERCEDIR + 'shipping/')
        $this.ORDERDIR = ($this.INVENTORYDIR + 'order/')
        $this.ORDEREMAILDIR = ($this.ORDERDIR + 'email/')
        $this.ORDERHISTORYDIR = ($this.ORDERDIR + 'history/')
        $this.ORDERREVIEWDIR = ($this.ORDERDIR + 'review/')
        $this.PAYMENTDIR = ($this.MONEYDIR + 'payment/')
        $this.GENERATIONDIR = ($this.GENERICDIR + 'generation/')
        $this.PRODUCTSDIR = ($this.GENERICDIR + 'products/')
        $this.IGNOREXMLXSL = ($this.GENERICDIR + 'ignoreXmlView.xsl')
        $this.REVIEWORDERVIEWXSL = ($this.ORDERREVIEWDIR + 'reviewOrderView.xsl')
        $this.ORDERVIEWXSL = $this.REVIEWORDERVIEWXSL
        $this.INVENTORYXSL = ($this.INVENTORYDIR + 'inventory.xsl')
        $this.BASKETXSL = ($this.BASKETDIR + 'basket.xsl')
        $this.CHECKOUTBASKETXSL = ($this.BASKETDIR + 'staticBasket.xsl')
        $this.MINIBASKETXSL = ($this.BASKETDIR + 'miniBasket.xsl')
        $this.BILLINGADDRESSCHANGEFORMXSL = ($this.BILLINGADDRESSDIR + 'billingAddressChangeForm.xsl')
        $this.BILLINGADDRESSINPUTFORMXSL = ($this.BILLINGADDRESSDIR + 'billingAddressInputForm.xsl')
        $this.BILLINGADDRESSVIEWXSL = ($this.BILLINGADDRESSDIR + 'billingAddressView.xsl')
        $this.SHIPPINGADDRESSCHANGEFORMXSL = ($this.SHIPPINGADDRESSDIR + 'shippingAddressChangeForm.xsl')
        $this.SHIPPINGADDRESSINPUTFORMXSL = ($this.SHIPPINGADDRESSDIR + 'shippingAddressInputForm.xsl')
        $this.SHIPPINGADDRESSVIEWXSL = ($this.SHIPPINGADDRESSDIR + 'shippingAddressView.xsl')
        $this.NEWTAXADDRESSXSL = ($this.SHIPPINGADDRESSDIR + 'newTaxAddressView.xsl')
        $this.EDITTAXADDRESSXSL = ($this.SHIPPINGADDRESSDIR + 'editTaxAddressView.xsl')
        $this.SHIPPINGMETHODSXSL = ($this.SHIPPINGDIR + 'shippingMethods.xsl')
        $this.ORDERCUSTOMEREMAILVIEWXSL = ($this.ORDEREMAILDIR + 'orderCustomerEmailView.xsl')
        $this.ORDERMANAGEREMAILVIEWXSL = ($this.ORDEREMAILDIR + 'orderManagerEmailView.xsl')
        $this.EDITCUSTOMERXSL = ($this.USERDIR + 'editCustomerInputForm.xsl')
        $this.ORDERHISTORYXSL = ($this.ORDERHISTORYDIR + 'orderHistory.xsl')
        $this.PAYMENTVIEWXSL = ($this.PAYMENTDIR + 'paymentView.xsl')
        $this.SUMMARYXSL = ($this.ITEMDIR + 'summary/summary.xsl')
        $this.PAYMENTGATEWAYOPTIONSXSL = ($this.PAYMENTDIR + 'paymentGatewayOptions.xsl')
        $this.MAKEPAYMENTVIEWXSL = (($this.PAYMENTDIR + 'invoice/') + 'makePayment.xsl')
    }
    static [object] getInstance_0() {
        return [BasicViewData]::instance
        return $null
    }
    [object] jinit_BasicViewData_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicViewData()
        return $this
    }
}


