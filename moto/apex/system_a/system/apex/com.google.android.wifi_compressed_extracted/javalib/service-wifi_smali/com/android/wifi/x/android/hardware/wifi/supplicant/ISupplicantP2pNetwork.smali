.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;
.super Ljava/lang/Object;
.source "ISupplicantP2pNetwork.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 643
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantP2pNetwork"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getBssid()[B
.end method

.method public abstract getClientList()[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;
.end method

.method public abstract getSsid()[B
.end method

.method public abstract isCurrent()Z
.end method

.method public abstract isGroupOwner()Z
.end method

.method public abstract setClientList([Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;)V
.end method
