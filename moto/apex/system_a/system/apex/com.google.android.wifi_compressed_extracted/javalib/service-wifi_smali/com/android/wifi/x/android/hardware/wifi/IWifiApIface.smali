.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.super Ljava/lang/Object;
.source "IWifiApIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 481
    const-string v2, "android$hardware$wifi$IWifiApIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getBridgedInstances()[Ljava/lang/String;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract resetToFactoryMacAddress()V
.end method

.method public abstract setCountryCode([B)V
.end method

.method public abstract setMacAddress([B)V
.end method
