.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;
.super Ljava/lang/Object;
.source "SetWiFiCallingControl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SetWiFiCallingControl"


# instance fields
.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

.field private final mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

.field private final mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;


# direct methods
.method public static synthetic $r8$lambda$3m733LiTEjcTue5tJQ52lrTT2VM(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->releaseLock()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7zboKXfjss1KmtlNLJWQAvkPugY(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;Ljava/lang/Object;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->enforceLock(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iCklgCGn1kjrg531QueMiap-hL8(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->lambda$setWifiCallingState$0(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    .line 39
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    .line 40
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    .line 41
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    .line 42
    iput-object p5, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private enforceLock(Ljava/lang/Object;)V
    .registers 6

    .line 127
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enforceLock with allowUserEditState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object v0

    .line 129
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setAllowUserToEditState(Z)V

    .line 130
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return-void
.end method

.method private getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 109
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->getPolicyPersistedState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setWifiCallingState$0(Z)V
    .registers 2

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->setWifiCallingState(Z)V

    return-void
.end method

.method private persistDefaultPolicy()Z
    .registers 3

    .line 99
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object v0

    .line 101
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z

    move-result v1

    .line 103
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return v1
.end method

.method private persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 3

    .line 122
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->persistPolicyState(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z
    .registers 3

    .line 116
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result p0

    const/4 v0, 0x1

    .line 117
    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setAllowUserToEditState(Z)V

    return p0
.end method

.method private releaseLock()Z
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "releaseLock"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->persistDefaultPolicy()Z

    move-result p0

    return p0
.end method

.method private releaseWifiCallingState()V
    .registers 4

    .line 58
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->releaseLock()Z

    .line 60
    :try_start_3
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->resetWifiCallingState(Z)V

    .line 61
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->unrestrictExternalComponents()V

    .line 62
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_11} :catch_12

    goto :goto_1c

    :catch_12
    move-exception v0

    .line 64
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Wifi Calling Control: Error during release policy."

    invoke-interface {p0, v1, v2, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1c
    return-void
.end method

.method private restrictExternalComponents()V
    .registers 4

    .line 134
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;->getWifiCallingTilesToBeHidden()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 135
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;->disableTile(Landroid/content/ComponentName;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method private setWifiCallingState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;Z)V
    .registers 5

    .line 69
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result p1

    if-nez p1, :cond_31

    .line 70
    new-instance p1, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;)V

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;)V

    invoke-direct {p1, v0, v1}, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;-><init>(Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithReturn;Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithParam;)V

    .line 73
    :try_start_15
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;Z)V

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;->apply(Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithException;)V

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->restrictExternalComponents()V

    .line 75
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;->registerListener()V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_25} :catch_26

    goto :goto_4c

    :catch_26
    move-exception p1

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object p2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Wifi Calling Control: Error during policy application"

    invoke-interface {p0, p2, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4c

    .line 80
    :cond_31
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->releaseLock()Z

    .line 82
    :try_start_34
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    invoke-interface {p1, p2}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->setWifiCallingState(Z)V

    .line 83
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->unrestrictExternalComponents()V

    .line 84
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;->registerListener()V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_41} :catch_42

    goto :goto_4c

    :catch_42
    move-exception p1

    .line 86
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object p2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Wifi Calling Control: Error during policy application."

    invoke-interface {p0, p2, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4c
    return-void
.end method

.method private unrestrictExternalComponents()V
    .registers 1

    .line 140
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;->refreshTiles()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 7

    .line 46
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result v0

    .line 47
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result v1

    if-nez v1, :cond_26

    .line 50
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->releaseWifiCallingState()V

    return-void

    .line 54
    :cond_26
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->setWifiCallingState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;Z)V

    return-void
.end method
