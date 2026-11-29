# Generated Code Do Not Modify
# package org.allbinary.media.image

class BufferedImageUtil2 : JObject {
    [object] $imageUtil = $null
    static [object] $instance = $null

    static BufferedImageUtil2() {
        [BufferedImageUtil2]::instance = [BufferedImageUtil2]::new().jinit_BufferedImageUtil2_0()
    }

    [void] initFields_BufferedImageUtil2() {
        $this.imageUtil = [ImageUtil]::getInstance_0()
    }

    [object] jinit_BufferedImageUtil2_0() {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImageUtil2()
        return $this
    }
    static [object] getInstance_0() {
        return [BufferedImageUtil2]::instance
        return $null
    }
    [object] createSpriteImage_1($bufferedImageArray) {
        $columns = $bufferedImageArray.Length
        $max = $columns
        $rows = 0
        if (($bufferedImageArray.Length -lt $columns)) {
            $columns = $bufferedImageArray.Length
        }
        $rows = ([JR]::idiv($bufferedImageArray.Length, $columns))
        if ((($bufferedImageArray.Length % $columns) -ne 0)) {
            $rows++
        }
        $bufferedImage = $this.imageUtil.create_2(($bufferedImageArray[0].getWidth_1($null) * $columns), ($bufferedImageArray[0].getHeight_1($null) * $rows))
        $g = $bufferedImage.createGraphics_0()
        $columnIndex = 0
        $rowIndex = 0
        $index = 0
        for (; ($index -lt $bufferedImageArray.Length); $index++) {
            if ((([JR]::idiv($index, $max) -ne 0) -and (($index % $max) -eq 0))) {
                $rowIndex++
                $columnIndex = 0
            }
            $g.drawImage_6($bufferedImageArray[$index], ($bufferedImageArray[$index].getWidth_1($null) * $columnIndex), ($bufferedImageArray[$index].getHeight_1($null) * $rowIndex), $bufferedImageArray[$index].getWidth_1($null), $bufferedImageArray[$index].getHeight_1($null), $null)
            $columnIndex++
        }
        $g.dispose_0()
        return $bufferedImage
        return $null
    }
}


