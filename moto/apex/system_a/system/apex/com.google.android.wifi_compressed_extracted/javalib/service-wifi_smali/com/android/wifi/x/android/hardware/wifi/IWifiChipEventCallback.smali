.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 488
    const-string v2, "android$hardware$wifi$IWifiChipEventCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onChipReconfigureFailure(I)V
.end method

.method public abstract onChipReconfigured(I)V
.end method

.method public abstract onDebugErrorAlert(I[B)V
.end method

.method public abstract onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;[B)V
.end method

.method public abstract onIfaceAdded(ILjava/lang/String;)V
.end method

.method public abstract onIfaceRemoved(ILjava/lang/String;)V
.end method

.method public abstract onRadioModeChange([Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;)V
.end method
