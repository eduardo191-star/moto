.class public interface abstract Lcom/android/server/wifi/hal/IWifiHal;
.super Ljava/lang/Object;
.source "IWifiHal.java"


# virtual methods
.method public abstract getChip(I)Lcom/android/server/wifi/hal/WifiChip;
.end method

.method public abstract getChipIds()Ljava/util/List;
.end method

.method public abstract initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V
.end method

.method public abstract invalidate()V
.end method

.method public abstract isInitializationComplete()Z
.end method

.method public abstract isStarted()Z
.end method

.method public abstract isSupported()Z
.end method

.method public abstract registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z
.end method

.method public abstract start()I
.end method

.method public abstract stop()Z
.end method
