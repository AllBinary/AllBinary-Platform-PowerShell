# Generated Code Do Not Modify
# package bundle.input.automation

class ServiceReferenceMap : JObject {
    static [string] $jinterfaces = ' Map '
    [object] $serviceReference = $null

    [void] initFields_ServiceReferenceMap() {
    }
    [object] jinit_ServiceReferenceMap_1($serviceReference_l) {
        $this.jinit_JObject_0()
        $this.initFields_ServiceReferenceMap()
        $this.serviceReference = $serviceReference_l
        return $this
    }
    [object] size_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] isEmpty_0() {
        return $false
        return $null
    }
    [object] containsKey_1($key) {
        return $false
        return $null
    }
    [object] containsValue_1($value) {
        return $false
        return $null
    }
    [object] get_1($key) {
        return $this.serviceReference.getProperty_1($key)
        return $null
    }
    [object] put_2($key, $value) {
        return $null
        return $null
    }
    [object] remove_1($key) {
        return $null
        return $null
    }
    [void] putAll_1($m) {
    }
    [void] clear_0() {
    }
    [object] keySet_0() {
        $keyStringArray = $this.serviceReference.getPropertyKeys_0()
        return $null
        return $null
    }
    [object] values_0() {
        return $null
        return $null
    }
    [object] entrySet_0() {
        return $null
        return $null
    }
    static [object] toString_1($map) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        return $stringBuffer.toString_0()
        return $null
    }
}


