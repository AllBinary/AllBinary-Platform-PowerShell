# Generated Code Do Not Modify
# package org.allbinary.logic

class ABSystemWrapper : JObject {
    static [object] $instance = $null

    static ABSystemWrapper() {
        [ABSystemWrapper]::instance = [ABSystemWrapper]::new().jinit_ABSystemWrapper_0()
    }

    [void] initFields_ABSystemWrapper() {
    }

    [object] jinit_ABSystemWrapper_0() {
        $this.jinit_JObject_0()
        $this.initFields_ABSystemWrapper()
        return $this
    }
    static [object] getInstance_0() {
        return [ABSystemWrapper]::instance
        return $null
    }
    [void] arraycopy_5($src, $srcPos, $dest, $destPos, $length) {
        [JSystem]::arraycopy_5($src, $srcPos, $dest, $destPos, $length)
    }
    [object] currentTimeMillis_0() {
        return [JSystem]::currentTimeMillis_0()
        return $null
    }
}


