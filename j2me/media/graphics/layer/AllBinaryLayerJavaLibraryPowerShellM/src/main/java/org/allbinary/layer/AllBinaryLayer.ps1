# Generated Code Do Not Modify
# package org.allbinary.layer

class AllBinaryLayer : Layer {
    static [string] $jinterfaces = ' LayerInterface '
    [object] $viewPositionEvent = $null
    [object] $halfWidth = 0
    [object] $halfHeight = 0
    [object] $name = $null
    [object] $viewPosition = $null
    static [object] $NULL_ALLBINARY_LAYER = $null
    static [object] $TYPE = 'Type: '

    static AllBinaryLayer() {
        [AllBinaryLayer]::NULL_ALLBINARY_LAYER = [AllBinaryLayer]::new().jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [RectangleFactory]::SINGLETON, [ViewPositionBase]::NULL_VIEW_POSITION)
    }

    [void] initFields_AllBinaryLayer() {
        $this.viewPositionEvent = [ViewPositionEvent]::new().jinit_ViewPositionEvent_1($this)
        $this.viewPosition = [ViewPositionBase]::NULL_VIEW_POSITION
    }
    [object] jinit_AllBinaryLayer_3($name_l, $rectangle, $viewPosition_l) {
        $this.jinit_Layer_2($rectangle.getWidth_0(), $rectangle.getHeight_0())
        $this.initFields_AllBinaryLayer()
        $localName = $null
        $localName = [StringMaker]::new().jinit_StringMaker_0().append_1($name_l).append_1([CommonSeps]::getInstance_0().COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($this))).toString_0()
        $this.name = $localName
        $point = $rectangle.getPoint_0()
        $this.setPosition_3($point.getX_0(), $point.getY_0(), $point.getZ_0())
        $this.setHalfWidth_1((([int]$this.getWidth_0() -shr 1)))
        $this.setHalfHeight_1((([int]$this.getHeight_0() -shr 1)))
        $this.viewPosition = $viewPosition_l
        $this.viewPosition.setAllbinaryLayer_1($this)
        return $this
    }
    [void] setPosition_3($x_l, $y_l, $z_l) {
        ([Layer]$this).setPosition_3($x_l, $y_l, $z_l)
    }
    [void] moveDXYZ_3($dx, $dy, $dz) {
        ([Layer]$this).moveDXYZ_3($dx, $dy, $dz)
    }
    [object] getXP_0() {
        return ([Layer]$this).getXP_0()
        return $null
    }
    [object] getYP_0() {
        return ([Layer]$this).getYP_0()
        return $null
    }
    [object] getZP_0() {
        return ([Layer]$this).getZP_0()
        return $null
    }
    [object] getWidth_0() {
        return ([Layer]$this).getWidth_0()
        return $null
    }
    [object] getHeight_0() {
        return ([Layer]$this).getHeight_0()
        return $null
    }
    [void] setVisible_1($visible_l) {
        ([Layer]$this).setVisible_1($visible_l)
    }
    [object] isVisible_0() {
        return ([Layer]$this).isVisible_0()
        return $null
    }
    [void] paint_1($graphics) {
        ([Layer]$this).paint_1($graphics)
    }
    [void] onChangeEvent_1($layerManagerEvent) {
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getX2_0() {
        return [JR]::i32($this.getXP_0() + $this.getWidth_0())
        return $null
    }
    [object] getY2_0() {
        return [JR]::i32($this.getYP_0() + $this.getHeight_0())
        return $null
    }
    [object] getZ2_0() {
        return [JR]::i32(([JR]::i64([long]($this.getZP_0()) + $this.getDepth_0())))
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setHalfWidth_1($halfWidth_l) {
        $this.halfWidth = $halfWidth_l
    }
    [object] getHalfWidth_0() {
        return $this.halfWidth
        return $null
    }
    [void] setHalfHeight_1($halfHeight_l) {
        $this.halfHeight = $halfHeight_l
    }
    [object] getHalfHeight_0() {
        return $this.halfHeight
        return $null
    }
    [object] getHalfDepth_0() {
        return [JR]::idiv([JR]::i32($this.getDepth_0()), 2)
        return $null
    }
    [object] getViewPosition_0() {
        return $this.viewPosition
        return $null
    }
    [void] setViewPosition_1($viewPosition_l) {
        $this.viewPosition = $viewPosition_l
    }
    [object] getGroupInterface_0() {
        return [BasicGroupFactory]::getInstance_0().NONE_ARRAY
        return $null
    }
    [object] implmentsTickableInterface_0() {
        return $false
        return $null
    }
    [object] implmentsGameInputInterface_0() {
        return $false
        return $null
    }
    [object] implmentsArtificialIntelligenceCompositeInterface_0() {
        return $false
        return $null
    }
    [object] implmentsCollidableInterface_0() {
        return $false
        return $null
    }
    [object] implementsThreedInterface_0() {
        return [OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0()
        return $null
    }
    [object] getType_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getMultiPlayerType_0() {
        return [JR]::i32(-1)
        return $null
    }
    [void] toStringAppend_1($stringBuffer) {
        $commonSeps = [CommonSeps]::getInstance_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1($commonSeps.COLON)
        $stringBuffer.append_1([AllBinaryLayer]::TYPE)
        $stringBuffer.appendint_1($this.getType_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.appendint_1($this.getXP_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.appendint_1($this.getYP_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.appendint_1($this.getZP_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.getWidth_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.getHeight_0())
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $this.toStringAppend_1($stringBuffer)
        return $stringBuffer.toString_0()
        return $null
    }
}


