.class public Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;
.super Ljava/lang/Object;
.source "FdrOnCopePolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "FdrOnCopePolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mContext:Landroid/content/Context;

    .line 45
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 46
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private enforce(Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->setFdrProtection(Z)V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private isOldAndNewValuesSame(Z)Z
    .registers 2

    .line 73
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getFdrPolicyOnCopeState()Z

    move-result p0

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 68
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 69
    sget-object p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private release()V
    .registers 1

    .line 92
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->reset()V

    return-void
.end method

.method private savePolicy(Z)V
    .registers 3

    .line 103
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setFdrPolicyOnCope(Z)V

    .line 104
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private sendFdrOnCopeBroadcast()V
    .registers 5

    .line 108
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 109
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 110
    const-string v3, "com.motorola.enterprise.FDR_ON_COPE_POLICY_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x1000000

    .line 111
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 112
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 113
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 114
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method private setFdrProtection(Z)V
    .registers 4

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFdrProtection: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 86
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 87
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setFdrProtection(Z)V

    .line 88
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method


# virtual methods
.method public isFdrOnCopePolicyEnabled()Z
    .registers 2

    .line 118
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getFdrPolicyOnCopeState()Z

    move-result p0

    const/4 v0, 0x1

    if-ne v0, p0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public reset()V
    .registers 2

    .line 96
    const-string v0, "resetData"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->setFdrProtection(Z)V

    .line 98
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->savePolicy(Z)V

    .line 99
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->sendFdrOnCopeBroadcast()V

    return-void
.end method

.method public setFDRPreventionState(Z)V
    .registers 4

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFDRPreventionState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 52
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->isOldAndNewValuesSame(Z)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 53
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    :cond_20
    const/4 v0, 0x1

    if-ne p1, v0, :cond_27

    .line 58
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->enforce(Z)V

    goto :goto_2a

    .line 60
    :cond_27
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->release()V

    .line 63
    :goto_2a
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->savePolicy(Z)V

    .line 64
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->sendFdrOnCopeBroadcast()V

    return-void
.end method
