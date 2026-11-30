.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;
.super Ljava/lang/Object;
.source "IWifiStaIfaceEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 641
    const-string v2, "android$hardware$wifi$IWifiStaIfaceEventCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onBackgroundFullScanResult(IILcom/android/wifi/x/android/hardware/wifi/StaScanResult;)V
.end method

.method public abstract onBackgroundScanFailure(I)V
.end method

.method public abstract onBackgroundScanResults(I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)V
.end method

.method public abstract onRssiThresholdBreached(I[BI)V
.end method

.method public abstract onTwtFailure(IB)V
.end method

.method public abstract onTwtSessionCreate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V
.end method

.method public abstract onTwtSessionResume(II)V
.end method

.method public abstract onTwtSessionStats(IILcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;)V
.end method

.method public abstract onTwtSessionSuspend(II)V
.end method

.method public abstract onTwtSessionTeardown(IIB)V
.end method

.method public abstract onTwtSessionUpdate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V
.end method
