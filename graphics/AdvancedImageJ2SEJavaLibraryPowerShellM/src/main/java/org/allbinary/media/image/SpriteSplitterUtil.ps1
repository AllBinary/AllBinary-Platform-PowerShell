# Generated Code Do Not Modify
# package org.allbinary.media.image

class SpriteSplitterUtil : JObject {
    [object] $logUtil = $null
    [object] $commonSeps = $null
    [object] $commonStrings = $null
    [object] $ANIMATIONS_LABELS = $null
    [object] $DIRECTIONAL_ANIMATIONS = $null
    [object] $HORIZONTAL_ANIMATIONS = $null
    [object] $HORIZONTAL_SPRITE = $null
    [object] $ROW_NAME = $null
    [object] $_ROW = $null
    static [object] $instance = $null

    static SpriteSplitterUtil() {
        [SpriteSplitterUtil]::instance = [SpriteSplitterUtil]::new().jinit_SpriteSplitterUtil_0()
    }

    [void] initFields_SpriteSplitterUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.ANIMATIONS_LABELS = [object[]]@('Row Total:', 'Column Total:', 'Column Total:', 'Row Total:', 'Column Total:', 'Row Total:')
        $this.DIRECTIONAL_ANIMATIONS = 'Directional DLRU'
        $this.HORIZONTAL_ANIMATIONS = 'Horizontal Animations'
        $this.HORIZONTAL_SPRITE = 'Horizontal A=R=Y F=C=X'
        $this.ROW_NAME = [object[]]@('idle', 'walk', 'attack', 'defeat')
        $this._ROW = '_row'
    }

    [object] jinit_SpriteSplitterUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpriteSplitterUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [SpriteSplitterUtil]::instance
        return $null
    }
    [void] process_9($imageProcessorInput, $totalFrames, $totalAnimations, $widthReduction, $heightReduction, $increaseWidth, $increaseHeight, $spriteType, $visitor) {
        $bufferedImage = $null
        $generatedBufferedImageArray = $null
        $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
        $index = 0
        for (; ($index -lt $bufferedImageArray.Length); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $this.logUtil.putF_3($spriteType, $this, $this.commonStrings.RUN)
            if (([JR]::eq($spriteType, $this.HORIZONTAL_SPRITE))) {
                $cellHeight = [JR]::div($bufferedImage.getHeight_0(), $totalAnimations)
                $cellWidth = [JR]::div($bufferedImage.getWidth_0(), $totalFrames)
                $columns = $totalFrames
                $rows = $totalAnimations
                $generatedBufferedImageArray = [JR]::newArray2('object', $rows, $columns)
                $this.logUtil.putF_3(((('Processing Individual Cells columns: ' + [JR]::str($columns)) + ' rows: ') + [JR]::str($rows)), $this, $this.commonStrings.RUN)
                $this.logUtil.putF_3(((('Processing Individual Cells cellHeight: ' + [JR]::str($cellHeight)) + ' cellWidth: ') + [JR]::str($cellWidth)), $this, $this.commonStrings.RUN)
                $imageUtil = [ImageUtil]::getInstance_0()
                $nameEnding = $null
                $x = 0
                $y = 0
                $index2 = 0
                for (; ($index2 -lt $rows); $index2++) {
                    $y = [JR]::imul($cellHeight, $index2)
                    $index3 = 0
                    for (; ($index3 -lt $columns); $index3++) {
                        $x = [JR]::imul($cellWidth, $index3)
                        $generatedBufferedImageArray[$index2][$index3] = $bufferedImage.getSubimage_4([JR]::i32($x + $widthReduction), [JR]::i32($y + $heightReduction), [JR]::i32($cellWidth - ([JR]::imul($widthReduction, 2))), [JR]::i32($cellHeight - ([JR]::imul($heightReduction, 2))))
                        if ((($increaseWidth -ne 0) -or ($increaseHeight -ne 0))) {
                            $generatedBufferedImageArray[$index2][$index3] = $imageUtil.createBufferedImageAllowTranslate_5($generatedBufferedImageArray[$index2][$index3], [JR]::i32($cellWidth + $increaseWidth), [JR]::i32($cellHeight + $increaseHeight), $false, $true)
                        }
                        $nameEnding = [StringMaker]::new().jinit_StringMaker_0().appendint_1($index2).append_1($this.commonSeps.UNDERSCORE).appendint_1($index3).toString_0()
                        $visitor.visit_3($generatedBufferedImageArray[$index2][$index3], $nameEnding, $index)
                    }
                }
                $this.logUtil.putF_3('Processing Rows from Cells', $this, $this.commonStrings.RUN)
                $imageUnifierProperties = [ImageUnifierProperties]::new().jinit_ImageUnifierProperties_0()
                $imageUnifierProperties.setRows_1([JInteger]::valueOf_1(1))
                $imageUnifierProperties.setColumns_1([JInteger]::valueOf_1($columns))
                $imageUnifierCell = [ImageUnifierCell]::new().jinit_ImageUnifierCell_2([JInteger]::valueOf_1([JR]::i32($cellWidth - ([JR]::imul(2, $widthReduction)))), [JInteger]::valueOf_1([JR]::i32($cellHeight - ([JR]::imul(2, $heightReduction)))))
                $imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell)
                $index2 = 0
                for (; ($index2 -lt $rows); $index2++) {
                    $y = [JR]::imul($cellHeight, $index2)
                    $tempBufferedImageArray = [object[]]::new($columns)
                    $index3 = 0
                    for (; ($index3 -lt $columns); $index3++) {
                        $tempBufferedImageArray[$index3] = $generatedBufferedImageArray[$index2][$index3]
                        $nameEnding = [StringMaker]::new().jinit_StringMaker_0().appendint_1($index2).append_1($this.commonSeps.UNDERSCORE).appendint_1(1).append_1($this._ROW).toString_0()
                    }
                    $generatedBufferedImage = [ImageUnifierUtil]::getInstance_0().getImage_2($tempBufferedImageArray, $imageUnifierProperties)
                    $visitor.visit_3($generatedBufferedImage, $nameEnding, $index)
                }
            } elseif (([JR]::eq($spriteType, $this.HORIZONTAL_ANIMATIONS))) {
            } elseif (([JR]::eq($spriteType, $this.DIRECTIONAL_ANIMATIONS))) {
                $totalFrames2 = 4
                $cellHeight = [JR]::div($bufferedImage.getHeight_0(), $totalFrames2)
                $cellWidth = [JR]::div($bufferedImage.getWidth_0(), $totalAnimations)
                $columns = $totalAnimations
                $rows = $totalFrames2
                $generatedBufferedImageArray = [JR]::newArray2('object', $rows, $columns)
                $this.logUtil.putF_3('Processing Individual Cells for each Direction', $this, $this.commonStrings.RUN)
                $nameEnding = $null
                $x = 0
                $y = 0
                $index2 = 0
                for (; ($index2 -lt $rows); $index2++) {
                    $y = [JR]::imul($cellHeight, $index2)
                    $index3 = 0
                    for (; ($index3 -lt $columns); $index3++) {
                        $x = [JR]::imul($cellWidth, $index3)
                        $generatedBufferedImageArray[$index2][$index3] = $bufferedImage.getSubimage_4([JR]::i32($x + $widthReduction), [JR]::i32($y + $heightReduction), [JR]::i32($cellWidth - ([JR]::imul($widthReduction, 2))), [JR]::i32($cellHeight - ([JR]::imul($heightReduction, 2))))
                        if ((($increaseWidth -ne 0) -or ($increaseHeight -ne 0))) {
                            $generatedBufferedImageArray[$index2][$index3] = [ImageUtil]::getInstance_0().createBufferedImageAllowTranslate_5($generatedBufferedImageArray[$index2][$index3], [JR]::i32($cellWidth + $increaseWidth), [JR]::i32($cellHeight + $increaseHeight), $false, $true)
                        }
                        $nameEnding = [StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.DIRECTION_NAME[$index2]).append_1($this.commonSeps.UNDERSCORE).appendint_1($index3).toString_0()
                        $visitor.visit_3($generatedBufferedImageArray[$index2][$index3], $nameEnding, $index)
                    }
                }
                $imageUnifierProperties = [ImageUnifierProperties]::new().jinit_ImageUnifierProperties_0()
                $imageUnifierProperties.setRows_1([JInteger]::valueOf_1(1))
                $imageUnifierProperties.setColumns_1([JInteger]::valueOf_1($columns))
                $imageUnifierCell = [ImageUnifierCell]::new().jinit_ImageUnifierCell_2(([JInteger]::valueOf_1([JR]::i32($cellWidth - ([JR]::imul(2, $widthReduction)))) + $increaseWidth), [JInteger]::valueOf_1([JR]::i32([JR]::i32($cellHeight - ([JR]::imul(2, $heightReduction))) + $increaseHeight)))
                $imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell)
                $this.logUtil.putF_3('Processing Rows from Cells for each Direction', $this, $this.commonStrings.RUN)
                $index2 = 0
                for (; ($index2 -lt $rows); $index2++) {
                    $y = [JR]::imul($cellHeight, $index2)
                    $tempBufferedImageArray = [object[]]::new($columns)
                    $index3 = 0
                    for (; ($index3 -lt $columns); $index3++) {
                        $tempBufferedImageArray[$index3] = $generatedBufferedImageArray[$index2][$index3]
                        $nameEnding = [StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.DIRECTION_NAME[$index2]).append_1($this.commonSeps.UNDERSCORE).appendint_1(1).append_1($this._ROW).toString_0()
                    }
                    $generatedBufferedImage = [ImageUnifierUtil]::getInstance_0().getImage_2($tempBufferedImageArray, $imageUnifierProperties)
                    $visitor.visit_3($generatedBufferedImage, $nameEnding, $index)
                }
            }
        }
    }
}


