# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class CacheType : JObject {
    [object] $vendor = $null
    [object] $type = $null

    [void] initFields_CacheType() {
    }
    [object] jinit_CacheType_2($vendor_l, $type_l) {
        $this.jinit_JObject_0()
        $this.initFields_CacheType()
        $this.vendor = $vendor_l
        $this.type = $type_l
        return $this
    }
    [object] getVendor_0() {
        return $this.vendor
        return $null
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('CacheType: Vendor: ')
        $stringBuffer.append_1($this.getVendor_0())
        $stringBuffer.append_1(' Type: ')
        $stringBuffer.append_1($this.getType_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


