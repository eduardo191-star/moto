.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;
.super Ljava/lang/Object;
.source "WifiCallingControlTilesImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public static synthetic $r8$lambda$pzO6eg3INmwMYeR79QPea8v1rrM(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;ILjava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->lambda$refreshTiles$0(ILjava/lang/Integer;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mContext:Landroid/content/Context;

    .line 37
    invoke-static {p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getTelephonyManager(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 39
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$refreshTiles$0(ILjava/lang/Integer;)V
    .registers 3

    .line 76
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-nez p2, :cond_c

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyManager;->setSimPowerStateForSlot(II)V

    :cond_c
    return-void
.end method


# virtual methods
.method public disableTile(Landroid/content/ComponentName;)V
    .registers 6

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 49
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 52
    :try_start_c
    invoke-virtual {p0, p1, v2, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_15
    .catchall {:try_start_c .. :try_end_f} :catchall_13

    .line 57
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_13
    move-exception p0

    goto :goto_1c

    :catch_15
    move-exception p0

    .line 55
    :try_start_16
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_13

    .line 57
    :goto_1c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 58
    throw p0
.end method

.method public getWifiCallingTilesToBeHidden()Ljava/util/List;
    .registers 2

    .line 91
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    .line 92
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 95
    :cond_c
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getWifiCallingTilesToBeHidden()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public refreshTiles()V
    .registers 8

    .line 69
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    move v3, v2

    .line 71
    :goto_6
    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    if-ge v3, v4, :cond_2f

    .line 74
    :try_start_e
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    .line 75
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v3}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;I)V

    .line 80
    iget-object v6, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v6, v3, v2, v4, v5}, Landroid/telephony/TelephonyManager;->setSimPowerStateForSlot(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1c} :catch_24
    .catchall {:try_start_e .. :try_end_1c} :catchall_22

    .line 84
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :catchall_22
    move-exception p0

    goto :goto_2b

    :catch_24
    move-exception p0

    .line 82
    :try_start_25
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_22

    .line 84
    :goto_2b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 85
    throw p0

    :cond_2f
    return-void
.end method
