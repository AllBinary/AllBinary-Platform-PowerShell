# Generated Code Do Not Modify
# package org.allbinary.input.media.image

class InputImageType : JObject {
    [object] $name = $null
    [object] $index = 0
    static [object] $hashMap = $null
    static [object] $TYPE_VECTOR = $null
    static [object] $CAPTURE = $null
    static [object] $COMPARISON = $null
    static [object] $MOTION = $null

    static InputImageType() {
        [InputImageType]::hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        [InputImageType]::TYPE_VECTOR = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        [InputImageType]::CAPTURE = [InputImageType]::new().jinit_InputImageType_2('Capture', 0)
        [InputImageType]::COMPARISON = [InputImageType]::new().jinit_InputImageType_2('Comparison', 1)
        [InputImageType]::MOTION = [InputImageType]::new().jinit_InputImageType_2('Motion', 2)
    }

    [void] initFields_InputImageType() {
    }
    [object] jinit_InputImageType_2($name_l, $index_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputImageType()
        $this.name = $name_l
        $this.index = $index_l
        [InputImageType]::TYPE_VECTOR.add_1($this)
        [InputImageType]::hashMap.put_2($this.getName_0(), $this)
        return $this
    }
    [object] toString_0() {
        return ('ImageType: ' + $this.getName_0())
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    static [object] getInstance_1($imageTypeString) {
        return [InputImageType]::hashMap.get_1($imageTypeString)
        return $null
    }
    static [object] getAllAsVector_0() {
        return [InputImageType]::TYPE_VECTOR
        return $null
    }
    [object] getIndex_0() {
        return $this.index
        return $null
    }
}


