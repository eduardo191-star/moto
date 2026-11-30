.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;
.super Ljava/lang/Object;
.source "EnhancedDataRoamingChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "EnhancedDataRoamingChangedListenerImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedObserver:Landroid/database/ContentObserver;

.field private final mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private subIdObserved:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->subIdObserved:I

    .line 40
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 42
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 43
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 44
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    return-void
.end method

.method private getDomesticDataRoamingProperty(I)Ljava/lang/String;
    .registers 3

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDomesticDataRoamingProperty()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getInternationalDataRoamingProperty(I)Ljava/lang/String;
    .registers 3

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInternationalDataRoamingProperty()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public registerListener()V
    .registers 9

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v2, "registering observer"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->getDefaultDataSubscriptionId()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    .line 60
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    const-string v0, "Observer not registered because SubId is invalid"

    invoke-interface {p0, v1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 64
    :cond_1a
    iget v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->subIdObserved:I

    if-ne v2, v0, :cond_26

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    const-string v0, "SubscriptionId already being observed"

    invoke-interface {p0, v1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 69
    :cond_26
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 70
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->getDomesticDataRoamingProperty(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 71
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 72
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->getInternationalDataRoamingProperty(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 74
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 76
    :try_start_3e
    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    iget-object v6, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    const/4 v7, 0x1

    invoke-virtual {v5, v1, v7, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 78
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2, v7, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 80
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->subIdObserved:I
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_57} :catch_5d
    .catchall {:try_start_3e .. :try_end_57} :catchall_5b

    .line 84
    :goto_57
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_68

    :catchall_5b
    move-exception p0

    goto :goto_69

    :catch_5d
    move-exception v0

    .line 82
    :try_start_5e
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v2, "Error during observer registering"

    invoke-interface {p0, v1, v2, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_67
    .catchall {:try_start_5e .. :try_end_67} :catchall_5b

    goto :goto_57

    :goto_68
    return-void

    .line 84
    :goto_69
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 85
    throw p0
.end method

.method public unregisterListener()V
    .registers 6

    .line 98
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 100
    :try_start_4
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mDataRoamingChangedObserver:Landroid/database/ContentObserver;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v2, -0x1

    .line 101
    iput v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->subIdObserved:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_12} :catch_18
    .catchall {:try_start_4 .. :try_end_12} :catchall_16

    .line 105
    :goto_12
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_23

    :catchall_16
    move-exception p0

    goto :goto_24

    :catch_18
    move-exception v2

    .line 103
    :try_start_19
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v3, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v4, "Error during observer unregistering"

    invoke-interface {p0, v3, v4, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_16

    goto :goto_12

    :goto_23
    return-void

    .line 105
    :goto_24
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    throw p0
.end method
