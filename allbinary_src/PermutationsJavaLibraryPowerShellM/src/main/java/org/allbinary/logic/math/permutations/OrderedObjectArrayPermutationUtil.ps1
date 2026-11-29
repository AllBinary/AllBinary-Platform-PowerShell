# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

class OrderedObjectArrayPermutationUtil : JObject {
    [object] $TOTAL_ITERATIONS_TABLE = $null
    [object] $FINISHED = $null
    static [object] $instance = $null

    static OrderedObjectArrayPermutationUtil() {
        [OrderedObjectArrayPermutationUtil]::instance = [OrderedObjectArrayPermutationUtil]::new().jinit_OrderedObjectArrayPermutationUtil_0()
    }

    [void] initFields_OrderedObjectArrayPermutationUtil() {
        $this.TOTAL_ITERATIONS_TABLE = 'Total Iterations: '
        $this.FINISHED = "`nFINISHED"
    }
    static [object] getInstance_0() {
        return [OrderedObjectArrayPermutationUtil]::instance
        return $null
    }
    [object] jinit_OrderedObjectArrayPermutationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderedObjectArrayPermutationUtil()
        return $this
    }
    [void] getNext_1($data) {
        $length = $data.Length
        $i = [JR]::i32($length - 1)
        $tsUtil = [TsUtil]::getInstance_0()
        while (($tsUtil.hashCode_1($data[[JR]::i32($i - 1)]) -ge $tsUtil.hashCode_1($data[$i]))) {
            $i = [JR]::i32($i - 1)
        }
        $j = $length
        while (($tsUtil.hashCode_1($data[[JR]::i32($j - 1)]) -le $tsUtil.hashCode_1($data[[JR]::i32($i - 1)]))) {
            $j = [JR]::i32($j - 1)
        }
        $this.swap_3($data, [JR]::i32($i - 1), [JR]::i32($j - 1))
        $i++
        $j = $length
        while (($i -lt $j)) {
            $this.swap_3($data, [JR]::i32($i - 1), [JR]::i32($j - 1))
            $i++
            $j--
        }
    }
    [void] swap_3($data, $a, $b) {
        $temp = $data[$a]
        $data[$a] = $data[$b]
        $data[$b] = $temp
    }
    [object] factorial_1($dataLength) {
        $temp = 1L
        if (($dataLength -gt 1)) {
            $i = 1
            for (; ($i -le $dataLength); $i++) {
                $temp = [JR]::lmul($temp, [long]($i))
            }
        }
        return $temp
        return $null
    }
    [void] generate_2($data, $visitor) {
        $iterations = $this.factorial_1($data.Length)
        [JSystem]::out.print_1($this.TOTAL_ITERATIONS_TABLE)
        [JSystem]::out.println_1($iterations)
        $count = 0L
        for (; ($count -lt [JR]::i64($iterations - 1L)); $count++) {
            $this.getNext_1($data)
            $visitor.visit_1($this)
        }
        [JSystem]::out.println_1($this.FINISHED)
    }
    static [void] main_1($args_) {
        $TOTAL = 7
        $data = [object[]]::new($TOTAL)
        $i = 0
        for (; ($i -lt $TOTAL); $i++) {
            $data[$i] = [ComparableObject]::new().jinit_ComparableObject_0()
        }
        [Arrays]::sort_1($data)
        $permutationVisitor = [ObjectPermutationVisitor]::new().jinit_ObjectPermutationVisitor_1($data)
        $ORIGINAL_DATA_LABEL = 'Original Data: '
        [JSystem]::out.print_1($ORIGINAL_DATA_LABEL)
        $permutationVisitor.visit_1($data)
        [OrderedObjectArrayPermutationUtil]::getInstance_0().generate_2($data, $permutationVisitor)
    }
}


