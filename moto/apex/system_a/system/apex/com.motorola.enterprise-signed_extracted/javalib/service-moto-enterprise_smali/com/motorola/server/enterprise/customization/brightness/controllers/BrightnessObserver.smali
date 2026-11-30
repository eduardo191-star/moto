.class public Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;
.super Ljava/lang/Object;
.source "BrightnessObserver.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "BrightnessObserver"


# instance fields
.field private mBrightnessChangeObserver:Landroid/database/ContentObserver;

.field private final mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static bridge synthetic -$$Nest$monBrightnessChanged(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->onBrightnessChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mContext:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 32
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    return-void
.end method

.method private createBrightnessContentObserver()Landroid/database/ContentObserver;
    .registers 3

    .line 68
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver$1;-><init>(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;Landroid/os/Handler;)V

    return-object v0
.end method

.method private onBrightnessChanged()V
    .registers 3

    .line 78
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;)V

    .line 81
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->onBrightnessChanged()V

    return-void
.end method

.method private registerObserver(Ljava/lang/String;)V
    .registers 6

    .line 44
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_a

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->createBrightnessContentObserver()Landroid/database/ContentObserver;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    .line 48
    :cond_a
    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 50
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 52
    :try_start_12
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1e
    .catchall {:try_start_12 .. :try_end_1e} :catchall_22

    .line 55
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_22
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 56
    throw p0
.end method


# virtual methods
.method public observeAdaptiveBrightnessChanges()V
    .registers 2

    .line 36
    const-string v0, "screen_brightness_mode"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->registerObserver(Ljava/lang/String;)V

    return-void
.end method

.method public observeBrightnessValueChanges()V
    .registers 2

    .line 40
    const-string v0, "screen_brightness"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->registerObserver(Ljava/lang/String;)V

    return-void
.end method

.method public unregisterObserver()V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_5

    return-void

    .line 63
    :cond_5
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->mBrightnessChangeObserver:Landroid/database/ContentObserver;

    return-void
.end method
