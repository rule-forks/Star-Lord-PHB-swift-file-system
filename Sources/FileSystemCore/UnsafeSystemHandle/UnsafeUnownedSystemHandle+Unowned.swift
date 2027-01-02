extension UnsafeUnownedSystemHandle {

    @_lifetime(immortal)
    package init(unowned raw: UnsafeSystemHandle.SystemHandleType) {
        self.unsafeRawHandle = raw
    }
}
