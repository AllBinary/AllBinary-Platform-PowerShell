# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseServerInitFileUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $NULL_OUTPUT_STREAM = $null

    [void] initFields_LicenseServerInitFileUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.NULL_OUTPUT_STREAM = [SimpleFileUtil]::nullOutputStream_0()
    }

    [object] jinit_LicenseServerInitFileUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseServerInitFileUtil()
        return $this
    }
    [void] init_0() {
        try {
            $filePath = [LicenseInitInfoUtil]::getInstance_0().INITFILENAME
            [LicenseInitInfoUtil]::getInstance_0().setFilePath_1([StringUtil]::getInstance_0().EMPTY_STRING)
            if ([FileFactory]::getInstance_0().isFile_1($filePath)) {
                $this.logUtil.putF_3('Using Existing License File', $this, $this.commonStrings.INIT)
            } else {
                $this.write_0()
            }
        } catch {
            $jcaughtN71245 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71245, [Exception])) {
                $e = $jcaughtN71245
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN71245
            }
        }
    }
    [void] write_0() {
        $fileOutputStream = $this.NULL_OUTPUT_STREAM
        try {
            $resourceUtil = [ResourceUtil]::getInstance_0()
            $filePath = [LicenseInitInfoUtil]::getInstance_0().INITFILENAME
            $inputStream = $resourceUtil.getResourceAsStream_1($filePath)
            $this.logUtil.putF_3('Writing Default License File', $this, $this.commonStrings.INIT)
            $fileStreamFactory = [FileStreamFactory]::getInstance_0()
            $fileOutputStream = $fileStreamFactory.getFileOutputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $filePath)
            $b = 0
            $index = 0
            while ($true) {
                $b = $inputStream.read_0()
                if (($b -eq [JR]::i32(-1))) {
                    break
                }
                $fileOutputStream.write_1($b)
                $index++
            }
            $this.logUtil.putF_3(('Wrote Bytes: ' + [JR]::str($index)), $this, $this.commonStrings.INIT)
            $fileOutputStream.flush_0()
        } catch {
            $jcaughtN71670 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71670, [Exception])) {
                $e = $jcaughtN71670
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN71670
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($fileOutputStream)
        }
    }
}


