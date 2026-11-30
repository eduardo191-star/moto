.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;
.super Ljava/lang/Object;
.source "IWifiRttControllerEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 195
    const-string v2, "android$hardware$wifi$IWifiRttControllerEventCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onResults(I[Lcom/android/wifi/x/android/hardware/wifi/RttResult;)V
.end method
