# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class BasicCrypt : JObject {
    static [string] $jinterfaces = ' CryptInterface '
    [object] $byteUtil = $null
    [object] $key = $null

    [void] initFields_BasicCrypt() {
        $this.byteUtil = [ByteUtil]::getInstance_0()
    }
    [object] jinit_BasicCrypt_1($keyAsString) {
        $this.jinit_JObject_0()
        $this.initFields_BasicCrypt()
        $key_l = [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
        try {
            $key_l = [TsUtil]::getInstance_0().getByteArray_1($keyAsString)
        } catch {
            $jcaughtN67033 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67033, [Exception])) {
                $e = $jcaughtN67033
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'AbCrypt(alg,key)', $e)
            } else {
                throw $jcaughtN67033
            }
        }
        $this.key = $key_l
        return $this
    }
    [object] encrypt_1($array) {
        try {
            return $this.mutilate_1($array)
        } catch {
            $jcaughtN67305 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67305, [Exception])) {
                $e = $jcaughtN67305
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67305
            }
        }
        return $null
    }
    [object] decrypt_1($array) {
        try {
            return $this.mutilate_1($array)
        } catch {
            $jcaughtN67521 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67521, [Exception])) {
                $e = $jcaughtN67521
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67521
            }
        }
        return $null
    }
    [object] mutilate_1($array) {
        $value = 0
        $index = 0
        for (; ($index -lt $this.key.Length); $index++) {
            $value = $this.key[$index]
            $array = $this.byteUtil.xor_2($array, $value)
        }
        return $array
        return $null
    }
}


