.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;
.super Ljava/lang/Object;
.source "INonStandardCertCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 261
    const-string v2, "android$hardware$wifi$supplicant$INonStandardCertCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getBlob(Ljava/lang/String;)[B
.end method

.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract listAliases(Ljava/lang/String;)[Ljava/lang/String;
.end method
