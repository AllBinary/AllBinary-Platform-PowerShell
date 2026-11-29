# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerSelectedLogHelper : RTSLayerLogHelper {
    [object] $logUtil = $null
    [object] $commonSeps = $null
    [object] $positionStrings = $null
    [object] $TRACKTO_TURNTO = $null
    static [object] $instanceC = $null

    static RTSLayerSelectedLogHelper() {
        [RTSLayerSelectedLogHelper]::instanceC = [RTSLayerSelectedLogHelper]::new().jinit_RTSLayerSelectedLogHelper_0()
    }

    [void] initFields_RTSLayerSelectedLogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.positionStrings = [PositionStrings]::getInstance_0()
        $this.TRACKTO_TURNTO = 'trackTo:turnTo'
    }

    [object] jinit_RTSLayerSelectedLogHelper_0() {
        $this.jinit_RTSLayerLogHelper_0()
        $this.initFields_RTSLayerSelectedLogHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [RTSLayerSelectedLogHelper]::instanceC
        return $null
    }
    [void] setClosestGeographicMapCellHistory_2($associatedAdvancedRTSGameLayer, $pathsList) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1([CommonLabels]::getInstance_0().START)
        $stringBuffer.appendint_1($pathsList.size_0())
        $stringBuffer.append_1(' -> ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($pathsList))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: setClosestGeographicMapCellHistory')
    }
    [void] trackTo_5($associatedAdvancedRTSGameLayer, $nextUnvisitedPathGeographicMapCellPosition, $dx, $dy, $reason) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($nextUnvisitedPathGeographicMapCellPosition))
        $stringBuffer.append_1($this.positionStrings.DX_LABEL)
        $stringBuffer.appendint_1($dx)
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.positionStrings.DY_LABEL)
        $stringBuffer.appendint_1($dy)
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($reason)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: trackTo')
    }
    [void] turnTo_8($associatedAdvancedRTSGameLayer, $dx, $dy, $angleInfo, $angle, $movementAngle, $evading, $targetAngle) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' steering - ')
        $stringBuffer.append_1($this.positionStrings.DX_LABEL)
        $stringBuffer.appendint_1($dx)
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.positionStrings.DY_LABEL)
        $stringBuffer.appendint_1($dy)
        $stringBuffer.append_1(' angle: ')
        $stringBuffer.appendint_1($angle)
        $stringBuffer.append_1(' movementAngle: ')
        $stringBuffer.append_1($movementAngle.name)
        $stringBuffer.append_1($this.commonSeps.FORWARD_SLASH)
        $stringBuffer.appendshort_1($movementAngle.getValue_0())
        if ((-not [JR]::isNull($angleInfo))) {
            $angleIncrement = $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()
            $stringBuffer.append_1(' angleIncrement: ')
            $stringBuffer.appendshort_1($angleIncrement)
        }
        $stringBuffer.append_1(' Evading: ')
        $stringBuffer.appendboolean_1($evading)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] doneMoving_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - done moving 0,0').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] closeEnough_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - close enough').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] movingLeft_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingLeft').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] movingRight_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingRight').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] movingUp_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingUp').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] movingDown_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingDown').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] currentMoveEnded_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - correct angle, but movement not needed for current deltas so reseting movement angle').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] evade_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - evade').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] rotateLeft_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - rotating left').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] rotateRight_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - rotating right').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] handle_2($associatedAdvancedRTSGameLayer, $movementAngle) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - movementAngle: ').append_1($movementAngle.name).append_1($this.commonSeps.FORWARD_SLASH).appendshort_1($movementAngle.getValue_0()).toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] noRotation_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - Do not rotate').toString_0(), $this, $this.TRACKTO_TURNTO)
    }
    [void] notOnPath_4($associatedAdvancedRTSGameLayer, $geographicMapCellHistory, $currentGeographicMapCellPosition, $pathList) {
        $stringUtil = [StringUtil]::getInstance_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1([CommonSeps]::getInstance_0().SPACE).appendint_1($geographicMapCellHistory.getTotalVisited_0()).append_1([CommonSeps]::getInstance_0().SPACE).append_1($stringUtil.toString_1($currentGeographicMapCellPosition)).append_1(' - trying to move but not on path: ').append_1($stringUtil.toString_1($pathList)).toString_0(), $this, 'turnTo')
    }
}


