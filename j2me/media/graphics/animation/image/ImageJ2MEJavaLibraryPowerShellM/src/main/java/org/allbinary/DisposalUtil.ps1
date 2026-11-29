# Generated Code Do Not Modify
# package org.allbinary

class DisposalUtil : JObject {
    static [object] $instance = $null

    static DisposalUtil() {
        [DisposalUtil]::instance = [DisposalUtil]::new().jinit_DisposalUtil_0()
    }

    [void] initFields_DisposalUtil() {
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
    }
    [void] disposeResource_1($resource) {
        if ((-not $resource.isDisposed_0())) {
            $resource.dispose_0()
        }
    }
}


