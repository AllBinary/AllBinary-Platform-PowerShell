# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageUnifierUtil : JObject {
    [object] $logUtil = $null
    [object] $imageUtil = $null
    static [object] $instance = $null

    static ImageUnifierUtil() {
        [ImageUnifierUtil]::instance = [ImageUnifierUtil]::new().jinit_ImageUnifierUtil_0()
    }

    [void] initFields_ImageUnifierUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageUtil = [ImageUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageUnifierUtil]::instance
        return $null
    }
    [object] jinit_ImageUnifierUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageUnifierUtil()
        return $this
    }
    [object] getDefaultConfiguration_0() {
        $ge = [GraphicsEnvironment]::getLocalGraphicsEnvironment_0()
        $gd = $ge.getDefaultScreenDevice_0()
        return $gd.getDefaultConfiguration_0()
        return $null
    }
    [object] getImage_2($bufferedImageArray, $imageUnifierProperties) {
        $newBufferedImage = $this.imageUtil.create_2($imageUnifierProperties.getWidth_0(), $imageUnifierProperties.getHeight_0())
        $commonLabels = [CommonLabels]::getInstance_0()
        $this.logUtil.putF_3((((('Setting Image - ' + $commonLabels.WIDTH_LABEL) + [JR]::str($newBufferedImage.getWidth_0())) + $commonLabels.HEIGHT_LABEL) + [JR]::str($newBufferedImage.getHeight_0())), $this, 'getImage')
        $g = $newBufferedImage.createGraphics_0()
        $columnIndex = 0
        $rowIndex = 0
        $index = 0
        for (; ($index -lt $bufferedImageArray.Length); $index++) {
            $x = [JR]::imul($imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0(), ($columnIndex++))
            $y = [JR]::imul($imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0(), $rowIndex)
            $this.logUtil.putF_3(((((('Adding Image: ' + [JR]::str($index)) + ' x: ') + [JR]::str($x)) + ' y: ') + [JR]::str($y)), $this, 'getImage')
            $g.drawImage_6($bufferedImageArray[$index], $x, $y, $imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0(), $imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0(), $null)
            $totalColumnsMinusOne = ([JR]::i32($imageUnifierProperties.getColumns_0().intValue_0() - 1))
            if (($columnIndex -gt $totalColumnsMinusOne)) {
                $rowIndex++
                $columnIndex = 0
            }
        }
        $g.dispose_0()
        return $newBufferedImage
        return $null
    }
}


