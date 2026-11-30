.class public Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;
.super Ljava/lang/Object;
.source "VibrationSettings.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->mContext:Landroid/content/Context;

    return-void
.end method

.method private setVibration(I)V
    .registers 5

    .line 35
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 36
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->mContext:Landroid/content/Context;

    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "vibrate_on"

    .line 36
    invoke-static {p0, v2, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 41
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method


# virtual methods
.method public disableVibration()V
    .registers 2

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->setVibration(I)V

    return-void
.end method

.method public enableVibration()V
    .registers 2

    const/4 v0, 0x1

    .line 31
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->setVibration(I)V

    return-void
.end method
