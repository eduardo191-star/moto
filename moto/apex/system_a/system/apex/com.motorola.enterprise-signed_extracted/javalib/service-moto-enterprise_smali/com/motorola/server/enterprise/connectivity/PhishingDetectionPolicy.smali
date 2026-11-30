.class public Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;
.super Ljava/lang/Object;
.source "PhishingDetectionPolicy.java"


# instance fields
.field private final FEATURE_DISABLED:I

.field private final FEATURE_ENABLED:I

.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->FEATURE_DISABLED:I

    const/4 v0, 0x1

    .line 27
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->FEATURE_ENABLED:I

    .line 36
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mContext:Landroid/content/Context;

    .line 37
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private getPhishingDetectionState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I
    .registers 2

    .line 78
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPhishingDetectionState()I

    move-result p0

    return p0
.end method

.method private putRestrictionSetting(ILjava/lang/String;)V
    .registers 7

    .line 92
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 94
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p2, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_f
    .catchall {:try_start_4 .. :try_end_9} :catchall_d

    .line 98
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_d
    move-exception p0

    goto :goto_27

    :catch_f
    move-exception p0

    .line 96
    :try_start_10
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not set property "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_27
    .catchall {:try_start_10 .. :try_end_27} :catchall_d

    .line 98
    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 99
    throw p0
.end method

.method private sendPhishingDetectionBroadcast()V
    .registers 6

    .line 82
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 83
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 84
    const-string v3, "com.motorola.enterprise.PHISHING_DETECTION_POLICY_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x1000000

    .line 85
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 86
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mContext:Landroid/content/Context;

    const-string v4, "com.motorola.enterprise.permission.MOTO_DEVICE_POLICY_CHANGED"

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 87
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 88
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 3

    .line 103
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 104
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public isPhishingDetectionEnforced(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 2

    .line 74
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->getPhishingDetectionState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    const/4 p1, 0x3

    if-eq p0, p1, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method public setPhishingDetectionState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 44
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->getPhishingDetectionState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result v0

    if-ne p1, v0, :cond_c

    .line 45
    const-string p1, "PhishingDetectionState new value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x1

    if-eq p1, v0, :cond_38

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2d

    const/4 v0, 0x3

    if-ne p1, v0, :cond_16

    goto :goto_41

    .line 63
    :cond_16
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid state value: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 56
    :cond_2d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 57
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPhishingDetectionCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 56
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    goto :goto_41

    .line 52
    :cond_38
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 53
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPhishingDetectionCustomPropertyName()Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    .line 67
    :goto_41
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPhishingDetectionState(I)V

    .line 70
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->sendPhishingDetectionBroadcast()V

    return-void
.end method
