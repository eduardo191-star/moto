.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;
.super Ljava/lang/Object;
.source "IWifiP2pIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 200
    const-string v2, "android$hardware$wifi$IWifiP2pIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getName()Ljava/lang/String;
.end method
