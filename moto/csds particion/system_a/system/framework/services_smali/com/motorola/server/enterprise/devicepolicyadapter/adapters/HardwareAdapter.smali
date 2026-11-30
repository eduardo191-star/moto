.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;
.super Ljava/lang/Object;
.source "HardwareAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSerialNumber()Ljava/lang/String;
    .registers 2

    .line 18
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isSecureHardware()Z
    .registers 3

    .line 14
    const-string v0, "ro.boot.secure_hardware"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method
