# Generated Code Do Not Modify
# package org.allbinary.logic.control.search

class SearchParams : JObject {
    [object] $columnsAndSearchValues = $null
    [object] $order = $null
    [object] $sortBy = $null
    [object] $listLength = $null
    [object] $startPage = $null
    [object] $endPage = $null

    [void] initFields_SearchParams() {
    }
    [object] jinit_SearchParams_1($request) {
        $this.jinit_JObject_0()
        $this.initFields_SearchParams()
        $this.columnsAndSearchValues = [StdUtil]::getInstance_0().createHashMap_0()
        $this.setLength_1($request.getParameter_1([SearchData]::LENGTH))
        $this.setOrder_1($request.getParameter_1([SearchData]::ORDER))
        $page = $request.getParameter_1([SearchData]::PAGE)
        $this.setStartPage_1($page)
        $this.setEndPage_1($page)
        $this.setSortBy_1($request.getParameter_1([SearchData]::SORTBY))
        $index = 0
        $columnName = $request.getParameter_1(([SearchData]::COLUMNNAME + '[0]'))
        $columnValue = $request.getParameter_1(([SearchData]::COLUMNVALUE + '[0]'))
        while ((-not [JR]::isNull($columnName))) {
            $this.add_2($columnName, $columnValue)
            $index++
            $columnName = $request.getParameter_1(((([SearchData]::COLUMNNAME + '[') + [JR]::str($index)) + ']'))
            $columnValue = $request.getParameter_1(((([SearchData]::COLUMNVALUE + '[') + [JR]::str($index)) + ']'))
        }
        return $this
    }
    [void] add_2($column, $value) {
        $this.columnsAndSearchValues.put_2($column, $value)
    }
    [void] setOrder_1($value) {
        $this.order = $value
    }
    [void] setSortBy_1($value) {
        $this.sortBy = $value
    }
    [void] setLength_1($value) {
        $this.listLength = $value
    }
    [void] setStartPage_1($value) {
        $this.startPage = $value
    }
    [void] setEndPage_1($value) {
        $this.endPage = $value
    }
    [object] get_0() {
        return $this.columnsAndSearchValues
        return $null
    }
    [object] getOrder_0() {
        return $this.order
        return $null
    }
    [object] getSortBy_0() {
        return $this.sortBy
        return $null
    }
    [object] getLength_0() {
        return $this.listLength
        return $null
    }
    [object] getLengthInt_0() {
        if ((-not [JR]::isNull($this.listLength))) {
            return $this.listLength
        } else {
            return 0
        }
        return $null
    }
    [object] getStartPage_0() {
        return $this.startPage
        return $null
    }
    [object] getEndPage_0() {
        return $this.endPage
        return $null
    }
    [object] getStartPageInt_0() {
        if ((-not [JR]::isNull($this.startPage))) {
            return $this.startPage
        } else {
            return 0
        }
        return $null
    }
    [object] getEndPageInt_0() {
        if ((-not [JR]::isNull($this.endPage))) {
            return $this.endPage
        } else {
            return 0
        }
        return $null
    }
    [object] getParamsNode_1($document) {
        $paramsNode = [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::PARAMS, [SearchData]::PARAMS)
        $paramsNode.appendChild_1($this.getFieldsNode_1($document))
        $paramsNode.appendChild_1($this.getOrderNode_1($document))
        $paramsNode.appendChild_1($this.getSortByNode_1($document))
        $paramsNode.appendChild_1($this.getLengthNode_1($document))
        return $paramsNode
        return $null
    }
    [object] getFieldsNode_1($document) {
        $fieldsNode = [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::FIELDS, $this.columnsAndSearchValues.size_0().toString_0())
        $set = $this.columnsAndSearchValues.keySet_0()
        $searchValueArray = $set.toArray_0()
        $size = $searchValueArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $searchValueArray[$index]
            $searchValue = $this.columnsAndSearchValues.get_1($key)
            $fieldsNode.appendChild_1([ModDomHelper]::createNameValueNodes_4($document, [SearchData]::FIELD, $key, [ToDomHelper]::convertNull_1($searchValue)))
        }
        return $fieldsNode
        return $null
    }
    [object] getOrderNode_1($document) {
        return [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::ORDER, [ToDomHelper]::convertNull_1($this.getOrder_0()))
        return $null
    }
    [object] getSortByNode_1($document) {
        return [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::SORTBY, [ToDomHelper]::convertNull_1($this.getSortBy_0()))
        return $null
    }
    [object] getLengthNode_1($document) {
        return [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::LENGTH, [ToDomHelper]::convertNull_1($this.getLength_0()))
        return $null
    }
}


