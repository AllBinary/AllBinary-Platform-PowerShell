# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping

class ShippingAddressesEntity : StreetAddressesEntity {
    [object] $TABLENAME = $null

    [void] initFields_ShippingAddressesEntity() {
        $this.TABLENAME = 'shipping'
    }
    [object] jinit_ShippingAddressesEntity_1($userName_l) {
        $this.jinit_StreetAddressesEntity_1($userName_l)
        $this.initFields_ShippingAddressesEntity()
        $this.setTableName_1($this.TABLENAME)
        return $this
    }
}


