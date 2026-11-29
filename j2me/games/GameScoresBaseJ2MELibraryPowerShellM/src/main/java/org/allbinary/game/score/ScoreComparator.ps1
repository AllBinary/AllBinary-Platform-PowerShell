# Generated Code Do Not Modify
# package org.allbinary.game.score

class ScoreComparator : JObject {
    static [string] $jinterfaces = ' RecordComparator '
    [object] $logUtil = $null
    [object] $isHighestBest = $false

    [void] initFields_ScoreComparator() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ScoreComparator_1($isHighestBest_l) {
        $this.jinit_JObject_0()
        $this.initFields_ScoreComparator()
        $this.isHighestBest = $isHighestBest_l
        return $this
    }
    [object] getBestScore_0() {
        return $(if ($this.isHighestBest) { ,([JLong]::MAX_VALUE) } else { ,(0) })
        return $null
    }
    [object] compare_2($recordOne, $recordTwo) {
        $byteArrayInputStreamOne = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordOne)
        $inputStreamOne = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStreamOne)
        $byteArrayInputStreamTwo = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordTwo)
        $inputStreamTwo = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStreamTwo)
        $scoreOne = 0L
        $scoreTwo = 0L
        try {
            $inputStreamOne.readUTF_0()
            $inputStreamTwo.readUTF_0()
            $scoreOne = $inputStreamOne.readLong_0()
            $scoreTwo = $inputStreamTwo.readLong_0()
        } catch {
            $jcaughtN69722 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69722, [EOFException])) {
                $e = $jcaughtN69722
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'compare', $e)
            } elseif ([JR]::instanceOf($jcaughtN69722, [IOException])) {
                $e = $jcaughtN69722
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'compare', $e)
            } elseif ([JR]::instanceOf($jcaughtN69722, [Exception])) {
                $e = $jcaughtN69722
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'compare', $e)
            } else {
                throw $jcaughtN69722
            }
        }
        if ($this.isHighestBest) {
            return $this.getHighTooLow_2($scoreOne, $scoreTwo)
        } else {
            return $this.getLowTooHigh_2($scoreOne, $scoreTwo)
        }
        return $null
    }
    [object] getHighTooLow_2($scoreOne, $scoreTwo) {
        if (($scoreOne -gt $scoreTwo)) {
            return [RecordComparator]::PRECEDES
        } elseif (($scoreOne -lt $scoreTwo)) {
            return [RecordComparator]::FOLLOWS
        } else {
            return [RecordComparator]::EQUIVALENT
        }
        return $null
    }
    [object] getLowTooHigh_2($scoreOne, $scoreTwo) {
        if (($scoreOne -lt $scoreTwo)) {
            return [RecordComparator]::PRECEDES
        } elseif (($scoreOne -gt $scoreTwo)) {
            return [RecordComparator]::FOLLOWS
        } else {
            return [RecordComparator]::EQUIVALENT
        }
        return $null
    }
}


