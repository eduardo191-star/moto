.class public Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;
.super Ljava/lang/Object;
.source "MobilePushListener.java"


# instance fields
.field private final mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$monPushReceived(Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;->onPushReceived()V

    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;Landroid/content/Context;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener$1;-><init>(Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;->mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    .line 24
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    .line 25
    const-string p1, "com.motorola.enterprise.license.ACTION_FCM_MESSAGE"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 26
    invoke-virtual {p2, v0, p0, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private onPushReceived()V
    .registers 2

    .line 47
    const-string v0, "MobilePushListener - entered on fcm receiver"

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->d(Ljava/lang/String;)V

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;->mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->updateEnrollmentAndEnforce()V

    return-void
.end method
