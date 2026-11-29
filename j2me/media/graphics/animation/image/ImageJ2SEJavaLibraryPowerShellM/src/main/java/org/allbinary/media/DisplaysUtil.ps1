# Generated Code Do Not Modify
# package org.allbinary.media

class DisplaysUtil : JObject {
    static [object] $instance = $null

    static DisplaysUtil() {
        [DisplaysUtil]::instance = [DisplaysUtil]::new().jinit_DisplaysUtil_0()
    }

    [void] initFields_DisplaysUtil() {
    }

    [object] jinit_DisplaysUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DisplaysUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [DisplaysUtil]::instance
        return $null
    }
    [object] getPrimaryScreenSize_0() {
        $dimension = [Toolkit]::getDefaultToolkit_0().getScreenSize_0()
        return [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, $dimension.width, $dimension.height)
        return $null
    }
    [object] getScreenSizesAsRectangleArray_0() {
        $graphicsEnvironment = [GraphicsEnvironment]::getLocalGraphicsEnvironment_0()
        $graphicsDeviceArray = $graphicsEnvironment.getScreenDevices_0()
        $graphicsDevice = $null
        $displayMode = $null
        $rectangle = $null
        $size = $graphicsDeviceArray.Length
        $rectangleArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphicsDevice = $graphicsDeviceArray[$index]
            $displayMode = $graphicsDevice.getDisplayMode_0()
            $rectangle = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, $displayMode.getWidth_0(), $displayMode.getHeight_0())
            $rectangleArray[$index] = $rectangle
        }
        return $rectangleArray
        return $null
    }
}


