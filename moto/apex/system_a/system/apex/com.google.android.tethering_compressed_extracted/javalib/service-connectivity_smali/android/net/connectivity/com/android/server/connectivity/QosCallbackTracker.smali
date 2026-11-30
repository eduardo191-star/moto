.class public Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;
.super Ljava/lang/Object;
.source "QosCallbackTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QosCallbackTracker"


# instance fields
.field private final mConnections:Ljava/util/List;

.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

.field private mPreviousAgentCallbackId:I


# direct methods
.method public static synthetic $r8$lambda$EbcWph6-DPPvXPP-4hKtdu_cS0w(Landroid/os/IBinder;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)Z
    .registers 2

    .line 121
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$MR90_XQz4MWTHFS1h2SGdUoYab8(Landroid/net/QosSession;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 2

    .line 219
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventQosSessionLost(Landroid/net/QosSession;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O-ZIMkiFrMwwmRuRNeFleJntwKY(Landroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 193
    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventEpsQosSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OjtIr28ORxNZj0U48gq3KttmNdA(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->lambda$registerCallback$0(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$X4aIASu08Iwgw2VKo9s96__KNko(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILandroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->lambda$sendEventQosCallbackError$7(ILandroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fCGcEhJilSB-BFsqQh7kiafOHBw(ILandroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)Z
    .registers 2

    .line 267
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getAgentCallbackId()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$fZVHLOjzPcHuorHRB_VnniPrzb0(Landroid/os/IBinder;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)Z
    .registers 2

    .line 161
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ganTK6sBIpA2VYf1tYSISx8JxYc(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->lambda$unregisterCallback$2(Landroid/net/connectivity/android/net/IQosCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ncoxawohRTzwPW70Gy7NGFRcW9I(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 207
    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventNrQosSessionAvailable(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tXnBcWbnBmfMONwMMwbFHYXYcbc(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->lambda$runOnAgentConnection$9(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;)V
    .registers 4

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mPreviousAgentCallbackId:I

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    .line 82
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    .line 83
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    return-void
.end method

.method private handleRegisterCallback(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 107
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->handleRegisterCallbackInternal(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    move-result-object p1

    if-eqz p1, :cond_21

    .line 109
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "handleRegisterCallback: added callback "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getAgentCallbackId()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->log(Ljava/lang/String;)V

    .line 110
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 112
    :cond_21
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;->decrementCount(I)V

    return-void
.end method

.method private handleRegisterCallbackInternal(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;
    .registers 14

    .line 120
    invoke-interface {p1}, Landroid/net/connectivity/android/net/IQosCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 121
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda2;-><init>(Landroid/os/IBinder;)V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 123
    const-string p0, "handleRegisterCallback: Callbacks can only be register once."

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->logwtf(Ljava/lang/String;)V

    return-object v1

    .line 127
    :cond_18
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mPreviousAgentCallbackId:I

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mPreviousAgentCallbackId:I

    .line 130
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILandroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 134
    invoke-virtual {v6}, Landroid/net/QosFilter;->validate()I

    move-result p0

    if-eqz p0, :cond_32

    .line 136
    invoke-virtual {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventQosCallbackError(I)V

    return-object v1

    .line 141
    :cond_32
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendCmdRegisterCallback()Z

    move-result p0

    if-nez p0, :cond_43

    .line 143
    const-string p0, "handleRegisterCallback: error sending register callback"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->log(Ljava/lang/String;)V

    .line 144
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    invoke-virtual {p0, v7}, Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;->decrementCount(I)V

    return-object v1

    :cond_43
    return-object v2
.end method

.method private handleUnregisterCallback(Landroid/os/IBinder;Z)V
    .registers 5

    .line 160
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda3;-><init>(Landroid/os/IBinder;)V

    .line 161
    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result p1

    if-gez p1, :cond_13

    .line 163
    const-string p0, "handleUnregisterCallback: no matching agentConnection"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->logw(Ljava/lang/String;)V

    return-void

    .line 166
    :cond_13
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleUnregisterCallback: unregister "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getAgentCallbackId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 169
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->log(Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;->decrementCount(I)V

    .line 174
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    if-eqz p2, :cond_43

    .line 177
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendCmdUnregisterCallback()V

    .line 179
    :cond_43
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->unlinkToDeathRecipient()V

    return-void
.end method

.method private synthetic lambda$registerCallback$0(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 100
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->handleRegisterCallback(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method

.method private synthetic lambda$runOnAgentConnection$9(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V
    .registers 6

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2b

    .line 269
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " missing callback id"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->loge(Ljava/lang/String;)V

    return-void

    .line 273
    :cond_2b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    invoke-interface {p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;->execute(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V

    return-void
.end method

.method private synthetic lambda$sendEventQosCallbackError$7(ILandroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 232
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventQosCallbackError(I)V

    .line 233
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->handleUnregisterCallback(Landroid/os/IBinder;Z)V

    return-void
.end method

.method private synthetic lambda$unregisterCallback$2(Landroid/net/connectivity/android/net/IQosCallback;)V
    .registers 3

    .line 155
    invoke-interface {p1}, Landroid/net/connectivity/android/net/IQosCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->handleUnregisterCallback(Landroid/os/IBinder;Z)V

    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 2

    .line 278
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 2

    .line 286
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static logw(Ljava/lang/String;)V
    .registers 2

    .line 282
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static logwtf(Ljava/lang/String;)V
    .registers 2

    .line 290
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private runOnAgentConnection(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V
    .registers 6

    .line 265
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public handleNetworkReleased(Landroid/net/Network;)V
    .registers 6

    .line 246
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_8
    if-ltz v0, :cond_2b

    .line 247
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnections:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;

    .line 248
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_28

    .line 249
    :cond_1d
    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->sendEventQosCallbackError(I)V

    .line 253
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;->getBinder()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->handleUnregisterCallback(Landroid/os/IBinder;Z)V

    :goto_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_2b
    return-void
.end method

.method public registerCallback(Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 11

    .line 94
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    .line 97
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mNetworkRequestCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    invoke-virtual {v0, v4}, Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;->incrementCountOrThrow(I)V

    .line 99
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendEventEpsQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V
    .registers 5

    .line 192
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda7;

    invoke-direct {v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda7;-><init>(Landroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V

    const-string p2, "sendEventEpsQosSessionAvailable: "

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->runOnAgentConnection(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method

.method public sendEventNrQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V
    .registers 5

    .line 206
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;-><init>(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V

    const-string p2, "sendEventNrQosSessionAvailable: "

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->runOnAgentConnection(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method

.method public sendEventQosCallbackError(II)V
    .registers 4

    .line 230
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;I)V

    const-string p2, "sendEventQosCallbackError: "

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->runOnAgentConnection(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method

.method public sendEventQosSessionLost(ILandroid/net/QosSession;)V
    .registers 4

    .line 218
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda4;-><init>(Landroid/net/QosSession;)V

    const-string p2, "sendEventQosSessionLost: "

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->runOnAgentConnection(ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method

.method public unregisterCallback(Landroid/net/connectivity/android/net/IQosCallback;)V
    .registers 4

    .line 155
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
