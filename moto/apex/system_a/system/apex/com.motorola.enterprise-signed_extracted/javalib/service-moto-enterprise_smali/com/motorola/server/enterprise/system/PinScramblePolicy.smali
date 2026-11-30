.class public Lcom/motorola/server/enterprise/system/PinScramblePolicy;
.super Ljava/lang/Object;
.source "PinScramblePolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "PinScramblePolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mPinScrambleObserver:Landroid/database/ContentObserver;


# direct methods
.method static bridge synthetic -$$Nest$mgetData(Lcom/motorola/server/enterprise/system/PinScramblePolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mslogd(Lcom/motorola/server/enterprise/system/PinScramblePolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePinScrambleOnContentProvider(Lcom/motorola/server/enterprise/system/PinScramblePolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->updatePinScrambleOnContentProvider(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mContext:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 54
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 56
    new-instance p1, Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;-><init>(Lcom/motorola/server/enterprise/system/PinScramblePolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mPinScrambleObserver:Landroid/database/ContentObserver;

    .line 64
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->isPinScramblePolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 65
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->enforce(I)V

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

    .line 108
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 109
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->observePinScramble()V

    .line 110
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->updatePinScrambleOnContentProvider(I)V

    .line 111
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 195
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isOldAndNewValuesSame(I)Z
    .registers 2

    .line 92
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    if-ne p0, p1, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isPinScramblePolicyEnabled(I)Z
    .registers 4

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isPinScramblePolicyEnabled: pinScramblePolicyState -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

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

.method private observePinScramble()V
    .registers 4

    .line 115
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 119
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 120
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPinScrambleSystemPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 122
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mPinScrambleObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private release()V
    .registers 3

    .line 148
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 149
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->removePinScrambleObserver()V

    .line 150
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->resetData()V

    .line 151
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private removePinScrambleObserver()V
    .registers 2

    .line 167
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mPinScrambleObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private resetData()V
    .registers 2

    .line 155
    const-string v0, "cleanData"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 156
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->updatePinScrambleOnContentProvider(I)V

    .line 157
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->savePolicy(I)V

    .line 158
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->sendPinScrambleBroadcast()V

    return-void
.end method

.method private savePolicy(I)V
    .registers 3

    .line 162
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    .line 163
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private sendPinScrambleBroadcast()V
    .registers 6

    .line 171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 172
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 173
    const-string v3, "com.motorola.enterprise.PIN_SCRAMBLE_POLICY_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x1000000

    .line 174
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 175
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mContext:Landroid/content/Context;

    const-string v4, "com.motorola.enterprise.permission.MOTO_DEVICE_POLICY_CHANGED"

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 176
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 177
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 185
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 186
    sget-object p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private updatePinScrambleOnContentProvider(I)V
    .registers 4

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateContentProvider: policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 135
    :cond_1b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 136
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 137
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPinScrambleSystemPropertyName()Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->convertPolicyStateToSettingValue(I)I

    move-result p1

    .line 139
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v1, p1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSystemSettingIntForUser(Ljava/lang/String;II)V

    return-void
.end method


# virtual methods
.method public isPinScramblePolicyEnabled()Z
    .registers 2

    .line 96
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    .line 97
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->isPinScramblePolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 1

    .line 181
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->release()V

    return-void
.end method

.method public setPinScramblePolicy(I)V
    .registers 4

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPinScramblePolicy - state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

    .line 76
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->isOldAndNewValuesSame(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 77
    const-string p1, "setPinScramblePolicy new values are same as old one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 81
    :cond_20
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->isPinScramblePolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 82
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->enforce(I)V

    goto :goto_2d

    .line 84
    :cond_2a
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->release()V

    .line 87
    :goto_2d
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->savePolicy(I)V

    .line 88
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->sendPinScrambleBroadcast()V

    return-void
.end method
