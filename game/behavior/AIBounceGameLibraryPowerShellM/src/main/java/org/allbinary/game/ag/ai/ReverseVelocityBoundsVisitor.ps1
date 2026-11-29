# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class ReverseVelocityBoundsVisitor : JObject {
    static [string] $jinterfaces = ' BoundsVisitorInterface '
    [object] $logUtil = $null
    [object] $velocityInterface = $null
    [object] $layerInterface = $null

    [void] initFields_ReverseVelocityBoundsVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ReverseVelocityBoundsVisitor_1($layerInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ReverseVelocityBoundsVisitor()
        $this.layerInterface = $layerInterface_l
        $velocityInterfaceCompositeInterface = $layerInterface_l
        $this.velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        return $this
    }
    [object] getX_0() {
        return $this.layerInterface.getXP_0()
        return $null
    }
    [object] getY_0() {
        return $this.layerInterface.getYP_0()
        return $null
    }
    [void] minX_0() {
        if (($this.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() -lt 0L)) {
            $this.velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1([JR]::i32(-1))
        }
    }
    [void] maxX_0() {
        if (($this.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() -gt 0L)) {
            $this.velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1([JR]::i32(-1))
        }
    }
    [void] minY_0() {
        if (($this.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() -lt 0L)) {
            $this.velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1([JR]::i32(-1))
        }
    }
    [void] maxY_0() {
        if (($this.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() -gt 0L)) {
            $this.velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1([JR]::i32(-1))
        }
    }
}


