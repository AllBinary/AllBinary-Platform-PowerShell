# Generated Code Do Not Modify
# package org.allbinary.business.category

class CategoryComponent : CategoryView {
    static [string] $jinterfaces = ' TransformInterface '
    [object] $NO_TYPE = 0

    [void] initFields_CategoryComponent() {
        $this.NO_TYPE = 0
    }
    [object] jinit_CategoryComponent_1($categoryInterface_l) {
        $this.jinit_CategoryView_1($categoryInterface_l)
        $this.initFields_CategoryComponent()
        return $this
    }
    [object] getTypeId_0() {
        return $this.NO_TYPE
        return $null
    }
    [object] getTransformDocumentInterface_0() {
        return $null
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return $null
        return $null
    }
    [void] setTransformDocumentInterface_1($viewDocumentInterface) {
    }
    [object] toXmlDoc_0() {
        $document = [DomDocumentHelper]::create_0()
        $document.appendChild_1([CategoryView]::new().jinit_CategoryView_1($this.getCategoryInterface_0()).toXmlNode_1($document))
        return $document
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
}


