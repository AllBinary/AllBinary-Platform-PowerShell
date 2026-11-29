# Generated Code Do Not Modify
# package org.allbinary.emulator.device

class TrueTypeFontUtil : TrueTypeFontUtilBase {
    [object] $preResourceImageUtil = $null
    [object] $widthFloatArray = $null
    [object] $fontImage = $null
    [object] $widthScale = 0.0
    static [object] $instance = $null

    static TrueTypeFontUtil() {
        [TrueTypeFontUtil]::instance = [TrueTypeFontUtil]::new().jinit_TrueTypeFontUtil_0()
    }

    [void] initFields_TrueTypeFontUtil() {
        $this.preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $this.fontImage = [OpenGLESImage]::NULL_OPENGL_IMAGE
    }
    static [object] getInstance_0() {
        return [TrueTypeFontUtil]::instance
        return $null
    }
    [object] jinit_TrueTypeFontUtil_0() {
        $this.jinit_TrueTypeFontUtilBase_1(2)
        $this.initFields_TrueTypeFontUtil()
        if ([AvianUtil]::isAvian_0()) {
            $this.widthFloatArray = [double[]]@([JR]::f32(1504.0), [JR]::f32(967.0), [JR]::f32(527.0), [JR]::f32(961.0), [JR]::f32(957.0), [JR]::f32(1087.0), [JR]::f32(920.0), [JR]::f32(954.0), [JR]::f32(973.0), [JR]::f32(961.0), [JR]::f32(955.0), [JR]::f32(1296.0), [JR]::f32(1013.0), [JR]::f32(1106.0), [JR]::f32(1167.0), [JR]::f32(815.0), [JR]::f32(815.0), [JR]::f32(1216.0), [JR]::f32(1110.0), [JR]::f32(170.0), [JR]::f32(520.0), [JR]::f32(1056.0), [JR]::f32(815.0), [JR]::f32(1448.0), [JR]::f32(1142.0), [JR]::f32(1345.0), [JR]::f32(927.0), [JR]::f32(1345.0), [JR]::f32(1030.0), [JR]::f32(920.0), [JR]::f32(1096.0), [JR]::f32(1119.0), [JR]::f32(1219.0), [JR]::f32(1841.0), [JR]::f32(1166.0), [JR]::f32(1147.0), [JR]::f32(1005.0), [JR]::f32(879.0), [JR]::f32(965.0), [JR]::f32(792.0), [JR]::f32(964.0), [JR]::f32(927.0), [JR]::f32(753.0), [JR]::f32(1034.0), [JR]::f32(916.0), [JR]::f32(196.0), [JR]::f32(469.0), [JR]::f32(877.0), [JR]::f32(166.0), [JR]::f32(1563.0), [JR]::f32(916.0), [JR]::f32(1007.0), [JR]::f32(965.0), [JR]::f32(964.0), [JR]::f32(631.0), [JR]::f32(777.0), [JR]::f32(649.0), [JR]::f32(917.0), [JR]::f32(1026.0), [JR]::f32(1548.0), [JR]::f32(993.0), [JR]::f32(1028.0), [JR]::f32(795.0), [JR]::f32(241.0), [JR]::f32(798.0), [JR]::f32(241.0), [JR]::f32(905.0), [JR]::f32(1477.0), [JR]::f32(393.0), [JR]::f32(961.0), [JR]::f32(961.0), [JR]::f32(961.0), [JR]::f32(961.0), [JR]::f32(555.0), [JR]::f32(1029.0), [JR]::f32(1010.0), [JR]::f32(1378.0), [JR]::f32(952.0), [JR]::f32(952.0), [JR]::f32(952.0), [JR]::f32(952.0), [JR]::f32(463.0), [JR]::f32(463.0), [JR]::f32(926.0), [JR]::f32(961.0), [JR]::f32(491.0), [JR]::f32(930.0), [JR]::f32(457.0), [JR]::f32(457.0), [JR]::f32(644.0), [JR]::f32(643.0), [JR]::f32(326.0), [JR]::f32(186.0), [JR]::f32(1219.0), [JR]::f32(241.0), [JR]::f32(1599.0), [JR]::f32(961.0), [JR]::f32(302.0), [JR]::f32(711.0), [JR]::f32(961.0), [JR]::f32(961.0), [JR]::f32(710.0), [JR]::f32(141.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0), [JR]::f32(1504.0))
        } else {
            $this.widthFloatArray = [double[]]@([JR]::f32(1504.0), [JR]::f32(967.0), [JR]::f32(527.0), [JR]::f32(961.0), [JR]::f32(957.0), [JR]::f32(1087.0), [JR]::f32(920.0), [JR]::f32(954.0), [JR]::f32(973.0), [JR]::f32(961.0), [JR]::f32(955.0), [JR]::f32(1296.0), [JR]::f32(1013.0), [JR]::f32(1106.0), [JR]::f32(1167.0), [JR]::f32(815.0), [JR]::f32(815.0), [JR]::f32(1216.0), [JR]::f32(1110.0), [JR]::f32(170.0), [JR]::f32(520.0), [JR]::f32(1056.0), [JR]::f32(815.0), [JR]::f32(1448.0), [JR]::f32(1142.0), [JR]::f32(1345.0), [JR]::f32(927.0), [JR]::f32(1345.0), [JR]::f32(1030.0), [JR]::f32(920.0), [JR]::f32(1096.0), [JR]::f32(1119.0), [JR]::f32(1219.0), [JR]::f32(1841.0), [JR]::f32(1166.0), [JR]::f32(1147.0), [JR]::f32(1005.0), [JR]::f32(879.0), [JR]::f32(965.0), [JR]::f32(792.0), [JR]::f32(964.0), [JR]::f32(927.0), [JR]::f32(753.0), [JR]::f32(1034.0), [JR]::f32(916.0), [JR]::f32(196.0), [JR]::f32(469.0), [JR]::f32(877.0), [JR]::f32(166.0), [JR]::f32(1563.0), [JR]::f32(916.0), [JR]::f32(1007.0), [JR]::f32(965.0), [JR]::f32(964.0), [JR]::f32(631.0), [JR]::f32(777.0), [JR]::f32(649.0), [JR]::f32(917.0), [JR]::f32(1026.0), [JR]::f32(1548.0), [JR]::f32(993.0), [JR]::f32(1028.0), [JR]::f32(795.0), [JR]::f32(241.0), [JR]::f32(798.0), [JR]::f32(241.0), [JR]::f32(905.0), [JR]::f32(1477.0), [JR]::f32(393.0), [JR]::f32(961.0), [JR]::f32(555.0), [JR]::f32(1029.0), [JR]::f32(1010.0), [JR]::f32(1378.0), [JR]::f32(952.0), [JR]::f32(463.0), [JR]::f32(463.0), [JR]::f32(926.0), [JR]::f32(961.0), [JR]::f32(491.0), [JR]::f32(930.0), [JR]::f32(457.0), [JR]::f32(457.0), [JR]::f32(644.0), [JR]::f32(643.0), [JR]::f32(326.0), [JR]::f32(186.0), [JR]::f32(1219.0), [JR]::f32(241.0), [JR]::f32(1599.0), [JR]::f32(961.0), [JR]::f32(302.0), [JR]::f32(711.0), [JR]::f32(961.0), [JR]::f32(961.0), [JR]::f32(710.0), [JR]::f32(141.0), [JR]::f32(1504.0), [JR]::f32(1504.0))
        }
        $this.widthScale = $(if ((([JR]::eq($this.scale, 2)))) { ,([JR]::f32(1.2)) } else { ,([JR]::f32(1.0)) })
        return $this
    }
    [object] getFontBitmapGL_4($gl, $filename, $cellSize_l, $basicColor) {
        try {
            if (([JR]::eq($this.fontImage, [OpenGLESImage]::NULL_OPENGL_IMAGE))) {
                $canvasStrings = [CanvasStrings]::getInstance_0()
                $openGLCapabilities = [OpenGLCapabilities]::getInstance_0()
                if (($openGLCapabilities.isTextureSizeValid_1(1024) -and ([JR]::eq($this.scale, 2)))) {
                    $FONT_ATLAS_1024 = '/font_1024.png'
                    $image = [Image]::createImageFromInputStream_1([ResourceUtil]::getInstance_0().getResourceAsStream_1($FONT_ATLAS_1024))
                    $image.setName_1($canvasStrings.FONT_ATLAS)
                    $this.fontImage = $this.preResourceImageUtil.encapsulate_1($image)
                } elseif ($openGLCapabilities.isTextureSizeValid_1(512)) {
                    $FONT_ATLAS_512 = '/font_512.png'
                    $image = [Image]::createImageFromInputStream_1([ResourceUtil]::getInstance_0().getResourceAsStream_1($FONT_ATLAS_512))
                    $image.setName_1($canvasStrings.FONT_ATLAS)
                    $this.fontImage = $this.preResourceImageUtil.encapsulate_1($image)
                } else {
                    $FONT_ATLAS_512 = '/font_512.png'
                    $image = [Image]::createImageFromInputStream_1([ResourceUtil]::getInstance_0().getResourceAsStream_1($FONT_ATLAS_512))
                    $image.setName_1($canvasStrings.FONT_ATLAS)
                    $this.fontImage = $this.preResourceImageUtil.encapsulate_1($image)
                }
                return $this.fontImage
            } else {
                return $this.fontImage
            }
        } catch {
            $jcaughtN80065 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80065, [Exception])) {
                $e = $jcaughtN80065
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.EXCEPTION, $e)
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN80065
            }
        }
        return $null
    }
    [void] saveFontAtlasAsFile_0() {
        $image = $this.getFontBitmap_3($null, $this.cellSize, [BasicColorFactory]::getInstance_0().WHITE)
        $imageLoader = [ImageLoader]::new().jinit_ImageLoader_0()
        $width = $image.getWidth_0()
        $height = $image.getHeight_0()
        $pixels = [int[]]::new([JR]::imul($width, $height))
        $image.getRGB_7($pixels, 0, $width, 0, 0, $width, $height)
        $imageData = [ImageData]::new().jinit_ImageData_4($width, $height, 32, [PaletteData]::new().jinit_PaletteData_3(0xFF0000, 0xFF00, 0xFF))
        $index = 0
        for (; ($index -lt $pixels.Length); $index++) {
            $pixels[$index] = ($pixels[$index] -band 0xFFFFFF)
        }
        $row = 0
        for (; ($row -lt $height); $row++) {
            $imageData.setPixels_5(0, $row, $width, $pixels, [JR]::imul($row, $width))
        }
        $imageData.transparentPixel = $imageData.getPixel_2(0, 0)
        $imageLoader.data = [object[]]@(,($imageData))
        $imageLoader.save_2(([CommonSeps]::getInstance_0().PERIOD + [CanvasStrings]::getInstance_0().FONT_ATLAS), [SWT]::IMAGE_PNG)
    }
    [object] getFontBitmap_3($filename, $cellSize_l, $basicColor) {
        $cellsPerRow2 = ($this.CELLS_PER_ROW * 2)
        $cellsPerRow3 = ($this.CELLS_PER_ROW * 3)
        $cellsPerRow4 = ($this.CELLS_PER_ROW * 4)
        $cellsPerRow5 = ($this.CELLS_PER_ROW * 5)
        $cellsPerRow6 = ($this.CELLS_PER_ROW * 6)
        $cellsPerRow7 = ($this.CELLS_PER_ROW * 7)
        $image = [Image]::createImage_2($this.textureSize, $this.textureSize)
        $graphics = $image.getGraphics_0()
        $graphics.setColor_1($basicColor.intValue_0())
        $biggestHeight = 0
        $bounds = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().createXY_2(0, 0), $cellSize_l, $cellSize_l)
        $x = 0
        $y = 0
        $index = 0
        for (; ($index -lt $this.size); $index++) {
            $this.characterArray[0] = $this.pattern.charAt_1($index)
            $this._characterWidth[$index] = $bounds.getMaxX_0()
            if (([JR]::i32($bounds.getMaxY_0() - $bounds.getPoint_0().getX_0()) -gt $biggestHeight)) {
                $biggestHeight = [JR]::i32($bounds.getMaxY_0() - $bounds.getPoint_0().getX_0())
            }
            $x = ((($index % $this.CELLS_PER_ROW)) * $cellSize_l)
            $x = [JR]::i32($x + (([int]$cellSize_l -shr 1)))
            $x = [JR]::i32($x - (([int]$this._characterWidth[$index] -shr 1)))
            $y = [JR]::i32(-(([int]$cellSize_l -shr 1)))
            if (($index -ge $this.CELLS_PER_ROW)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow2)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow3)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow4)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow5)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow6)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            if (($index -ge $cellsPerRow7)) {
                $y = [JR]::i32($y + $cellSize_l)
            }
            $y = [JR]::i32($y + $cellSize_l)
            $y = [JR]::i32($y - (([int]$cellSize_l -shr 2)))
            $graphics.drawChar_4($this.characterArray[0], $x, $y, 0)
        }
        return $image
        return $null
    }
    [object] getFontWidths_2($filename, $fontSize_l) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $index = 0
        for (; ($index -lt $this.size); $index++) {
            $this.characterArray[0] = $this.pattern.charAt_1($index)
            if (([JR]::eq($this.characterArray[0], 32))) {
                $this._characterWidth[$index] = ([JR]::idiv($fontSize_l, 4))
            } else {
                $shortPatternIndex = $this.shortPattern.indexOf_1($this.characterArray[0])
                $w = [JR]::i32([JR]::d2i(([JR]::f32($this.widthFloatArray[$shortPatternIndex] / 75.0))) + 19)
                $this._characterWidth[$index] = $w
                if ((([JR]::eq($this.characterArray[0], 46)) -or ([JR]::eq($this.characterArray[0], 49)))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] + 4)
                }
                if ((($this.characterArray[0] -ge 97) -and ($this.characterArray[0] -lt 107))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] - 2)
                }
                if ((($this.characterArray[0] -ge 107) -and ($this.characterArray[0] -lt 118))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] - 4)
                }
                if ((($this.characterArray[0] -ge 118) -and ($this.characterArray[0] -lt 122))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] - 8)
                }
                if (([JR]::eq($this.characterArray[0], 68))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] - 4)
                }
                if ((($this.characterArray[0] -ge 65) -and ($this.characterArray[0] -le 90))) {
                    $this._characterWidth[$index] = ($this._characterWidth[$index] - 2)
                }
            }
            $this._characterWidth[$index] = [JR]::d2i((($this._characterWidth[$index] * $this.widthScale)))
        }
        return $this._characterWidth
        return $null
    }
}


