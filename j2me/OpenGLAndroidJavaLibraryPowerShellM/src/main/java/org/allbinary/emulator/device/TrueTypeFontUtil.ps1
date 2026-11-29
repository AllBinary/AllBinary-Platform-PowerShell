# Generated Code Do Not Modify
# package org.allbinary.emulator.device

class TrueTypeFontUtil : TrueTypeFontUtilBase {
    [object] $logUtil = $null
    [object] $preResourceImageUtil = $null
    [object] $realFontSize = 0
    [object] $fontImage = $null
    static [object] $instance = $null

    static TrueTypeFontUtil() {
        [TrueTypeFontUtil]::instance = [TrueTypeFontUtil]::new().jinit_TrueTypeFontUtil_0()
    }

    [void] initFields_TrueTypeFontUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $this.realFontSize = 18
        $this.fontImage = [OpenGLESImage]::NULL_OPENGL_IMAGE
    }
    static [object] getInstance_0() {
        return [TrueTypeFontUtil]::instance
        return $null
    }
    [object] jinit_TrueTypeFontUtil_0() {
        $this.jinit_TrueTypeFontUtilBase_1(1)
        $this.initFields_TrueTypeFontUtil()
        return $this
    }
    [void] saveFontAtlasAsFile_0() {
        try {
            $commonStrings = [CommonStrings]::getInstance_0()
            $file = [ResourceUtil]::getInstance_0().getContext_0().getFilesDir_0()
            $path = ([JR]::str($file.getAbsolutePath_0()) + [CanvasStrings]::getInstance_0().FONT_ATLAS)
            $this.logUtil.putF_3($path, $this, $commonStrings.CONSTRUCTOR)
            $fos = [FileOutputStream]::new().jinit_FileOutputStream_1($path)
            $bitmap = ($this.fontImage.openGLBitmap.getImage_0()).getBitmap_0()
            $bitmap.compress_3([Bitmap]::CompressFormat.PNG, 100, $fos)
        } catch {
            $jcaughtN82866 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82866, [Exception])) {
                $e = $jcaughtN82866
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.EXCEPTION, $e)
            } else {
                throw $jcaughtN82866
            }
        }
    }
    [object] getFontBitmapGL_4($gl, $filename, $cellSize_l, $basicColor) {
        if (([JR]::eq($this.fontImage, [OpenGLESImage]::NULL_OPENGL_IMAGE))) {
            $cellsPerRow2 = ($this.CELLS_PER_ROW * 2)
            $cellsPerRow3 = ($this.CELLS_PER_ROW * 3)
            $cellsPerRow4 = ($this.CELLS_PER_ROW * 4)
            $cellsPerRow5 = ($this.CELLS_PER_ROW * 5)
            $cellsPerRow6 = ($this.CELLS_PER_ROW * 6)
            $cellsPerRow7 = ($this.CELLS_PER_ROW * 7)
            $typeface = [Typeface]::DEFAULT
            $textureSize_l = $this.getAsTextureSize_1(($this.CELLS_PER_ROW * $cellSize_l))
            $bitmap = [Bitmap]::createBitmap_3($textureSize_l, $textureSize_l, [Bitmap]::Config.ARGB_8888)
            $canvas = [Canvas]::new().jinit_Canvas_1($bitmap)
            $paint = [Paint]::new().jinit_Paint_0()
            $paint.setTypeface_1($typeface)
            $paint.setTextSize_1([JR]::f32($this.realFontSize))
            $paint.setAlpha_1($basicColor.alpha)
            $paint.setColor_1($basicColor.intValue_0())
            $biggestHeight = 0
            $bounds = [Rect]::new().jinit_Rect_0()
            $x = 0
            $y = 0
            $index = 0
            for (; ($index -lt $this.size); $index++) {
                $this.characterArray[0] = $this.pattern.charAt_1($index)
                $paint.getTextBounds_4($this.characterArray, 0, 1, $bounds)
                $this._characterWidth[$index] = $bounds.right
                if ((($bounds.bottom - $bounds.top) -gt $biggestHeight)) {
                    $biggestHeight = ($bounds.bottom - $bounds.top)
                }
                $x = ((($index % $this.CELLS_PER_ROW)) * $cellSize_l)
                $x = [JR]::i32($x + (([int]$cellSize_l -shr 1)))
                $x = [JR]::i32($x - (([int]$this._characterWidth[$index] -shr 1)))
                $y = 0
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
                $canvas.drawText_6($this.characterArray, 0, 1, [JR]::f32([JR]::f32($x) - 3.0), [JR]::f32([JR]::f32($y) - 6.0), $paint)
            }
            $canvas.save_0()
            $image = [AndroidImmutableImage]::create_1($bitmap)
            $this.fontImage = $this.preResourceImageUtil.encapsulate_1($image)
            return $this.fontImage
        } else {
            return $this.fontImage
        }
        return $null
    }
    [object] getFontWidths_2($filename, $fontSize_l) {
        $typeface = [Typeface]::DEFAULT
        $paint = [Paint]::new().jinit_Paint_0()
        $paint.setTypeface_1($typeface)
        $paint.setTextSize_1([JR]::f32($fontSize_l))
        $paint.setARGB_4(255, 255, 255, 255)
        $bounds = [Rect]::new().jinit_Rect_0()
        $index = 0
        for (; ($index -lt $this.size); $index++) {
            $this.characterArray[0] = $this.pattern.charAt_1($index)
            $paint.getTextBounds_4($this.characterArray, 0, 1, $bounds)
            if (($index -lt $this.lastCapIndex)) {
                if (([JR]::eq($this.characterArray[0], 49))) {
                    $this._characterWidth[$index] = ($bounds.right + 3)
                } elseif (((((((([JR]::eq($this.characterArray[0], 74)) -or ([JR]::eq($this.characterArray[0], 86))) -or ([JR]::eq($this.characterArray[0], 50))) -or ([JR]::eq($this.characterArray[0], 57))) -or ([JR]::eq($this.characterArray[0], 73))) -or ([JR]::eq($this.characterArray[0], 78))) -or ([JR]::eq($this.characterArray[0], 85)))) {
                    $this._characterWidth[$index] = ($bounds.right + 1)
                } elseif ((((([JR]::eq($this.characterArray[0], 52)) -or ([JR]::eq($this.characterArray[0], 67))) -or ([JR]::eq($this.characterArray[0], 69))) -or ([JR]::eq($this.characterArray[0], 79)))) {
                    $this._characterWidth[$index] = ($bounds.right - 2)
                } elseif ((((((([JR]::eq($this.characterArray[0], 66)) -or ([JR]::eq($this.characterArray[0], 68))) -or ([JR]::eq($this.characterArray[0], 71))) -or ([JR]::eq($this.characterArray[0], 72))) -or ([JR]::eq($this.characterArray[0], 84))) -or ([JR]::eq($this.characterArray[0], 87)))) {
                    $this._characterWidth[$index] = ($bounds.right - 3)
                } elseif (((([JR]::eq($this.characterArray[0], 65)) -or ([JR]::eq($this.characterArray[0], 81))) -or ([JR]::eq($this.characterArray[0], 82)))) {
                    $this._characterWidth[$index] = ($bounds.right - 5)
                } elseif (([JR]::eq($this.characterArray[0], 77))) {
                    $this._characterWidth[$index] = ($bounds.right - 6)
                } elseif (([JR]::eq($this.characterArray[0], 109))) {
                    $this._characterWidth[$index] = ($bounds.right - 8)
                } else {
                    $this._characterWidth[$index] = $bounds.right
                }
            } else {
                if (([JR]::eq($this.characterArray[0], 32))) {
                    $this._characterWidth[$index] = ($bounds.right + 10)
                } elseif ((((((([JR]::eq($this.characterArray[0], 108)) -or ([JR]::eq($this.characterArray[0], 105))) -or ([JR]::eq($this.characterArray[0], 106))) -or ([JR]::eq($this.characterArray[0], 46))) -or ([JR]::eq($this.characterArray[0], 33))) -or ([JR]::eq($this.characterArray[0], 124)))) {
                    $this._characterWidth[$index] = ($bounds.right + 6)
                } elseif ((((([JR]::eq($this.characterArray[0], 102)) -or ([JR]::eq($this.characterArray[0], 116))) -or ([JR]::eq($this.characterArray[0], 117))) -or ([JR]::eq($this.characterArray[0], 118)))) {
                    $this._characterWidth[$index] = ($bounds.right + 1)
                } elseif (([JR]::eq($this.characterArray[0], 114))) {
                    $this._characterWidth[$index] = ($bounds.right + 2)
                } elseif ((((([JR]::eq($this.characterArray[0], 97)) -or ([JR]::eq($this.characterArray[0], 98))) -or ([JR]::eq($this.characterArray[0], 103))) -or ([JR]::eq($this.characterArray[0], 117)))) {
                    $this._characterWidth[$index] = ($bounds.right - 1)
                } elseif ((([JR]::eq($this.characterArray[0], 111)) -or ([JR]::eq($this.characterArray[0], 101)))) {
                    $this._characterWidth[$index] = ($bounds.right - 2)
                } elseif (([JR]::eq($this.characterArray[0], 109))) {
                    $this._characterWidth[$index] = ($bounds.right - 7)
                } else {
                    $this._characterWidth[$index] = $bounds.right
                }
            }
        }
        $this._characterWidth[0] = [JR]::i32((([int]$fontSize_l -shr 1)) - 2)
        return $this._characterWidth
        return $null
    }
}


