.class public Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;
.super Ljava/lang/Object;
.source "VibrationChangeListenerSingleton.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "VibrationChangeListenerSingleton"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mVibrationObserver:Landroid/database/ContentObserver;

.field private final mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;


# direct methods
.method static bridge synthetic -$$Nest$monVibrationChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->onVibrationChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mContext:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mMotoDevicePolicyDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 37
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    return-void
.end method

.method private createVibrationChangeObserver()Landroid/database/ContentObserver;
    .registers 3

    .line 53
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton$1;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;Landroid/os/Handler;)V

    return-object v0
.end method

.method private listenToVibration()V
    .registers 4

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->createVibrationChangeObserver()Landroid/database/ContentObserver;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationObserver:Landroid/database/ContentObserver;

    .line 46
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "vibrate_on"

    .line 47
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationObserver:Landroid/database/ContentObserver;

    .line 46
    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private onVibrationChanged()V
    .registers 3

    .line 64
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mMotoDevicePolicyDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;)V

    .line 66
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->onVibrationChanged()V

    return-void
.end method


# virtual methods
.method public registerToAll()V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->listenToVibration()V

    return-void
.end method

.method public unregisterFromAll()V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_f

    .line 71
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    :cond_f
    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->mVibrationObserver:Landroid/database/ContentObserver;

    return-void
.end method
