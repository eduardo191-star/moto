.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;
.super Ljava/lang/Object;
.source "IWifiRttController.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 689
    const-string v2, "android$hardware$wifi$IWifiRttController"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getBoundIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
.end method

.method public abstract getCapabilities()Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;
.end method

.method public abstract rangeCancel(I[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;)V
.end method

.method public abstract rangeRequest(I[Lcom/android/wifi/x/android/hardware/wifi/RttConfig;)V
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;)V
.end method
