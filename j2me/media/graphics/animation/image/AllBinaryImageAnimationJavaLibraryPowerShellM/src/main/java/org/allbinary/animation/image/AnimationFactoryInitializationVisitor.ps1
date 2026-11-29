# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AnimationFactoryInitializationVisitor : JObject {
    [object] $width = 0
    [object] $height = 0
    [object] $dx = 0
    [object] $dy = 0
    [object] $originalDx = 0
    [object] $originalDy = 0

    [void] initFields_AnimationFactoryInitializationVisitor() {
    }

    [object] jinit_AnimationFactoryInitializationVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnimationFactoryInitializationVisitor()
        return $this
    }
    [void] visit_0() {
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([PositionStrings]::getInstance_0().DX_LABEL).appendfloat_1([JR]::f32($this.dx))
        $stringBuffer.append_1([PositionStrings]::getInstance_0().DY_LABEL).appendfloat_1([JR]::f32($this.dy))
        $stringBuffer.append_1($commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.width)
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.height)
        return $stringBuffer.toString_0()
        return $null
    }
}


