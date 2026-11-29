# Generated Code Do Not Modify
# package org.allbinary.logic.system.security

class AbCryptUtil : JObject {
    [object] $streamUtil = $null
    static [object] $instance = $null

    static AbCryptUtil() {
        [AbCryptUtil]::instance = [AbCryptUtil]::new().jinit_AbCryptUtil_0()
    }

    [void] initFields_AbCryptUtil() {
        $this.streamUtil = [StreamUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AbCryptUtil]::instance
        return $null
    }
    [object] jinit_AbCryptUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbCryptUtil()
        return $this
    }
    [object] decrypt_2($inputStream, $key) {
        $outputStream = $null
        try {
            $outputStream = $this.streamUtil.get_3($inputStream, [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0(), [sbyte[]]::new(16384))
            $abCrypt = [AbCrypt]::new().jinit_AbCrypt_1([KeySpecFactory]::getInstance_0().DESEDE)
            $abCrypt.init_1($key)
            return $abCrypt.decrypt_1($outputStream.toByteArray_0())
        } finally {
            $this.streamUtil.close_1($outputStream)
            $this.streamUtil.close_1($inputStream)
        }
        return $null
    }
}


