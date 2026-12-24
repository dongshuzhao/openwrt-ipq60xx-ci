include $(TOPDIR)/rules.mk

PKG_NAME:=doona
DOONA_ASSET_VERSION:=0.1.0-rc.10
PKG_VERSION:=0.1.0_rc10
PKG_RELEASE:=1
PKG_SOURCE:=doona-$(DOONA_ASSET_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/Zakkaus/doona/releases/download/v$(DOONA_ASSET_VERSION)/
PKG_HASH:=9247c848748b00f6d963d9a4f5192c317adb152c52fdddf7597f589d89fa4ce2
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
	$(CP) $(PKG_BUILD_DIR)/assets $(addprefix $(PKG_BUILD_DIR)/,index.html icons logo.svg manifest.webmanifest sw.js) $(1)/usr/share/doona/
	$(INSTALL_DIR) $(1)/usr/share/licenses/doona
	$(CP) $(PKG_BUILD_DIR)/LICENSE $(PKG_BUILD_DIR)/LICENSES $(PKG_BUILD_DIR)/NOTICE $(PKG_BUILD_DIR)/THIRD-PARTY-NOTICES.txt $(1)/usr/share/licenses/doona/
endef

$(eval $(call BuildPackage,doona))
