# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType

class ConstructorUtil : JObject {

    [void] initFields_ConstructorUtil() {
    }
    [object] jinit_ConstructorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ConstructorUtil()
        return $this
    }
    static [object] viewAll_2($myClass, $lineBreak) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $constructor = $myClass.getConstructors_0()
        $stringBuffer.append_1('Constructors: ')
        $stringBuffer.append_1($lineBreak)
        $index = 0
        for (; ($index -lt $constructor.Length); $index++) {
            $stringBuffer.append_1([ConstructorUtil]::view_2($constructor[$index], $lineBreak))
        }
        return $stringBuffer.toString_0()
        return $null
    }
    static [object] view_2($constructor, $lineBreak) {
        if ((-not [JR]::isNull($constructor))) {
            $commonSeps = [CommonSeps]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($constructor.getName_0())
            $classes = $constructor.getParameterTypes_0()
            $index = 0
            for (; ($index -lt $classes.Length); $index++) {
                $stringBuffer.append_1($commonSeps.SPACE)
                $stringBuffer.append_1($classes[$index].getName_0())
                $stringBuffer.append_1($commonSeps.COLON)
                $stringBuffer.appendint_1($index)
            }
            $stringBuffer.append_1($lineBreak)
            return $stringBuffer.toString_0()
        } else {
            return 'Constructor Null'
        }
        return $null
    }
}


