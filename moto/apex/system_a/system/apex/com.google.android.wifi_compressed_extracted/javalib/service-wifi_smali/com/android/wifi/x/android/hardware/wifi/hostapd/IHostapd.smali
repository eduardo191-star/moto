.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;
.super Ljava/lang/Object;
.source "IHostapd.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 365
    const-string v2, "android$hardware$wifi$hostapd$IHostapd"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;)V
.end method

.method public abstract forceClientDisconnect(Ljava/lang/String;[BI)V
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;)V
.end method

.method public abstract removeAccessPoint(Ljava/lang/String;)V
.end method

.method public abstract removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setDebugParams(I)V
.end method

.method public abstract terminate()V
.end method
