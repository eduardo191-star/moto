.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;
.super Ljava/lang/Object;
.source "ResetWifiCallingControl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ResetWifiCallingControl"


# instance fields
.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

.field private final mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

.field private final mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    .line 37
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    .line 38
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    .line 39
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    .line 40
    iput-object p5, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->getPolicyPersistedState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method private persistDefaultPolicy()V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object v0

    .line 61
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    .line 63
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return-void
.end method

.method private persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 3

    .line 78
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->persistPolicyState(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 2

    const/4 p0, 0x1

    .line 74
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setAllowUserToEditState(Z)V

    return-void
.end method

.method private releaseLock()V
    .registers 1

    .line 55
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->persistDefaultPolicy()V

    return-void
.end method

.method private unrestrictExternalComponents()V
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;->refreshTiles()V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->releaseLock()V

    .line 46
    :try_start_3
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->resetWifiCallingState(Z)V

    .line 47
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->unrestrictExternalComponents()V

    .line 48
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_11} :catch_12

    goto :goto_1c

    :catch_12
    move-exception v0

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Wifi Calling Control: Error during policy reset."

    invoke-interface {p0, v1, v2, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1c
    return-void
.end method
