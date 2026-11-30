.class public Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;
.super Ljava/lang/Object;
.source "ProtectedLockScreenPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ProtectedLockScreenPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mProtectedLockScreenObserver:Landroid/database/ContentObserver;


# direct methods
.method static bridge synthetic -$$Nest$mgetData(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mslogd(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateProtectedLockScreenOnContentProvider(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->updateProtectedLockScreenOnContentProvider(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mContext:Landroid/content/Context;

    .line 51
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 53
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 55
    new-instance p1, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mProtectedLockScreenObserver:Landroid/database/ContentObserver;

    .line 63
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->isProtectedLockScreenPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 64
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->enforce(I)V

    :cond_24
    return-void
.end method

.method private convertPolicyStateToSettingValue(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_4

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method private enforce(I)V
    .registers 4

    .line 105
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 106
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->observeProtectedLockScreen()V

    .line 107
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->updateProtectedLockScreenOnContentProvider(I)V

    .line 108
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 201
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isOldAndNewValuesSame(I)Z
    .registers 2

    .line 145
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    if-ne p0, p1, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isProtectedLockScreenPolicyEnabled(I)Z
    .registers 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isProtectedLockScreenPolicyEnabled: protectedLockScreenState -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1c

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    :cond_1c
    :goto_1c
    return p0
.end method

.method private observeProtectedLockScreen()V
    .registers 4

    .line 112
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 116
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 117
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProtectedLockScreenSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mProtectedLockScreenObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private release()V
    .registers 3

    .line 160
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 161
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->removeProtectedLockScreenObserver()V

    .line 162
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->resetData()V

    .line 163
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private removeProtectedLockScreenObserver()V
    .registers 2

    .line 167
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mProtectedLockScreenObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private resetData()V
    .registers 2

    .line 171
    const-string v0, "cleanData"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 172
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->updateProtectedLockScreenOnContentProvider(I)V

    .line 173
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->savePolicy(I)V

    .line 174
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->sendProtectedLockScreenBroadcast()V

    return-void
.end method

.method private savePolicy(I)V
    .registers 3

    .line 178
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    .line 179
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private sendProtectedLockScreenBroadcast()V
    .registers 5

    .line 149
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 150
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 151
    const-string v3, "com.motorola.enterprise.PROTECTED_LOCK_SCREEN_POLICY_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x1000000

    .line 152
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 153
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 154
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 155
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    .line 156
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 187
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 188
    sget-object p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private updateProtectedLockScreenOnContentProvider(I)V
    .registers 4

    .line 73
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 77
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateProtectedLockScreenOnContentProvider: protectedLockScreenState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    .line 80
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    .line 81
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 82
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProtectedLockScreenSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->convertPolicyStateToSettingValue(I)I

    move-result p1

    .line 84
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingInt(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public isProtectedLockScreenPolicyEnabled()Z
    .registers 2

    .line 92
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    .line 93
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->isProtectedLockScreenPolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 1

    .line 183
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->release()V

    return-void
.end method

.method public setProtectedLockScreenPolicy(I)V
    .registers 4

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setProtectedLockScreenPolicy - protectedLockScreenState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    .line 129
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->isOldAndNewValuesSame(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 130
    const-string p1, "setProtectedLockScreenPolicy new values are same as old one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 134
    :cond_20
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->isProtectedLockScreenPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 135
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->enforce(I)V

    goto :goto_2d

    .line 137
    :cond_2a
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->release()V

    .line 140
    :goto_2d
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->savePolicy(I)V

    .line 141
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->sendProtectedLockScreenBroadcast()V

    return-void
.end method
