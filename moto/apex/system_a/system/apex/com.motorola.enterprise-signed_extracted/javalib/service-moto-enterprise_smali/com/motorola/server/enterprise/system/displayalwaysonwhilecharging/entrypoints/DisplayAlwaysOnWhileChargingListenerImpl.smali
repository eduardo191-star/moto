.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;
.super Ljava/lang/Object;
.source "DisplayAlwaysOnWhileChargingListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

.field private final mDisplayAlwaysOnWhileChargingObserver:Landroid/database/ContentObserver;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDataDAO(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceSettings(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetPolicyListener(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->getPolicyListener()Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    .line 25
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mContext:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 40
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 41
    iput-object p5, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 43
    new-instance p1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2, p4}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;Landroid/os/Handler;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDisplayAlwaysOnWhileChargingObserver:Landroid/database/ContentObserver;

    return-void
.end method

.method private getPolicyListener()Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;
    .registers 1

    .line 0
    return-object p0
.end method


# virtual methods
.method public registerListener()V
    .registers 7

    .line 60
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "registering"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "stay_on_while_plugged_in"

    .line 63
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 65
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 67
    :try_start_13
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDisplayAlwaysOnWhileChargingObserver:Landroid/database/ContentObserver;

    const/4 v5, 0x1

    invoke-virtual {v3, v0, v5, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1f} :catch_25
    .catchall {:try_start_13 .. :try_end_1f} :catchall_23

    .line 73
    :goto_1f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_30

    :catchall_23
    move-exception p0

    goto :goto_31

    :catch_25
    move-exception v0

    .line 70
    :try_start_26
    const-string v3, "Error during registering listener"

    .line 71
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v4, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->LOG_TAG:Ljava/lang/String;

    invoke-interface {p0, v4, v3, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_23

    goto :goto_1f

    :goto_30
    return-void

    .line 73
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 74
    throw p0
.end method

.method public unregisterListener()V
    .registers 6

    .line 79
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 81
    :try_start_4
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mDisplayAlwaysOnWhileChargingObserver:Landroid/database/ContentObserver;

    .line 82
    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_f} :catch_15
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    .line 87
    :goto_f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_20

    :catchall_13
    move-exception p0

    goto :goto_21

    :catch_15
    move-exception v2

    .line 84
    :try_start_16
    const-string v3, "Error during unregistering listener"

    .line 85
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v4, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->LOG_TAG:Ljava/lang/String;

    invoke-interface {p0, v4, v3, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_13

    goto :goto_f

    :goto_20
    return-void

    .line 87
    :goto_21
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 88
    throw p0
.end method
