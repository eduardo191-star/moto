.class Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;
.super Ljava/lang/Object;
.source "QosCallbackAgentConnection.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mAgentCallbackId:I

.field private final mBinder:Landroid/os/IBinder;

.field private final mCallback:Landroid/net/connectivity/android/net/IQosCallback;

.field private final mFilter:Landroid/net/QosFilter;

.field private final mNetworkAgentInfo:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field private final mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

.field private final mUid:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILandroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 8

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    const-string v0, "qosCallbackTracker must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 101
    const-string v0, "callback must be non-null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 102
    const-string v0, "filter must be non-null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 103
    const-string v0, "networkAgentInfo must be non-null"

    invoke-static {p6, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 105
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    .line 106
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mAgentCallbackId:I

    .line 107
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    .line 108
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mFilter:Landroid/net/QosFilter;

    .line 109
    iput p5, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mUid:I

    .line 110
    invoke-interface {p3}, Landroid/net/connectivity/android/net/IQosCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mBinder:Landroid/os/IBinder;

    .line 111
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mNetworkAgentInfo:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 2

    .line 209
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 217
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->TAG:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static logw(Ljava/lang/String;)V
    .registers 2

    .line 213
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private validateOrSendErrorAndUnregister()Z
    .registers 3

    .line 194
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mFilter:Landroid/net/QosFilter;

    invoke-virtual {v0}, Landroid/net/QosFilter;->validate()I

    move-result v0

    if-eqz v0, :cond_1f

    .line 196
    const-string v1, "validation fail before sending QosCallback."

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->log(Ljava/lang/String;)V

    .line 199
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 200
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventQosCallbackError(I)V

    .line 201
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->unregisterCallback(Landroid/net/connectivity/android/net/IQosCallback;)V

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "binderDied: binder died with callback id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mAgentCallbackId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->logw(Ljava/lang/String;)V

    .line 117
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->unregisterCallback(Landroid/net/connectivity/android/net/IQosCallback;)V

    return-void
.end method

.method getAgentCallbackId()I
    .registers 1

    .line 81
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mAgentCallbackId:I

    return p0
.end method

.method getBinder()Landroid/os/IBinder;
    .registers 1

    .line 72
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method getNetwork()Landroid/net/Network;
    .registers 1

    .line 91
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mFilter:Landroid/net/QosFilter;

    invoke-virtual {p0}, Landroid/net/QosFilter;->getNetwork()Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method getUid()I
    .registers 1

    .line 63
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mUid:I

    return p0
.end method

.method sendCmdRegisterCallback()Z
    .registers 3

    .line 126
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mFilter:Landroid/net/QosFilter;

    invoke-virtual {v0}, Landroid/net/QosFilter;->validate()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 130
    :try_start_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-interface {p0, v0}, Landroid/net/connectivity/android/net/IQosCallback;->onError(I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_f

    goto :goto_15

    :catch_f
    move-exception p0

    .line 132
    const-string v0, "sendCmdRegisterCallback:"

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_15
    return v1

    .line 138
    :cond_16
    :try_start_16
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mBinder:Landroid/os/IBinder;

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1b} :catch_26

    .line 143
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mNetworkAgentInfo:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mAgentCallbackId:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mFilter:Landroid/net/QosFilter;

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onQosFilterCallbackRegistered(ILandroid/net/QosFilter;)V

    const/4 p0, 0x1

    return p0

    :catch_26
    move-exception p0

    .line 140
    const-string v0, "failed linking to death recipient"

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method sendCmdUnregisterCallback()V
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mNetworkAgentInfo:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mAgentCallbackId:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onQosCallbackUnregistered(I)V

    return-void
.end method

.method sendEventEpsQosSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V
    .registers 4

    .line 154
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->validateOrSendErrorAndUnregister()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 157
    :cond_7
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/IQosCallback;->onQosEpsBearerSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 159
    const-string p1, "sendEventEpsQosSessionAvailable: remote exception"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method sendEventNrQosSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V
    .registers 4

    .line 165
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->validateOrSendErrorAndUnregister()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 168
    :cond_7
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/IQosCallback;->onNrQosSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 170
    const-string p1, "sendEventNrQosSessionAvailable: remote exception"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method sendEventQosCallbackError(I)V
    .registers 2

    .line 187
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/IQosCallback;->onError(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 189
    const-string p1, "sendEventQosCallbackError: remote exception"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method sendEventQosSessionLost(Landroid/net/QosSession;)V
    .registers 3

    .line 175
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->validateOrSendErrorAndUnregister()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 178
    :cond_7
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mCallback:Landroid/net/connectivity/android/net/IQosCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/IQosCallback;->onQosSessionLost(Landroid/net/QosSession;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 180
    const-string p1, "sendEventQosSessionLost: remote exception"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method unlinkToDeathRecipient()V
    .registers 3

    .line 121
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method
