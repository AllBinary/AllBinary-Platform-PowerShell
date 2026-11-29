# Generated Code Do Not Modify
# package admin.tags

class ParentInventoryTagHelper : JObject {
    static [object] $instance = $null

    static ParentInventoryTagHelper() {
        [ParentInventoryTagHelper]::instance = [ParentInventoryTagHelper]::new().jinit_ParentInventoryTagHelper_0()
    }

    [void] initFields_ParentInventoryTagHelper() {
    }

    [object] jinit_ParentInventoryTagHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_ParentInventoryTagHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [ParentInventoryTagHelper]::instance
        return $null
    }
    [void] isValid_2($tagClass, $parentTag) {
        if (([JR]::isNull($parentTag))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Must have parent tag.'))
        } elseif ((-not ([JR]::instanceOf($parentTag, [HelperTag])))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Must have at least a ')
            $stringBuffer.append_1('tags.HelperTag')
            $stringBuffer.append_1(' as parent')
            $stringBuffer.append_1('and not: ')
            $stringBuffer.append_1([JR]::getClass($parentTag).getName_0())
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
        }
    }
}


