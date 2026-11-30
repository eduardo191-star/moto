.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;
.super Ljava/lang/Object;
.source "WifiCallingControlOnStateChanged.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WifiCallingControlOnStateChanged"


# instance fields
.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

.field private final mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;


# direct methods
.method public static synthetic $r8$lambda$K7WCvBKlmafFR2-J8ve3UNyutNE(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->releaseLock()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$latdfn_uWP0Ene579A5ZZf_8FmM(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->lambda$setWifiCallingState$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$uFAcd_vrWAyRStLDBP974AElMUM(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;Ljava/lang/Object;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->enforceLock(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    .line 33
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private enforceLock(Ljava/lang/Object;)V
    .registers 6

    .line 108
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enforceLock with allowUserState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object v0

    .line 110
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setAllowUserToEditState(Z)V

    .line 111
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return-void
.end method

.method private getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->getPolicyPersistedState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 70
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method private getWifiCallingState()Z
    .registers 1

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result p0

    return p0
.end method

.method private isUserAllowedToEdit()Z
    .registers 1

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$setWifiCallingState$0(Z)V
    .registers 2

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->setWifiCallingState(Z)V

    return-void
.end method

.method private persistDefaultPolicy()Z
    .registers 3

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->getPolicyPersistedState()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object v0

    .line 88
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z

    move-result v1

    .line 90
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return v1
.end method

.method private persistPolicyState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 3

    .line 103
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wifi_calling_control"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;->persistPolicyState(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private releaseAllowUserToEditState(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z
    .registers 3

    .line 97
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result p0

    const/4 v0, 0x1

    .line 98
    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setAllowUserToEditState(Z)V

    return p0
.end method

.method private releaseLock()Z
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->LOG_TAG:Ljava/lang/String;

    const-string v2, "releaseLock"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->persistDefaultPolicy()Z

    move-result p0

    return p0
.end method

.method private setWifiCallingState(Z)V
    .registers 5

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->isUserAllowedToEdit()Z

    move-result v0

    if-nez v0, :cond_29

    .line 45
    new-instance v0, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;)V

    new-instance v2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;)V

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;-><init>(Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithReturn;Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithParam;)V

    .line 48
    :try_start_15
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;Z)V

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier;->apply(Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithException;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1d} :catch_1e

    goto :goto_3c

    :catch_1e
    move-exception p1

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Wifi Calling Control: Error during policy application."

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3c

    .line 53
    :cond_29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->releaseLock()Z

    .line 55
    :try_start_2c
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    invoke-interface {v0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;->setWifiCallingState(Z)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_31} :catch_32

    goto :goto_3c

    :catch_32
    move-exception p1

    .line 57
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Wifi Calling Control: Error during release policy."

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3c
    return-void
.end method


# virtual methods
.method public execute()V
    .registers 6

    .line 37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->getWifiCallingState()Z

    move-result v0

    .line 38
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->setWifiCallingState(Z)V

    return-void
.end method
