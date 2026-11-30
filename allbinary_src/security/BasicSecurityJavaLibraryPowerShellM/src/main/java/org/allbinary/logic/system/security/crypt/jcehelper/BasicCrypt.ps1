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
            $jcaughtN66554 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66554, [Exception])) {
                $e = $jcaughtN66554
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'AbCrypt(alg,key)', $e)
            } else {
                throw $jcaughtN66554
            }
        }
        $this.key = $key_l
        return $this
    }
    [object] encrypt_1($array) {
        try {
            return $this.mutilate_1($array)
        } catch {
            $jcaughtN66826 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66826, [Exception])) {
                $e = $jcaughtN66826
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN66826
            }
        }
        return $null
    }
    [object] decrypt_1($array) {
        try {
            return $this.mutilate_1($array)
        } catch {
            $jcaughtN67042 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67042, [Exception])) {
                $e = $jcaughtN67042
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67042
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


