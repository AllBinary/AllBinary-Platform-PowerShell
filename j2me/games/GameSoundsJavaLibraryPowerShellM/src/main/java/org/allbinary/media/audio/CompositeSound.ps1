# Generated Code Do Not Modify
# package org.allbinary.media.audio

class CompositeSound : Sound {

    [void] initFields_CompositeSound() {
    }
    [object] jinit_CompositeSound_1($resource_l) {
        $this.jinit_Sound_1($resource_l)
        $this.initFields_CompositeSound()
        return $this
    }
    [void] init_0() {
        $this.setPlayerP_1([PlayerComposite]::new().jinit_PlayerComposite_2([AllBinaryMediaManager]::createPlayer_1($this.getResource_0()), 570))
    }
}


