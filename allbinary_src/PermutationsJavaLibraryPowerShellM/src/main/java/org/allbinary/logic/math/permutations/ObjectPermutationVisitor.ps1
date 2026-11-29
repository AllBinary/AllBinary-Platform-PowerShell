# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

class ObjectPermutationVisitor : Visitor {
    [object] $data = $null
    [object] $stringBuilder = $null

    [void] initFields_ObjectPermutationVisitor() {
        $this.stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
    }
    [object] jinit_ObjectPermutationVisitor_1($data_l) {
        $this.jinit_Visitor_0()
        $this.initFields_ObjectPermutationVisitor()
        $this.data = $data_l
        return $this
    }
    [object] visit_1($anyType) {
        $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
        $this.print_2($this.data, $this.stringBuilder)
        return [NullUtil]::getInstance_0().NULL_OBJECT
        return $null
    }
    [void] print_1($data_l) {
        $stringBuilder_l = [StringMaker]::new().jinit_StringMaker_0()
        $this.print_2($data_l, $stringBuilder_l)
    }
    [void] print_2($data_l, $stringBuilder_l) {
        $tsUtil = [TsUtil]::getInstance_0()
        $size = $data_l.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $stringBuilder_l.appendint_1($tsUtil.hashCode_1($data_l[$i]))
            $stringBuilder_l.append_1([CommonSeps]::getInstance_0().SPACE)
        }
        [JSystem]::out.println_1($stringBuilder_l.toString_0())
    }
}


