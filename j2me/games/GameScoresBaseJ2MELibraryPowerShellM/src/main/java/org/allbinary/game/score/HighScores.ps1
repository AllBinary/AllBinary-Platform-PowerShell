# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScores : JObject {
    static [string] $jinterfaces = ' HighScoresInterface '
    [object] $orderedHighScoresList = $null
    [object] $name = $null
    [object] $heading = $null
    [object] $columnOneHeading = $null
    [object] $columnTwoHeading = $null

    [void] initFields_HighScores() {
        $this.orderedHighScoresList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.columnOneHeading = 'Name'
    }
    [object] jinit_HighScores_3($name_l, $heading_l, $columnTwoHeading_l) {
        $this.jinit_JObject_0()
        $this.initFields_HighScores()
        $this.name = $name_l
        $this.heading = $heading_l
        $this.columnTwoHeading = $columnTwoHeading_l
        return $this
    }
    [void] setList_1($orderedHighScoresList_l) {
        $this.orderedHighScoresList = $orderedHighScoresList_l
    }
    [object] getList_0() {
        return $this.orderedHighScoresList
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getTotal_0() {
        return $this.getList_0().size_0()
        return $null
    }
    [void] addHighScore_1($newHighScore) {
        $this.orderedHighScoresList.add_1($newHighScore)
    }
    [object] getHeading_0() {
        return $this.heading
        return $null
    }
    [object] getColumnOneHeading_0() {
        return $this.columnOneHeading
        return $null
    }
    [object] getColumnTwoHeading_0() {
        return $this.columnTwoHeading
        return $null
    }
    [object] isBestScore_1($newHighScore) {
        return $false
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('HighScores: ')
        $stringBuffer.append_1($this.heading)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([CommonLabels]::getInstance_0().TOTAL_LABEL)
        $stringBuffer.appendint_1($this.orderedHighScoresList.size_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


