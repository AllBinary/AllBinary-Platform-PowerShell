# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

class AcceptableResponseUtil : JObject {
    [object] $candidateVector = $null
    [object] $tagNameVector = $null
    static [object] $instance = $null

    static AcceptableResponseUtil() {
        [AcceptableResponseUtil]::instance = [AcceptableResponseUtil]::new().jinit_AcceptableResponseUtil_0()
        [TsUtil]::getInstance_0().hashCode_1([AcceptableResponseFactory]::getInstance_0().HTML)
    }

    [void] initFields_AcceptableResponseUtil() {
        $this.candidateVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.tagNameVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_AcceptableResponseUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AcceptableResponseUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AcceptableResponseUtil]::instance
        return $null
    }
    
    [object] get_1($index) {
        return $this.candidateVector.get_1($index)
        return $null
    }
    [object] getTagName_1($index) {
        return $this.tagNameVector.get_1($index)
        return $null
    }
    [object] size_0() {
        return $this.candidateVector.size_0()
        return $null
    }
}


