# Generated Code Do Not Modify
# package org.allbinary.animation

class SVGAsJSONSimpleLoader : JObject {
    [object] $graphicsStrings = $null
    [object] $shapeTypeFactory = $null
    [object] $KEY_SVG = $null
    [object] $KEY_X1 = $null
    [object] $KEY_Y1 = $null
    [object] $KEY_X2 = $null
    [object] $KEY_Y2 = $null
    [object] $KEY_CX = $null
    [object] $KEY_CY = $null
    [object] $KEY_R = $null
    [object] $KEY_X = $null
    [object] $KEY_Y = $null
    [object] $ERROR_PARSE_SVG_JSON = $null
    [object] $ERROR_MISSING_KEY_PREFIX = $null
    [object] $ERROR_INVALID_NUMBER_PREFIX = $null
    [object] $ERROR_EXPECTED_OBJECT_PREFIX = $null
    [object] $EMPTY_POINTS = $null
    [object] $SHAPE_SEPARATOR = $null
    [object] $CIRCLE_SEGMENTS = 0
    static [object] $instance = $null

    static SVGAsJSONSimpleLoader() {
        [SVGAsJSONSimpleLoader]::instance = [SVGAsJSONSimpleLoader]::new().jinit_SVGAsJSONSimpleLoader_0()
    }

    [void] initFields_SVGAsJSONSimpleLoader() {
        $this.graphicsStrings = [GraphicsStrings]::getInstance_0()
        $this.shapeTypeFactory = [ShapeTypeFactory]::getInstance_0()
        $this.KEY_SVG = 'svg'
        $this.KEY_X1 = 'x1'
        $this.KEY_Y1 = 'y1'
        $this.KEY_X2 = 'x2'
        $this.KEY_Y2 = 'y2'
        $this.KEY_CX = 'cx'
        $this.KEY_CY = 'cy'
        $this.KEY_R = 'r'
        $this.KEY_X = [PositionStrings]::getInstance_0().X
        $this.KEY_Y = [PositionStrings]::getInstance_0().Y
        $this.ERROR_PARSE_SVG_JSON = 'Unable to parse SVG JSON'
        $this.ERROR_MISSING_KEY_PREFIX = 'Missing key: '
        $this.ERROR_INVALID_NUMBER_PREFIX = 'Invalid number for key: '
        $this.ERROR_EXPECTED_OBJECT_PREFIX = 'Expected object for: '
        $this.EMPTY_POINTS = [PrimitiveIntUtil]::getTwoDimensionalArrayInstance_0()
        $this.SHAPE_SEPARATOR = [int[]]@(1000, 1000)
        $this.CIRCLE_SEGMENTS = 16
    }

    [object] jinit_SVGAsJSONSimpleLoader_0() {
        $this.jinit_JObject_0()
        $this.initFields_SVGAsJSONSimpleLoader()
        return $this
    }
    static [object] getInstance_0() {
        return [SVGAsJSONSimpleLoader]::instance
        return $null
    }
    [object] load_1($svgAsJson) {
        if (([JR]::isNull($svgAsJson))) {
            return $this.EMPTY_POINTS
        }
        try {
            $root = [JSONObject]::new().jinit_JSONObject_1($svgAsJson)
            $svgValue = $root.opt_1($this.KEY_SVG)
            $svg = $(if (([JR]::isNull($svgValue))) { ,($root) } else { ,($this.asObject_2($svgValue, $this.KEY_SVG)) })
            $pointVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $objectArray = $svg.keysAsArray_0()
            $size = $objectArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $objectArray[$index]
                $value = $svg.opt_1($key)
                if ($this.shapeTypeFactory.KEY_LINE.equals_1($key)) {
                    $this.addShapes_3($pointVector, $value, $this.shapeTypeFactory.LINE)
                } elseif ($this.shapeTypeFactory.equals_1($key)) {
                    $this.addShapes_3($pointVector, $value, $this.shapeTypeFactory.CIRCLE)
                } elseif (($this.shapeTypeFactory.KEY_RECT.equals_1($key) -or $this.shapeTypeFactory.KEY_RECTANGLE.equals_1($key))) {
                    $this.addShapes_3($pointVector, $value, $this.shapeTypeFactory.RECTANGLE)
                }
            }
            return $this.toPoints_1($pointVector)
        } catch {
            $jcaughtN70154 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70154, [JSONException])) {
                $e = $jcaughtN70154
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_2($this.ERROR_PARSE_SVG_JSON, $e))
            } else {
                throw $jcaughtN70154
            }
        }
        return $null
    }
    [void] addShapes_3($pointVector, $value, $shapeType) {
        if ([JR]::instanceOf($value, [JSONArray])) {
            $array = $value
            $size = $array.length_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $this.addShape_3($pointVector, $array.opt_1($index), $shapeType)
            }
        } else {
            $this.addShape_3($pointVector, $value, $shapeType)
        }
    }
    [void] addShape_3($pointVector, $value, $shapeType) {
        $shape = $this.asObject_2($value, $shapeType.getName_0())
        if (([JR]::eq($shapeType, $this.shapeTypeFactory.LINE))) {
            $this.addLine_2($pointVector, $shape)
        } elseif (([JR]::eq($shapeType, $this.shapeTypeFactory.CIRCLE))) {
            $this.addCircle_2($pointVector, $shape)
        } else {
            $this.addRectangle_2($pointVector, $shape)
        }
    }
    [void] addLine_2($pointVector, $line) {
        $this.addPoint_3($pointVector, $this.readInt_2($line, $this.KEY_X1), $this.readInt_2($line, $this.KEY_Y1))
        $this.addPoint_3($pointVector, $this.readInt_2($line, $this.KEY_X2), $this.readInt_2($line, $this.KEY_Y2))
        $this.addSeparator_1($pointVector)
    }
    [void] addCircle_2($pointVector, $circle) {
        $cx = $this.readInt_2($circle, $this.KEY_CX)
        $cy = $this.readInt_2($circle, $this.KEY_CY)
        $radius = $this.readInt_2($circle, $this.KEY_R)
        $index = 0
        for (; ($index -le $this.CIRCLE_SEGMENTS); $index++) {
            $angle = (((([JMath]::PI * 2.0) * [double]($index))) / [double]($this.CIRCLE_SEGMENTS))
            $x = [JR]::d2i([JMath]::round_1(([double]($cx) + (([JMath]::cos_1($angle) * [double]($radius))))))
            $y = [JR]::d2i([JMath]::round_1(([double]($cy) + (([JMath]::sin_1($angle) * [double]($radius))))))
            $this.addPoint_3($pointVector, $x, $y)
        }
        $this.addSeparator_1($pointVector)
    }
    [void] addRectangle_2($pointVector, $rectangle) {
        $x = $this.readInt_3($rectangle, $this.KEY_X, 0)
        $y = $this.readInt_3($rectangle, $this.KEY_Y, 0)
        $width = $this.readInt_2($rectangle, $this.graphicsStrings.WIDTH)
        $height = $this.readInt_2($rectangle, $this.graphicsStrings.HEIGHT)
        $this.addPoint_3($pointVector, $x, $y)
        $this.addPoint_3($pointVector, [JR]::i32($x + $width), $y)
        $this.addPoint_3($pointVector, [JR]::i32($x + $width), [JR]::i32($y + $height))
        $this.addPoint_3($pointVector, $x, [JR]::i32($y + $height))
        $this.addPoint_3($pointVector, $x, $y)
        $this.addSeparator_1($pointVector)
    }
    [void] addPoint_3($pointVector, $x, $y) {
        $pointVector.add_1([int[]]@($x, $y))
    }
    [void] addSeparator_1($pointVector) {
        $pointVector.add_1([int[]]@($this.SHAPE_SEPARATOR[0], $this.SHAPE_SEPARATOR[1]))
    }
    [object] readInt_2($anyType, $key) {
        $value = $anyType.get_1($key)
        if (([JR]::isNull($value))) {
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_1(($this.ERROR_MISSING_KEY_PREFIX + $key)))
        }
        return $this.toInt_2($value, $key)
        return $null
    }
    [object] readInt_3($anyType, $key, $defaultValue) {
        try {
            if ($anyType.has_1($key)) {
                $value = $anyType.get_1($key)
                return $this.toInt_2($value, $key)
            }
        } catch {
            $jcaughtN74217 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74217, [Exception])) {
                $e = $jcaughtN74217
            $e.printStackTrace_0()
            } else {
                throw $jcaughtN74217
            }
        }
        return $defaultValue
        return $null
    }
    [object] toInt_2($value, $key) {
        if ([JR]::instanceOf($value, [JNumber])) {
            return [JR]::d2i([JMath]::round_1(($value).doubleValue_0()))
        }
        if ([JR]::instanceOf($value, [JString])) {
            return [JR]::d2i([JMath]::round_1([JDouble]::parseDouble_1($value)))
        }
        throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_1(($this.ERROR_INVALID_NUMBER_PREFIX + $key)))
        return $null
    }
    [object] asObject_2($value, $name) {
        if ([JR]::instanceOf($value, [JSONObject])) {
            return $value
        }
        throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_1(($this.ERROR_EXPECTED_OBJECT_PREFIX + $name)))
        return $null
    }
    [object] toPoints_1($pointVector) {
        if (($pointVector.size_0() -eq 0)) {
            return $this.EMPTY_POINTS
        }
        $points = [JR]::newArray2('int', $pointVector.size_0(), 2)
        $index = 0
        for (; ($index -lt $pointVector.size_0()); $index++) {
            $point = $pointVector.get_1($index)
            $points[$index] = $point
        }
        return $points
        return $null
    }
    static [void] main_1($args_) {
        $svgAsJson = ((((((((("{`"svg`": {`n" + "    `"rect`": {`n") + "        `"width`": 20,`n") + "        `"fill`": `"#008c00`",`n") + "        `"height`": 20`n") + "    },`n") + "    `"xmlns`": `"http://www.w3.org/2000/svg`",`n") + "    `"width`": 20,`n") + "    `"height`": 20`n") + "}}`n")
        $points = [SVGAsJSONSimpleLoader]::getInstance_0().load_1($svgAsJson)
        $stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
        $size = $points.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $size2 = $points[$index].Length
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $stringBuilder.appendint_1([JR]::d2i($points[$index][$index2]))
                $stringBuilder.append_1([CommonSeps]::getInstance_0().COMMA)
            }
        }
        [JSystem]::out.println_1($stringBuilder.toString_0())
    }
}


