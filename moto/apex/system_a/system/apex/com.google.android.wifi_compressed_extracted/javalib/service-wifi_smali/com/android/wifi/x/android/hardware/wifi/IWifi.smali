.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifi;
.super Ljava/lang/Object;
.source "IWifi.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 462
    const-string v2, "android$hardware$wifi$IWifi"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getChip(I)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;
.end method

.method public abstract getChipIds()[I
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract isStarted()Z
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;)V
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method
