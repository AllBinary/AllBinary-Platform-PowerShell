# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayer2SelectedLogHelper : RTSLayer2LogHelper {
    [object] $logUtil = $null
    [object] $TRACK_TO_FIRE_OR_MOVE = $null
    [object] $BUILDING_CHASE = $null
    static [object] $instanceC = $null

    static RTSLayer2SelectedLogHelper() {
        [RTSLayer2SelectedLogHelper]::instanceC = [RTSLayer2SelectedLogHelper]::new().jinit_RTSLayer2SelectedLogHelper_0()
    }

    [void] initFields_RTSLayer2SelectedLogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.TRACK_TO_FIRE_OR_MOVE = 'trackTo:fireOrMove'
        $this.BUILDING_CHASE = 'buildingChase'
    }

    [object] jinit_RTSLayer2SelectedLogHelper_0() {
        $this.jinit_RTSLayer2LogHelper_0()
        $this.initFields_RTSLayer2SelectedLogHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [RTSLayer2SelectedLogHelper]::instanceC
        return $null
    }
    [void] steeringUp_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Up').toString_0(), $this, $this.TRACK_TO_FIRE_OR_MOVE)
    }
    [void] steeringFireOrStop_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Fire/All Stop').toString_0(), $this, $this.TRACK_TO_FIRE_OR_MOVE)
    }
    [void] buildingAbove_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Above').toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingChaseLeft_2($pathFindingLayerInterface, $angle) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Left: ').appendint_1($angle).toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingChaseRight_2($pathFindingLayerInterface, $angle) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Right: ').appendint_1($angle).toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingDown_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Below').toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingChaseDown_2($pathFindingLayerInterface, $angle) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Down: ').appendint_1($angle).toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingChaseUp_2($pathFindingLayerInterface, $angle) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Up: ').appendint_1($angle).toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingLeft_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Left').toString_0(), $this, $this.BUILDING_CHASE)
    }
    [void] buildingRight_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Right').toString_0(), $this, $this.BUILDING_CHASE)
    }
}


