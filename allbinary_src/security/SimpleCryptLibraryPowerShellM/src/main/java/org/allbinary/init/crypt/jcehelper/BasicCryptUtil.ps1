# Generated Code Do Not Modify
# package org.allbinary.init.crypt.jcehelper

class BasicCryptUtil : JObject {
    [object] $logUtil = $null
    [object] $tsUtil = $null
    [object] $XML_START = $null
    static [object] $instance = $null

    static BasicCryptUtil() {
        [BasicCryptUtil]::instance = [BasicCryptUtil]::new().jinit_BasicCryptUtil_0()
    }

    [void] initFields_BasicCryptUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.XML_START = '<?xml'
    }

    [object] jinit_BasicCryptUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicCryptUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicCryptUtil]::instance
        return $null
    }
    [object] getDecryptedInputStream_2($inputStream, $cryptInterface) {
        $buffer = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
        $ch = 0
        while ($true) {
            $ch = $inputStream.read_0()
            if (($ch -eq [JR]::i32(-1))) {
                break
            }
            $buffer.write_1($ch)
        }
        $decrypted = $cryptInterface.decrypt_1($buffer.toByteArray_0())
        $decryptedString = [JString]::newString_1($decrypted)
        $index = $decryptedString.indexOf_1($this.XML_START)
        if (($index -gt 0)) {
            $decryptedString = $decryptedString.substring_1($index)
        }
        return [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($this.tsUtil.getByteArray_1($decryptedString))
        return $null
    }
}


