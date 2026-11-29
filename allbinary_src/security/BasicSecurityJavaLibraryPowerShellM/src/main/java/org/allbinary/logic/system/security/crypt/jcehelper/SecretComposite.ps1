# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class SecretComposite : BaseSecretComposite {
    [object] $byteUtil = $null
    [object] $cipher = $null
    [object] $secretKey = $null
    [object] $key = $null

    [void] initFields_SecretComposite() {
        $this.byteUtil = [ByteUtil]::getInstance_0()
    }
    [object] jinit_SecretComposite_3($secretKey_l, $cipher_l, $key_l) {
        $this.jinit_BaseSecretComposite_0()
        $this.initFields_SecretComposite()
        $this.secretKey = $secretKey_l
        $this.cipher = $cipher_l
        $this.key = $key_l
        return $this
    }
    [object] encrypt_1($array) {
        $array = $this.mutilate_1($array)
        $this.cipher.init_2([Cipher]::ENCRYPT_MODE, $this.secretKey)
        return $this.cipher.doFinal_1($array)
        return $null
    }
    [object] decrypt_1($array) {
        $this.cipher.init_2([Cipher]::DECRYPT_MODE, $this.secretKey)
        return $this.mutilate_1($this.cipher.doFinal_1($array))
        return $null
    }
    [object] mutilate_1($array) {
        $index = 0
        for (; ($index -lt $this.key.Length); $index++) {
            $value = $this.key[$index]
            if ((($value -lt 8) -and ($value -gt 0))) {
                $array = $this.byteUtil.xorByte_2($array, $value)
            }
        }
        return $array
        return $null
    }
}


