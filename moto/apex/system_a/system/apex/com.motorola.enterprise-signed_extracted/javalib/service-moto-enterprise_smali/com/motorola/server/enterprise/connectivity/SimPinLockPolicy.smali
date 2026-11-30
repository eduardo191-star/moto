.class public Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;
.super Ljava/lang/Object;
.source "SimPinLockPolicy.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public static synthetic $r8$lambda$5kRtg5YXczp38O1EWuOVut-WDLQ(Ljava/lang/String;Landroid/telephony/UiccCardInfo;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->lambda$setSimPinUnlock$0(Ljava/lang/String;Landroid/telephony/UiccCardInfo;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Map;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 39
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    return-void
.end method

.method private changeIccLockPin(Landroid/telephony/TelephonyManager;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 146
    invoke-virtual {p1, p2, p3}, Landroid/telephony/TelephonyManager;->changeIccLockPin(Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/PinResult;

    move-result-object p1

    .line 147
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setSimPin_: pinResult for change pin: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result p0

    const/4 p3, 0x1

    if-eq p0, p3, :cond_2c

    .line 153
    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result p0

    if-nez p0, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 p3, 0x0

    :goto_2b
    return p3

    .line 150
    :cond_2c
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$InvalidSimPinException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid current PIN: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$InvalidSimPinException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static synthetic lambda$setSimPinUnlock$0(Ljava/lang/String;Landroid/telephony/UiccCardInfo;)Z
    .registers 2

    .line 95
    invoke-virtual {p1}, Landroid/telephony/UiccCardInfo;->getIccId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private setIccLockEnabled(Landroid/telephony/TelephonyManager;ZLjava/lang/String;)Z
    .registers 6

    if-eqz p2, :cond_11

    .line 130
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->isIccLockEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_11

    .line 131
    :cond_9
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$SimCardAlreadyLockedException;

    const-string p1, "SIM card already locked"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$SimCardAlreadyLockedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 134
    :cond_11
    :goto_11
    invoke-virtual {p1, p2, p3}, Landroid/telephony/TelephonyManager;->setIccLockEnabled(ZLjava/lang/String;)Landroid/telephony/PinResult;

    move-result-object p1

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSimPin_: pinResult for icc (un)lock ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, "): "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V

    .line 137
    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result p0

    const/4 p2, 0x1

    if-eq p0, p2, :cond_45

    .line 141
    invoke-virtual {p1}, Landroid/telephony/PinResult;->getResult()I

    move-result p0

    if-nez p0, :cond_43

    goto :goto_44

    :cond_43
    const/4 p2, 0x0

    :goto_44
    return p2

    .line 138
    :cond_45
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$InvalidSimPinException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid current PIN: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$InvalidSimPinException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 221
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 222
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private supplyIccLockPinAndUpdateAttemptsMap(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 205
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0, p3}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getTelephonyManagerForSlotId(Landroid/content/Context;I)Landroid/telephony/TelephonyManager;

    move-result-object p3

    const/4 v0, 0x0

    .line 210
    :try_start_7
    invoke-virtual {p3, p2}, Landroid/telephony/TelephonyManager;->supplyIccLockPin(Ljava/lang/String;)Landroid/telephony/PinResult;

    move-result-object p2

    .line 211
    invoke-virtual {p2}, Landroid/telephony/PinResult;->getResult()I

    move-result p3

    if-nez p3, :cond_12

    const/4 v0, 0x1

    .line 212
    :cond_12
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applySimPinLockPolicy, pinResult: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_26} :catch_27

    goto :goto_2f

    :catch_27
    move-exception p2

    .line 214
    sget-object p3, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Error applying SIM PIN Lock policy."

    invoke-static {p3, v1, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    :goto_2f
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private traverseActualSlots()V
    .registers 7

    .line 179
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getUiccCardsInfo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 181
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/UiccCardInfo;

    .line 182
    invoke-virtual {v1}, Landroid/telephony/UiccCardInfo;->getSlotIndex()I

    move-result v1

    .line 183
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getSubId(Landroid/content/Context;I)I

    move-result v2

    .line 184
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getIccId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    .line 185
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "applySimPinLockPolicy: actualSlotId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", cardSubId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", cardIccId: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V

    if-eqz v3, :cond_a

    .line 187
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_53

    goto :goto_a

    .line 190
    :cond_53
    invoke-direct {p0, v3, v1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->traverseSimPinLockEntries(Ljava/lang/String;I)V

    goto :goto_a

    :cond_57
    return-void
.end method

.method private traverseSimPinLockEntries(Ljava/lang/String;I)V
    .registers 6

    .line 195
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/enterprise/connectivity/SimData;

    .line 196
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    .line 197
    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 198
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinNew()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1, p2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->supplyIccLockPinAndUpdateAttemptsMap(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_c

    :cond_32
    return-void
.end method


# virtual methods
.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 231
    :try_start_0
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_19

    const/4 p1, 0x0

    .line 232
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setSimPinUnlock(I)I

    const/4 p1, 0x1

    .line 233
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setSimPinUnlock(I)I
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_19

    :catch_11
    move-exception p0

    .line 236
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Cannot reset sim pin lock policy"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_19
    :goto_19
    return-void
.end method

.method public setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I
    .registers 8

    .line 43
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 44
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setSimPinLock: Slot id "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is already under policy"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x3

    return p0

    .line 50
    :cond_2b
    const-string v0, "^\\d{4,8}"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_bd

    invoke-virtual {p3, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_bd

    .line 56
    :cond_3c
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getIccId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a5

    .line 57
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4b

    goto :goto_a5

    .line 62
    :cond_4b
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getTelephonyManagerForSlotId(Landroid/content/Context;I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    const/4 v3, 0x4

    .line 65
    :try_start_52
    invoke-direct {p0, v1, v2, p2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setIccLockEnabled(Landroid/telephony/TelephonyManager;ZLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_72

    .line 66
    invoke-direct {p0, v1, p2, p3}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->changeIccLockPin(Landroid/telephony/TelephonyManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-direct {v1, v0, p2, p3}, Lcom/motorola/server/enterprise/connectivity/SimData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return p0

    :catch_70
    move-exception p0

    goto :goto_7a

    .line 70
    :cond_72
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setSimPinLock: failed to apply lock sim pin"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_79
    .catch Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$SimCardAlreadyLockedException; {:try_start_52 .. :try_end_79} :catch_9b
    .catch Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$InvalidSimPinException; {:try_start_52 .. :try_end_79} :catch_82
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_79} :catch_70

    return v3

    .line 80
    :goto_7a
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p2, "setSimPinLock: failed to apply lock sim pin: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3

    .line 77
    :catch_82
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setSimPinLock: incorrect current PIN: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0x9

    return p0

    .line 74
    :catch_9b
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setSimPinLock: sim card already locked"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xa

    return p0

    .line 58
    :cond_a5
    :goto_a5
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setSimPinLock: Null iccid for slotid: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x2

    return p0

    .line 51
    :cond_bd
    :goto_bd
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setSimPinLock: Invalid PIN format. Expected: only numerical digits ([0..9]) and within 4 to 8 in length."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public setSimPinUnlock(I)I
    .registers 7

    .line 86
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 87
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSimPinUnlock: No Policy entry for slotId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x5

    return p0

    .line 91
    :cond_26
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getUiccCardsInfo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 94
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 96
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 98
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-nez v2, :cond_78

    .line 99
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSimPinUnlock: No SIM inserted has IccId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x6

    return p0

    .line 104
    :cond_78
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mContext:Landroid/content/Context;

    .line 105
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/UiccCardInfo;

    invoke-virtual {v1}, Landroid/telephony/UiccCardInfo;->getSlotIndex()I

    move-result v1

    .line 104
    invoke-static {v0, v1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getTelephonyManagerForSlotId(Landroid/content/Context;I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    const/4 v1, 0x7

    .line 109
    :try_start_89
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v2, v2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinOriginal()Ljava/lang/String;

    move-result-object v2

    .line 110
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v3, v3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinNew()Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-direct {p0, v0, v3, v2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->changeIccLockPin(Landroid/telephony/TelephonyManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_be

    const/4 v3, 0x0

    .line 113
    invoke-direct {p0, v0, v3, v2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setIccLockEnabled(Landroid/telephony/TelephonyManager;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_be

    move v1, v3

    goto :goto_cd

    :catch_bc
    move-exception v0

    goto :goto_c6

    .line 116
    :cond_be
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "setSimPinUnlock: failed to apply unlock sim pin"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_c5} :catch_bc

    goto :goto_cd

    .line 120
    :goto_c6
    sget-object v2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v3, "setSimPinUnlock: failed to apply unlock sim pin: "

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    :goto_cd
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v1
.end method

.method public supplyIccLockPins()V
    .registers 3

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applySimPinLockPolicy: mSimUnlockAttemptsSinceCardPowerUp before: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V

    .line 172
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->traverseActualSlots()V

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applySimPinLockPolicy: mSimUnlockAttemptsSinceCardPowerUp after: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method
