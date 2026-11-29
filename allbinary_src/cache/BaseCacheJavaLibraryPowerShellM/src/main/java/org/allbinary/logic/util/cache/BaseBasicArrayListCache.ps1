# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class BaseBasicArrayListCache : JObject {
    [object] $list = $null

    [void] initFields_BaseBasicArrayListCache() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_BaseBasicArrayListCache_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseBasicArrayListCache()
        return $this
    }
    [object] log_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('S: ')
        $stringBuffer.appendint_1($this.list.size_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


