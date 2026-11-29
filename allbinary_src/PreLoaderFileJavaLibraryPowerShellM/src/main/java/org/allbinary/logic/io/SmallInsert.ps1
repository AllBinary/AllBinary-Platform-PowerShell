# Generated Code Do Not Modify
# package org.allbinary.logic.io

class SmallInsert : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $fileName = $null
    [object] $string = $null

    [void] initFields_SmallInsert() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_SmallInsert_1($fileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_SmallInsert()
        $this.fileName = $fileName_l
        $this.string = [AbFileSystem]::getInstance_0().readAsString_1($fileName_l)
        return $this
    }
    [object] atBeginning_1($text) {
        try {
            $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
            $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
            $idOutData.writeBytes_1(($text + $this.string))
            return $true
        } catch {
            $jcaughtN69210 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69210, [Exception])) {
                $e = $jcaughtN69210
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insertAtBeginning', $e)
            }
            return $false
            } else {
                throw $jcaughtN69210
            }
        }
        return $null
    }
    [object] after_2($text, $after) {
        try {
            $index = $this.string.indexOf_1($after)
            if (($index -lt 0)) {
                [JSystem]::out.println_1(((('No such start: ' + $after) + ' in: ') + $this.string))
                return $false
            }
            $index = [JR]::i32($index + $after.length_0())
            $start = $this.string.substring_2(0, $index)
            $end = $this.string.substring_2([JR]::i32($index + 1), $this.string.length_0())
            $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
            $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
            $idOutData.writeBytes_1((($start + $text) + $end))
            $idOutData.close_0()
            $idFile.close_0()
            return $true
        } catch {
            $jcaughtN69590 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69590, [Exception])) {
                $e = $jcaughtN69590
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'after', $e)
            }
            return $false
            } else {
                throw $jcaughtN69590
            }
        }
        return $null
    }
    [object] atEnd_1($text) {
        try {
            $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
            $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
            $idOutData.writeBytes_1(($this.string + $text))
            return $true
        } catch {
            $jcaughtN70391 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70391, [Exception])) {
                $e = $jcaughtN70391
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insertAtEnd', $e)
            }
            return $false
            } else {
                throw $jcaughtN70391
            }
        }
        return $null
    }
}


