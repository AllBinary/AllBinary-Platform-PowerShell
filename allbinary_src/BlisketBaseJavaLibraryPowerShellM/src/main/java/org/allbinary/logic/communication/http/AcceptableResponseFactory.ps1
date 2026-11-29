# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

class AcceptableResponseFactory : JObject {
    [object] $HTML = $null
    [object] $WML = $null
    [object] $VXML = $null
    static [object] $instance = $null

    static AcceptableResponseFactory() {
        [AcceptableResponseFactory]::instance = [AcceptableResponseFactory]::new().jinit_AcceptableResponseFactory_0()
    }

    [void] initFields_AcceptableResponseFactory() {
        $this.HTML = [AcceptableResponse]::new().jinit_AcceptableResponse_3('text/html', 'html', 0)
        $this.WML = [AcceptableResponse]::new().jinit_AcceptableResponse_3('text/wml', 'wml', 1)
        $this.VXML = [AcceptableResponse]::new().jinit_AcceptableResponse_3('text/vxml', 'vxml', 2)
    }

    [object] jinit_AcceptableResponseFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AcceptableResponseFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AcceptableResponseFactory]::instance
        return $null
    }
}


