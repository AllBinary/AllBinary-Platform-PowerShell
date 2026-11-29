# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScore : JObject {
    [object] $id = 0
    [object] $name = $null
    [object] $gameInfo = $null
    [object] $score = 0L
    [object] $scoreString = $null

    [void] initFields_HighScore() {
    }
    [object] jinit_HighScore_4($id_l, $name_l, $gameInfo_l, $score_l) {
        $this.jinit_JObject_0()
        $this.initFields_HighScore()
        $this.id = $id_l
        $this.name = $name_l
        $this.gameInfo = $gameInfo_l
        $this.score = $score_l
        $this.scoreString = [JLong]::toString_1($this.score)
        return $this
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getScore_0() {
        return $this.score
        return $null
    }
    [object] getAsBytes_0() {
        $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
        $outputStream = [DataOutputStream]::new().jinit_DataOutputStream_1($byteArrayOutputStream)
        $outputStream.writeUTF_1($this.getName_0())
        $outputStream.writeLong_1($this.getScore_0())
        return $byteArrayOutputStream.toByteArray_0()
        return $null
    }
    [object] getGameInfo_0() {
        return $this.gameInfo
        return $null
    }
    [object] getScoreString_0() {
        return $this.scoreString
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        return [StringMaker]::new().jinit_StringMaker_0().append_1($this.name).append_1($commonSeps.COLON).appendlong_1($this.score).append_1($commonSeps.FORWARD_SLASH).append_1($this.scoreString).toString_0()
        return $null
    }
}


