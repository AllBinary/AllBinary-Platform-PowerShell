# Generated Code Do Not Modify
# package org.allbinary.opengles

class GLUtil : JObject {
    [object] $BYTES_PER_FLOAT = 0
    [object] $NULL_FLOAT_BUFFER = $null
    static [object] $instance = $null

    static GLUtil() {
        [GLUtil]::instance = [GLUtil]::new().jinit_GLUtil_0()
    }

    [void] initFields_GLUtil() {
        $this.BYTES_PER_FLOAT = 4
        $this.NULL_FLOAT_BUFFER = [ByteBuffer]::allocateDirect_1(0).asFloatBuffer_0()
    }

    [object] jinit_GLUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GLUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [GLUtil]::instance
        return $null
    }
    [object] makeFloatBuffer3_3($p_a, $p_b, $p_c) {
        $b = [ByteBuffer]::allocateDirect_1([JR]::imul(3, $this.BYTES_PER_FLOAT))
        $b.order_1([ByteOrder]::nativeOrder_0())
        $buffer = $b.asFloatBuffer_0()
        $buffer.put_1($p_a)
        $buffer.put_1($p_b)
        $buffer.put_1($p_c)
        $this.position_2($buffer, 0)
        return $buffer
        return $null
    }
    [object] makeFloatBuffer4_4($p_a, $p_b, $p_c, $p_d) {
        $b = [ByteBuffer]::allocateDirect_1([JR]::imul(4, $this.BYTES_PER_FLOAT))
        $b.order_1([ByteOrder]::nativeOrder_0())
        $buffer = $b.asFloatBuffer_0()
        $buffer.put_1($p_a)
        $buffer.put_1($p_b)
        $buffer.put_1($p_c)
        $buffer.put_1($p_d)
        $this.position_2($buffer, 0)
        return $buffer
        return $null
    }
    [object] makeFloatBuffer_1($byteBuffer) {
        $b = [ByteBuffer]::allocateDirect_1(($byteBuffer.limit_0() * $this.BYTES_PER_FLOAT))
        $b.order_1([ByteOrder]::nativeOrder_0())
        $buffer = $b.asFloatBuffer_0()
        $unsigned = 0
        $v = 0.0
        while ($byteBuffer.hasRemaining_0()) {
            $unsigned = (([JR]::d2i($byteBuffer.get_0())) -band 0xFF)
            $v = [JR]::f32(([JR]::f32($unsigned)) / [JR]::f32(255.0))
            $buffer.put_1($v)
        }
        $this.position_2($buffer, 0)
        return $buffer
        return $null
    }
    [object] position_2($buffer, $newPosition) {
        return $buffer.position_1($newPosition)
        return $null
    }
    [void] rotateUVs_4($uvs, $angleDegrees, $pivotU, $pivotV) {
        $angleRad = [JMath]::toRadians_1([double]($angleDegrees))
        $cosA = [JMath]::cos_1($angleRad)
        $sinA = [JMath]::sin_1($angleRad)
        $i = 0
        for (; ($i -lt $uvs.Length); $i = [JR]::i32($i + 2)) {
            $u = $uvs[$i]
            $v = $uvs[[JR]::i32($i + 1)]
            $du = [JR]::f32($u - $pivotU)
            $dv = [JR]::f32($v - $pivotV)
            $ru = [JR]::f32([JR]::f32(((([double]($du) * $cosA) - ([double]($dv) * $sinA)))) + $pivotU)
            $rv = [JR]::f32([JR]::f32(((([double]($du) * $sinA) + ([double]($dv) * $cosA)))) + $pivotV)
            $uvs[$i] = $ru
            $uvs[[JR]::i32($i + 1)] = $rv
        }
    }
}


