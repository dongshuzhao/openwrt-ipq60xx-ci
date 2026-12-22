include $(TOPDIR)/rules.mk

PKG_NAME:=doona
PKG_VERSION:=0.1.0_rc6
PKG_RELEASE:=1
PKG_SOURCE:=doona-0.1.0-rc.6.tar.gz
PKG_SOURCE_URL:=https://github.com/Zakkaus/doona/releases/download/v0.1.0-rc.6/
PKG_HASH:=14e7858780719ee154bfe7a24b724178519477bd59e84e2b7d52efaba9d2bc27
PKG_LICENSE:=GPL-3.0-only
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)

include $(INCLUDE_DIR)/package.mk

define Package/doona
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Web Servers/Proxies
  TITLE:=Doona native API dashboard
  URL:=https://github.com/Zakkaus/doona
  PKGARCH:=all
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	tar -xzf $(DL_DIR)/$(PKG_SOURCE) -C $(PKG_BUILD_DIR)
endef

define Build/Compile
endef

define Package/doona/install
	$(INSTALL_DIR) $(1)/usr/share/doona
	$(CP) $(PKG_BUILD_DIR)/assets $(PKG_BUILD_DIR)/index.html $(1)/usr/share/doona/
	$(INSTALL_DIR) $(1)/usr/share/licenses/doona
	$(CP) $(PKG_BUILD_DIR)/LICENSE $(PKG_BUILD_DIR)/LICENSES $(PKG_BUILD_DIR)/NOTICE $(PKG_BUILD_DIR)/THIRD-PARTY-NOTICES.txt $(1)/usr/share/licenses/doona/
endef

$(eval $(call BuildPackage,doona))
