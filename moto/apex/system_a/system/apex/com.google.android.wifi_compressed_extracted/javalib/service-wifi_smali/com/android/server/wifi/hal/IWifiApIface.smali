.class public interface abstract Lcom/android/server/wifi/hal/IWifiApIface;
.super Ljava/lang/Object;
.source "IWifiApIface.java"


# virtual methods
.method public abstract getBridgedInstances()Ljava/util/List;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract isSetMacAddressSupported()Z
.end method

.method public abstract resetToFactoryMacAddress()Z
.end method

.method public abstract setCountryCode([B)Z
.end method

.method public abstract setMacAddress(Landroid/net/MacAddress;)Z
.end method
