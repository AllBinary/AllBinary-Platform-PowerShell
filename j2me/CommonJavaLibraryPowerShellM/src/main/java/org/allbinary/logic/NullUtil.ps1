# Generated Code Do Not Modify
# package org.allbinary.logic

class NullUtil : JObject {
    [object] $NULL_OBJECT = $null
    [object] $NULL_CLASS = $null
    [object] $NULL_OBJECT_ARRAY = $null
    [object] $NULL_CHAR_ARRAY = $null
    [object] $NULL_BYTE_ARRAY = $null
    [object] $NULL_SHORT_ARRAY_ARRAY = $null
    [object] $NULL_INT_ARRAY = $null
    [object] $NULL_INT_ARRAY_ARRAY = $null
    [object] $NULL_INT_ARRAY_ARRAY_ARRAY = $null
    [object] $NULL_FLOAT_ARRAY = $null
    static [object] $instance = $null

    static NullUtil() {
        [NullUtil]::instance = [NullUtil]::new().jinit_NullUtil_0()
    }

    [void] initFields_NullUtil() {
        $this.NULL_OBJECT = [JObject]::new().jinit_JObject_0()
        $this.NULL_CLASS = [JR]::getClass($this.NULL_OBJECT)
        $this.NULL_OBJECT_ARRAY = [object[]]::new(0)
        $this.NULL_CHAR_ARRAY = [int[]]::new(0)
        $this.NULL_BYTE_ARRAY = [sbyte[]]::new(0)
        $this.NULL_SHORT_ARRAY_ARRAY = [JR]::newArray2('int16', 0, 0)
        $this.NULL_INT_ARRAY = [int[]]::new(0)
        $this.NULL_INT_ARRAY_ARRAY = [JR]::newArray2('int', 0, 0)
        $this.NULL_INT_ARRAY_ARRAY_ARRAY = [JR]::newArray3('int', 0, 0, 0)
        $this.NULL_FLOAT_ARRAY = [double[]]::new(0)
    }

    [object] jinit_NullUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [NullUtil]::instance
        return $null
    }
}


