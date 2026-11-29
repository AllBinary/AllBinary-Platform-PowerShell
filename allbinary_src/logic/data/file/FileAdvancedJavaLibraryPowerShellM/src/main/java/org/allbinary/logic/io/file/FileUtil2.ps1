# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileUtil2 : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $streamUtil = $null
    static [object] $instance = $null

    static FileUtil2() {
        [FileUtil2]::instance = [FileUtil2]::new().jinit_FileUtil2_0()
    }

    [void] initFields_FileUtil2() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.streamUtil = [StreamUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [FileUtil2]::instance
        return $null
    }
    [object] jinit_FileUtil2_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileUtil2()
        return $this
    }
    [object] loadFileAsList_3($file, $max, $byteArray1) {
        $inputStream = $null
        try {
            $inputStream = [AbFileInputStream]::createFromAbFile_1($file)
        } catch {
            $jcaughtN70924 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70924, [Exception])) {
                $e = $jcaughtN70924
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            } else {
                throw $jcaughtN70924
            }
        }
        return [SimpleFileUtil]::getInstance_0().loadFileAsList_3($inputStream, $max, $byteArray1)
        return $null
    }
}


