.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;
.super Ljava/lang/Object;
.source "DataRoamingChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "DataRoamingChangedListenerImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedObserver:Landroid/database/ContentObserver;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private subIdObserved:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->subIdObserved:I

    .line 41
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 42
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 43
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 44
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 8

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v2, "registering observer"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->getDefaultDataSubscriptionId()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    .line 60
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    const-string v0, "Observer not registered because SubId is invalid"

    invoke-interface {p0, v1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 64
    :cond_1a
    iget v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->subIdObserved:I

    if-ne v2, v0, :cond_26

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    const-string v0, "SubscriptionId already being observed"

    invoke-interface {p0, v1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 69
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data_roaming"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 71
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 73
    :try_start_3f
    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    const/4 v6, 0x1

    invoke-virtual {v4, v1, v6, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 75
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->subIdObserved:I
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_4d} :catch_53
    .catchall {:try_start_3f .. :try_end_4d} :catchall_51

    .line 79
    :goto_4d
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_5e

    :catchall_51
    move-exception p0

    goto :goto_5f

    :catch_53
    move-exception v0

    .line 77
    :try_start_54
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v4, "Error during observer registering"

    invoke-interface {p0, v1, v4, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5d
    .catchall {:try_start_54 .. :try_end_5d} :catchall_51

    goto :goto_4d

    :goto_5e
    return-void

    .line 79
    :goto_5f
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 80
    throw p0
.end method

.method public unregisterListener()V
    .registers 6

    .line 85
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 87
    :try_start_4
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v2, -0x1

    .line 88
    iput v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->subIdObserved:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_12} :catch_18
    .catchall {:try_start_4 .. :try_end_12} :catchall_16

    .line 92
    :goto_12
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_23

    :catchall_16
    move-exception p0

    goto :goto_24

    :catch_18
    move-exception v2

    .line 90
    :try_start_19
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v3, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v4, "Error during observer unregistering"

    invoke-interface {p0, v3, v4, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_16

    goto :goto_12

    :goto_23
    return-void

    .line 92
    :goto_24
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 93
    throw p0
.end method
