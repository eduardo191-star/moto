.class public abstract Lcom/motorola/server/enterprise/license/manager/gateways/adapters/LicenseDeviceAndBuildInfo;
.super Ljava/lang/Object;
.source "LicenseDeviceAndBuildInfo.java"


# direct methods
.method public static getLicenceConfig()I
    .registers 2

    .line 17
    const-string v0, "persist.sys.enterprise.license_config"

    const/4 v1, 0x0

    .line 18
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getModel()Ljava/lang/String;
    .registers 1

    .line 35
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static getProduct()Ljava/lang/String;
    .registers 1

    .line 31
    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    return-object v0
.end method

.method public static getSerial()Ljava/lang/String;
    .registers 1

    .line 27
    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->getSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static isSecureHardware()Z
    .registers 1

    .line 22
    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->isSecureHardware()Z

    move-result v0

    return v0
.end method
