# Generated Code Do Not Modify
# package org.allbinary.logic.io

class SmallDelete : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $fileName = $null
    [object] $string = $null

    [void] initFields_SmallDelete() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_SmallDelete_1($fileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_SmallDelete()
        $this.fileName = $fileName_l
        $this.string = [AbFileSystem]::getInstance_0().readAsString_1($fileName_l)
        return $this
    }
    [object] deleteAtStart_2($start, $end) {
        try {
            $beginIndex = 0
            $endIndex = 0
            $beginIndex = $this.string.indexOf_1($start)
            $endIndex = $this.string.indexOf_1($end)
            if (((((($endIndex -gt $beginIndex) -and ($beginIndex -ge 0)) -and ($endIndex -ge 0)) -and ($beginIndex -lt 10)) -and ($endIndex -lt 525))) {
                $text = $this.string.substring_2($endIndex, $this.string.length_0())
                $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
                $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
                $idOutData.writeBytes_1($text)
                return $true
            }
            return $false
        } catch {
            $jcaughtN68986 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68986, [Exception])) {
                $e = $jcaughtN68986
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'deleteAtStart', $e)
            }
            return $false
            } else {
                throw $jcaughtN68986
            }
        }
        return $null
    }
    [object] deleteBetween_3($start, $end, $newText) {
        try {
            $beginIndex = 0
            $endIndex = 0
            $beginIndex = $this.string.indexOf_1($start)
            $endIndex = $this.string.indexOf_1($end)
            if (((((($endIndex -gt $beginIndex) -and ($beginIndex -ge 0)) -and ($endIndex -ge 0)) -and ($beginIndex -lt 50)) -and ($endIndex -lt 425))) {
                $newStart = $this.string.substring_2(0, $beginIndex)
                $text = $this.string.substring_2([JR]::i32($endIndex + $end.length_0()), $this.string.length_0())
                $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
                $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
                $idOutData.writeBytes_1((($newStart + $newText) + $text))
                return $true
            }
            return $false
        } catch {
            $jcaughtN69711 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69711, [Exception])) {
                $e = $jcaughtN69711
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'deleteAtStart', $e)
            }
            return $false
            } else {
                throw $jcaughtN69711
            }
        }
        return $null
    }
}


