# Generated Code Do Not Modify
# package org.allbinary.animation

class PathParser : JObject {

    [void] initFields_PathParser() {
    }

    [object] jinit_PathParser_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathParser()
        return $this
    }
    static [object] tokenize_1($d) {
        $tokens = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $sb = [StringBuffer]::new().jinit_StringBuffer_0()
        $i = 0
        for (; ($i -lt $d.length_0()); $i++) {
            $c = $d.charAt_1($i)
            if (((((($c -eq 32) -or ($c -eq 44)) -or ($c -eq 9)) -or ($c -eq 10)) -or ($c -eq 13))) {
                if (($sb.length_0() -gt 0)) {
                    $tokens.add_1($sb.toString_0())
                    $sb.setLength_1(0)
                }
            } elseif ((((((((((($c -eq 77) -or ($c -eq 109)) -or ($c -eq 76)) -or ($c -eq 108)) -or ($c -eq 86)) -or ($c -eq 118)) -or ($c -eq 67)) -or ($c -eq 99)) -or ($c -eq 90)) -or ($c -eq 122))) {
                if (($sb.length_0() -gt 0)) {
                    $tokens.add_1($sb.toString_0())
                    $sb.setLength_1(0)
                }
                $tokens.add_1([JString]::valueOf_1($c))
            } else {
                $sb.append_1($c)
            }
        }
        if (($sb.length_0() -gt 0)) {
            $tokens.add_1($sb.toString_0())
        }
        $res = [object[]]::new($tokens.size_0())
        $tokens.toArrayType_1($res)
        return $res
        return $null
    }
    static [object] parsePath_4($d, $outX, $outY, $maxPoints) {
        $tokens = [PathParser]::tokenize_1($d)
        $count = [int[]]@(0)
        $fixedPoint = [FixedPoint]::getInstance_0()
        $curX = 0
        $curY = 0
        $startX = 0
        $startY = 0
        $idx = 0
        while (($idx -lt $tokens.Length)) {
            $tok = $tokens[($idx++)]
            $cmd = $tok.charAt_1(0)
            if ((($cmd -eq 77) -or ($cmd -eq 109))) {
                $x = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $y = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                if (($cmd -eq 109)) {
                    $x = [JR]::i32($x + $curX)
                    $y = [JR]::i32($y + $curY)
                }
                $curX = $x
                $curY = $y
                $startX = $x
                $startY = $y
                $outX[$count[0]] = $curX
                $outY[$count[0]] = $curY
                $count[0]++
            } elseif ((($cmd -eq 76) -or ($cmd -eq 108))) {
                $x = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $y = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                if (($cmd -eq 108)) {
                    $x = [JR]::i32($x + $curX)
                    $y = [JR]::i32($y + $curY)
                }
                $curX = $x
                $curY = $y
                $outX[$count[0]] = $curX
                $outY[$count[0]] = $curY
                $count[0]++
            } elseif ((($cmd -eq 86) -or ($cmd -eq 118))) {
                $y = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                if (($cmd -eq 118)) {
                    $y = [JR]::i32($y + $curY)
                }
                $curY = $y
                $outX[$count[0]] = $curX
                $outY[$count[0]] = $curY
                $count[0]++
            } elseif ((($cmd -eq 67) -or ($cmd -eq 99))) {
                $x1 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $y1 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $x2 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $y2 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $x3 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                $y3 = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                if (($cmd -eq 99)) {
                    $x1 = [JR]::i32($x1 + $curX)
                    $y1 = [JR]::i32($y1 + $curY)
                    $x2 = [JR]::i32($x2 + $curX)
                    $y2 = [JR]::i32($y2 + $curY)
                    $x3 = [JR]::i32($x3 + $curX)
                    $y3 = [JR]::i32($y3 + $curY)
                }
                [PGUtil]::getInstance_0().flattenCubicBezier_12($curX, $curY, $x1, $y1, $x2, $y2, $x3, $y3, $outX, $outY, $count, $maxPoints)
                $curX = $x3
                $curY = $y3
            } elseif ((($cmd -eq 90) -or ($cmd -eq 122))) {
                $curX = $startX
                $curY = $startY
                $outX[$count[0]] = $curX
                $outY[$count[0]] = $curY
                $count[0]++
            }
            while ((($idx -lt $tokens.Length) -and (-not [PathParser]::isCommand_1($tokens[$idx])))) {
                if ((((($cmd -eq 77) -or ($cmd -eq 109)) -or ($cmd -eq 76)) -or ($cmd -eq 108))) {
                    $x = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                    $y = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                    if ((($cmd -eq 109) -or ($cmd -eq 108))) {
                        $x = [JR]::i32($x + $curX)
                        $y = [JR]::i32($y + $curY)
                    }
                    $curX = $x
                    $curY = $y
                    $outX[$count[0]] = $curX
                    $outY[$count[0]] = $curY
                    $count[0]++
                } elseif ((($cmd -eq 86) -or ($cmd -eq 118))) {
                    $y = $fixedPoint.toFixed_1([JDouble]::parseDouble_1($tokens[($idx++)]))
                    if (($cmd -eq 118)) {
                        $y = [JR]::i32($y + $curY)
                    }
                    $curY = $y
                    $outX[$count[0]] = $curX
                    $outY[$count[0]] = $curY
                    $count[0]++
                }
            }
        }
        return $count[0]
        return $null
    }
    static [object] isCommand_1($tok) {
        $c = $tok.charAt_1(0)
        return ('MmLlVvCcZz'.indexOf_1($c) -ge 0)
        return $null
    }
}


