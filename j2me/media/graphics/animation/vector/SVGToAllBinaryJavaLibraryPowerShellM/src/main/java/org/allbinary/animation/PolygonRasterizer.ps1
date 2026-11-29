# Generated Code Do Not Modify
# package org.allbinary.animation

class PolygonRasterizer : JObject {
    static [object] $instance = $null

    static PolygonRasterizer() {
        [PolygonRasterizer]::instance = [PolygonRasterizer]::new().jinit_PolygonRasterizer_0()
    }

    [void] initFields_PolygonRasterizer() {
    }

    [object] jinit_PolygonRasterizer_0() {
        $this.jinit_JObject_0()
        $this.initFields_PolygonRasterizer()
        return $this
    }
    static [object] getInstance_0() {
        return [PolygonRasterizer]::instance
        return $null
    }
    [object] getPixelBuffer_6($svgPath, $pathX, $pathY, $pixelBuffer, $width, $height) {
        $pointCount = [PathParser]::parsePath_4($svgPath, $pathX, $pathY, $pathX.Length)
        $i = 0
        for (; ($i -lt $pixelBuffer.Length); $i++) {
            $pixelBuffer[$i] = 0xFFFFFFFF
        }
        [PolygonRasterizer]::getInstance_0().fillPolygon_7($pathX, $pathY, $pointCount, $pixelBuffer, $width, $height, 0xFFFF00FF)
        return $pixelBuffer
        return $null
    }
    [void] fillPolygon_7($polyX, $polyY, $numPoints, $buffer, $width, $height, $colorRGB) {
        if (($numPoints -lt 3)) {
            return
        }
        $fixedPoint = [FixedPoint]::getInstance_0()
        $x = [int[]]::new($numPoints)
        $y = [int[]]::new($numPoints)
        $minY = $height
        $maxY = 0
        $i = 0
        for (; ($i -lt $numPoints); $i++) {
            $x[$i] = $fixedPoint.toInt_1($polyX[$i])
            $y[$i] = $fixedPoint.toInt_1($polyY[$i])
            if (($y[$i] -lt $minY)) {
                $minY = $y[$i]
            }
            if (($y[$i] -gt $maxY)) {
                $maxY = $y[$i]
            }
        }
        if (($minY -lt 0)) {
            $minY = 0
        }
        if (($maxY -ge $height)) {
            $maxY = [JR]::i32($height - 1)
        }
        $scanlineX = [int[]]::new($numPoints)
        $scanY = $minY
        for (; ($scanY -le $maxY); $scanY++) {
            $intersectCount = 0
            $i = 0
            for (; ($i -lt $numPoints); $i++) {
                $next = (([JR]::i32($i + 1)) % $numPoints)
                $x1 = $x[$i]
                $y1 = $y[$i]
                $x2 = $x[$next]
                $y2 = $y[$next]
                if ((((($y1 -lt $scanY) -and ($y2 -ge $scanY))) -or ((($y2 -lt $scanY) -and ($y1 -ge $scanY))))) {
                    if (($y2 -ne $y1)) {
                        $interX = [JR]::i32($x1 + [JR]::idiv([JR]::imul(([JR]::i32($scanY - $y1)), ([JR]::i32($x2 - $x1))), ([JR]::i32($y2 - $y1))))
                        $scanlineX[($intersectCount++)] = $interX
                    }
                }
            }
            $i = 0
            for (; ($i -lt [JR]::i32($intersectCount - 1)); $i++) {
                $j = [JR]::i32($i + 1)
                for (; ($j -lt $intersectCount); $j++) {
                    if (($scanlineX[$i] -gt $scanlineX[$j])) {
                        $temp = $scanlineX[$i]
                        $scanlineX[$i] = $scanlineX[$j]
                        $scanlineX[$j] = $temp
                    }
                }
            }
            $i = 0
            for (; ($i -lt $intersectCount); $i = [JR]::i32($i + 2)) {
                if (([JR]::i32($i + 1) -ge $intersectCount)) {
                    break
                }
                $startX = $scanlineX[$i]
                $endX = $scanlineX[[JR]::i32($i + 1)]
                if (($startX -lt 0)) {
                    $startX = 0
                }
                if (($endX -ge $width)) {
                    $endX = [JR]::i32($width - 1)
                }
                $rowOffset = [JR]::imul($scanY, $width)
                $pixelX = $startX
                for (; ($pixelX -le $endX); $pixelX++) {
                    $buffer[[JR]::i32($rowOffset + $pixelX)] = $colorRGB
                }
            }
        }
    }
    [void] main_1($args_) {
        $width = 100
        $height = 100
        $pathX = [int[]]::new(200)
        $pathY = [int[]]::new(200)
        $pixelBuffer = [int[]]::new([JR]::imul($width, $height))
        $svgPath = 'M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z'
        [PolygonRasterizer]::getInstance_0().getPixelBuffer_6($svgPath, $pathX, $pathY, $pixelBuffer, $width, $height)
    }
}


