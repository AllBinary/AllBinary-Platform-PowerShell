# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BasicPopupMenuPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $basicSetColorUtil = $null
    [object] $drawStringUtil = $null
    [object] $label = $null
    [object] $foregroundBasicColor = $null
    [object] $myFontProcessor = $null
    [object] $rectangle = $null
    [object] $BORDER = 0
    [object] $heightOffset = 0
    [object] $offset = 0
    [object] $animationInterface = $null
    static [object] $NAME = 'MENU'

    [void] initFields_BasicPopupMenuPaintable() {
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.drawStringUtil = [DrawVerticalStringUtil]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
    }
    [object] jinit_BasicPopupMenuPaintable_3($rectangle_l, $backgroundBasicColor, $foregroundBasicColor_l) {
        $this.jinit_Paintable_0()
        $this.initFields_BasicPopupMenuPaintable()
        $this.foregroundBasicColor = $foregroundBasicColor_l
        $this.label = [BasicPopupMenuPaintable]::NAME
        $this.rectangle = $rectangle_l
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
            $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        } else {
            $this.animationInterface = [RectangleFilledAnimation]::new().jinit_RectangleFilledAnimation_3($this.rectangle.getWidth_0(), $this.rectangle.getHeight_0(), [BasicColorFactory]::getInstance_0().TRANSPARENT_GREY)
        }
        $this.init_1($rectangle_l)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $features = [Features]::getInstance_0()
        $isOpenGL = $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)
        $this.drawStringUtil.updateMeasurement_2($graphics, $this.label)
        $BORDER_l = 0
        if (([J2MEUtil]::isHTML_0() -or $isOpenGL)) {
            $BORDER_l = [JR]::idiv([MyFontProcessor]::defaultCharWidth_1($font), 2)
        } elseif ((([AndroidUtil]::isAndroid_0() -or [J2MEUtil]::isJ2SE_0()) -or [SWTUtil]::isSWT)) {
            $BORDER_l = [MyFontProcessor]::defaultCharWidth_1($font)
        } else {
            $BORDER_l = [JR]::imul([MyFontProcessor]::defaultCharWidth_1($font), 2)
        }
        $this.BORDER = $BORDER_l
        $this.heightOffset = [JR]::i32($this.rectangle.getHeight_0() - ([JR]::imul($font.getHeight_0(), [BasicPopupMenuPaintable]::NAME.length_0())))
        if ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0()) {
            $this.heightOffset = [JR]::i32($this.heightOffset - [JR]::i32($font.getHeight_0() + 2))
            if ([AndroidUtil]::isAndroid_0()) {
                $this.heightOffset = $font.getHeight_0()
            } else {
                $this.heightOffset = [JR]::i32($this.heightOffset - [JR]::i32($font.getHeight_0() + 2))
            }
        }
        $this.offset = [JR]::i32((([int]$this.heightOffset -shr 1)) + ($(if ([SWTJOGLProcessor]::getInstance_0().isJOGL_0()) { ,(4) } else { ,(0) })))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] init_1($rectangle_l) {
        $this.rectangle = $rectangle_l
        $width = $this.rectangle.getWidth_0()
        $height = $this.rectangle.getHeight_0()
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
        } else {
            $rectangleFilledAnimation = $this.animationInterface
            $rectangleFilledAnimation.setWidth_1($width)
            $rectangleFilledAnimation.setHeight_1($height)
        }
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $point = $this.rectangle.getPoint_0()
        $x = $point.getX_0()
        $y = $point.getY_0()
        $width = $this.rectangle.getWidth_0()
        $height = $this.rectangle.getHeight_0()
        $this.animationInterface.paintXY_3($graphics, $x, $y)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.foregroundBasicColor)
        $this.drawStringUtil.paintVerticle_5($graphics, $this.label, [JR]::i32($x + $this.BORDER), [JR]::i32($y + $this.offset), 0)
        $graphics.drawRect_4($x, $y, $width, $height)
    }
}


