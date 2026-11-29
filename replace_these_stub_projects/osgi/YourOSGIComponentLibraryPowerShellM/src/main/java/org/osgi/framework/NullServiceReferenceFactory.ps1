# Generated Code Do Not Modify
# package org.osgi.framework

class NullServiceReferenceFactory : JObject {
    [object] $NULL_SERVICE_REFERENCE = $null
    static [object] $instance = $null

    static NullServiceReferenceFactory() {
        [NullServiceReferenceFactory]::instance = [NullServiceReferenceFactory]::new().jinit_NullServiceReferenceFactory_0()
    }

    [void] initFields_NullServiceReferenceFactory() {
        $this.NULL_SERVICE_REFERENCE = [NullServiceReference]::new().jinit_NullServiceReference_0()
    }

    [object] jinit_NullServiceReferenceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullServiceReferenceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NullServiceReferenceFactory]::instance
        return $null
    }
}


