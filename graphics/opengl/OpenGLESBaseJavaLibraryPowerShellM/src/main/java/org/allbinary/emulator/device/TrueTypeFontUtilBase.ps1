# Generated Code Do Not Modify
# package org.allbinary.emulator.device

class TrueTypeFontUtilBase : JObject {
    [object] $shortPattern = $null
    [object] $patternAsBytes = $null
    [object] $pattern = $null
    [object] $charArray = $null
    [object] $_characterWidth = $null
    [object] $characterArray = $null
    [object] $size = 0
    [object] $lastCapIndex = 0
    [object] $currentFont = $null
    [object] $scale = 0
    [object] $CELLS_PER_ROW = 0
    [object] $fontSize = 0
    [object] $baseCharWidth = 0
    [object] $cellSize = 0
    [object] $textureSize = 0
    [object] $actualCellsPerRow = 0

    [void] initFields_TrueTypeFontUtilBase() {
        $this.patternAsBytes = [sbyte[]]@(32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-84)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-84)), 34, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-93)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-93)), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-82)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-82)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-87)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-87)))
        $this.pattern = [JString]::newString_1($this.patternAsBytes)
        $this.charArray = [int16[]]@(0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
        $this._characterWidth = [int[]]::new($this.pattern.length_0())
        $this.characterArray = [int[]]::new(1)
        $this.size = $this.pattern.length_0()
        $this.lastCapIndex = $this.pattern.indexOf_1(90)
        $this.currentFont = [Font]::getDefaultFont_0()
    }
    [object] jinit_TrueTypeFontUtilBase_1($scale_l) {
        $this.jinit_JObject_0()
        $this.initFields_TrueTypeFontUtilBase()
        $shortPattern_l = [StringUtil]::getInstance_0().EMPTY_STRING
        if ([AvianUtil]::isAvian_0()) {
            $shortPatterAsByteArray = [sbyte[]]@(32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-84)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-84)), 34, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-93)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-82)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-82)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-87)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-87)))
            $shortPattern_l = [JString]::newString_1($shortPatterAsByteArray)
        } else {
            $shortPatterAsByteArray = [sbyte[]]@(32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-84)), 34, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-82)), [JR]::i8([JR]::i32(-62)), [JR]::i8([JR]::i32(-87)))
            $shortPattern_l = [JString]::newString_1($shortPatterAsByteArray)
        }
        $this.shortPattern = $shortPattern_l
        $this.scale = $scale_l
        $this.CELLS_PER_ROW = 16
        $this.fontSize = [JR]::imul(([JR]::i32(20 + 6)), $this.scale)
        $this.baseCharWidth = [JR]::i32($this.fontSize + ([JR]::imul(6, $this.scale)))
        $this.cellSize = [JR]::i32($this.fontSize + ([JR]::imul(6, $this.scale)))
        $this.textureSize = $this.getAsTextureSize_1([JR]::imul($this.CELLS_PER_ROW, $this.cellSize))
        $this.actualCellsPerRow = [JR]::idiv($this.textureSize, $this.cellSize)
        return $this
    }
    [object] getAsTextureSize_1($textureSize_l) {
        if (($textureSize_l -le 64)) {
            $textureSize_l = 64
        } elseif (($textureSize_l -le 128)) {
            $textureSize_l = 128
        } elseif (($textureSize_l -le 256)) {
            $textureSize_l = 256
        } elseif (($textureSize_l -le 512)) {
            $textureSize_l = 512
        } elseif (($textureSize_l -le 1024)) {
            $textureSize_l = 1024
        }
        return $textureSize_l
        return $null
    }
    [object] getCellSize_1($cellSize_l) {
        if (($cellSize_l -le 16)) {
            $cellSize_l = 16
        } elseif (($cellSize_l -le 32)) {
            $cellSize_l = 32
        } elseif (($cellSize_l -le 64)) {
            $cellSize_l = 64
        } elseif (($cellSize_l -le 128)) {
            $cellSize_l = 128
        } elseif (($cellSize_l -le 256)) {
            $cellSize_l = 256
        }
        return $cellSize_l
        return $null
    }
    [object] getYOffset_0() {
        return ([JR]::imul(([JR]::i32($this.scale - 1)), $this.cellSize))
        return $null
    }
}


