# Generated Code Do Not Modify
# package org.allbinary

class DisposalUtil : JObject {
    [object] $commonStrings = $null
    static [object] $instance = $null

    static DisposalUtil() {
        [DisposalUtil]::instance = [DisposalUtil]::new().jinit_DisposalUtil_0()
    }

    [void] initFields_DisposalUtil() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_DisposalUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DisposalUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [DisposalUtil]::instance
        return $null
    }
    [void] disposeImage_1($image) {
        if (([JR]::isNull($image))) {
            return
        }
        if ($image.isMutable_0()) {
            $mutableImage = $image
            $this.disposeResource_1($mutableImage.getImage_0())
        } else {
        }
    }
    [void] disposeResource_1($resource) {
        if ((-not $resource.isDisposed_0())) {
            [JSystem]::out.println_1($this.commonStrings.CLOSE)
            $resource.dispose_0()
        }
    }
}


