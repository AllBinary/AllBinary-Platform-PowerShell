# Generated Code Do Not Modify
# package org.allbinary.media.image.filter

class ImageFileFilter : FileFilter {

    [void] initFields_ImageFileFilter() {
    }

    [object] jinit_ImageFileFilter_0() {
        $this.jinit_FileFilter_0()
        $this.initFields_ImageFileFilter()
        return $this
    }
    [object] accept_1($f) {
        if ($f.isDirectory_0()) {
            return $true
        }
        $s = $f.getName_0()
        $i = $s.lastIndexOf_1(46)
        if ((($i -gt 0) -and ($i -lt [JR]::i32($s.length_0() - 1)))) {
            $ext = $s.substring_1([JR]::i32($i + 1)).toLowerCase_0()
            if (($ext.equals_1('jpg') -or $ext.equals_1('jpeg'))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getDescription_0() {
        return 'Accepts .jpg and .jpeg files'
        return $null
    }
}


