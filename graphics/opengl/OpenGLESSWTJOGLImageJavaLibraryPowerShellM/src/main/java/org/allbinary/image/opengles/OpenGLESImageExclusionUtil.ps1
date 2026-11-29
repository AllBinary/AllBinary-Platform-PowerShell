# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImageExclusionUtil : JObject {
    [object] $EXCLUSION = $null
    [object] $list = $null
    static [object] $instance = $null

    static OpenGLESImageExclusionUtil() {
        [OpenGLESImageExclusionUtil]::instance = [OpenGLESImageExclusionUtil]::new().jinit_OpenGLESImageExclusionUtil_0()
    }

    [void] initFields_OpenGLESImageExclusionUtil() {
        $this.EXCLUSION = 'font'
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [OpenGLESImageExclusionUtil]::instance
        return $null
    }
    [object] jinit_OpenGLESImageExclusionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESImageExclusionUtil()
        return $this
    }
    [object] isCustomScaling_1($image) {
        $imageName = $image.getName_0()
        $isNormalScaling = (($this.list.size_0() -eq 0) -or $imageName.startsWith_1($this.EXCLUSION))
        if ($isNormalScaling) {
            return $false
        } else {
            $size = $this.list.size_0()
            $name = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $name = $this.list.get_1($index)
                if ($imageName.startsWith_1($name)) {
                    $isNormalScaling = $true
                }
            }
        }
        if ($isNormalScaling) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


