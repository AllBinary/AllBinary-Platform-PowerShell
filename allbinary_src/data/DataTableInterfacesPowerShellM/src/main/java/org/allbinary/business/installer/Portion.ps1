# Generated Code Do Not Modify
# package org.allbinary.business.installer

class Portion : JObject {
    [object] $current = $null
    [object] $total = $null

    [void] initFields_Portion() {
    }
    [object] jinit_Portion_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_Portion()
        $this.current = $hashMap.get_1('current')
        $this.total = $hashMap.get_1('total')
        return $this
    }
    [object] getCurrent_0() {
        return $this.current
        return $null
    }
    [object] getTotal_0() {
        return $this.total
        return $null
    }
}


