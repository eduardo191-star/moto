.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;
.super Ljava/lang/Object;
.source "ISupplicant.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 945
    const-string v2, "android$hardware$wifi$supplicant$ISupplicant"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addP2pInterface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;
.end method

.method public abstract addStaInterface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract registerNonStandardCertCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;)V
.end method

.method public abstract removeInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;)V
.end method

.method public abstract setConcurrencyPriority(I)V
.end method

.method public abstract setCurrentUserIdentity(I)V
.end method

.method public abstract setDebugParams(IZZ)V
.end method

.method public abstract terminate()V
.end method
