# Generated Code Do Not Modify
# package org.allbinary.business.quoterequest

class QuoteRequestData : JObject {
    [object] $ID = $null
    [object] $PROJECT_INFO = $null
    [object] $CUSTOMER_COMMENTS = $null
    [object] $BUDGET = $null
    [object] $TIMEFRAME = $null
    [object] $COMMENTS = $null
    static [object] $instance = $null

    static QuoteRequestData() {
        [QuoteRequestData]::instance = [QuoteRequestData]::new().jinit_QuoteRequestData_0()
    }

    [void] initFields_QuoteRequestData() {
        $this.ID = 'QUOTEREQUEST_ID'
        $this.PROJECT_INFO = 'QUOTEREQUEST_PROJECT_INFO'
        $this.CUSTOMER_COMMENTS = 'QUOTEREQUEST_CUSTOMER_COMMENTS'
        $this.BUDGET = 'QUOTEREQUEST_BUDGET'
        $this.TIMEFRAME = 'QUOTEREQUEST_TIMEFRAME'
        $this.COMMENTS = 'QUOTEREQUEST_COMMENTS'
    }
    static [object] getInstance_0() {
        return [QuoteRequestData]::instance
        return $null
    }
    [object] jinit_QuoteRequestData_0() {
        $this.jinit_JObject_0()
        $this.initFields_QuoteRequestData()
        return $this
    }
}


