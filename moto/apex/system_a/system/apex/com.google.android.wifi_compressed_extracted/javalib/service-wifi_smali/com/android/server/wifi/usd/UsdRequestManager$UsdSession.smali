.class final Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;
.super Ljava/lang/Object;
.source "UsdRequestManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mCreationTimeMillis:J

.field private mIPublishSessionCallback:Landroid/net/wifi/usd/IPublishSessionCallback;

.field private mISubscribeSessionCallback:Landroid/net/wifi/usd/ISubscribeSessionCallback;

.field private mId:I

.field private mPublishConfig:Landroid/net/wifi/usd/PublishConfig;

.field private final mSessionPeers:Ljava/util/HashMap;

.field private mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

.field private mSubscribeConfig:Landroid/net/wifi/usd/SubscribeConfig;

.field final synthetic this$0:Lcom/android/server/wifi/usd/UsdRequestManager;


# direct methods
.method public static synthetic $r8$lambda$qARNCXcl1PG1mN8VsMzK4LPAQOA(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->lambda$binderDied$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCreationTimeMillis(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mCreationTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mIPublishSessionCallback:Landroid/net/wifi/usd/IPublishSessionCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mISubscribeSessionCallback:Landroid/net/wifi/usd/ISubscribeSessionCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmId(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPublishConfig(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/PublishConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mPublishConfig:Landroid/net/wifi/usd/PublishConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionRole(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscribeConfig(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/SubscribeConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSubscribeConfig:Landroid/net/wifi/usd/SubscribeConfig;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wifi/usd/UsdRequestManager;Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 5

    .line 251
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 193
    iput v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mId:I

    .line 194
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 203
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    .line 252
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 253
    iput-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mPublishConfig:Landroid/net/wifi/usd/PublishConfig;

    .line 254
    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mIPublishSessionCallback:Landroid/net/wifi/usd/IPublishSessionCallback;

    .line 257
    :try_start_1b
    invoke-interface {p3}, Landroid/net/wifi/usd/IPublishSessionCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const/4 p3, 0x0

    invoke-interface {p2, p0, p3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_23} :catch_24

    goto :goto_38

    :catch_24
    move-exception p2

    .line 259
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "UsdSession linkToDeath "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "UsdRequestManager"

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :goto_38
    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mCreationTimeMillis:J

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/usd/UsdRequestManager;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 5

    .line 267
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 193
    iput v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mId:I

    .line 194
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 203
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    .line 268
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 269
    iput-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSubscribeConfig:Landroid/net/wifi/usd/SubscribeConfig;

    .line 270
    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mISubscribeSessionCallback:Landroid/net/wifi/usd/ISubscribeSessionCallback;

    .line 273
    :try_start_1b
    invoke-interface {p3}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const/4 p3, 0x0

    invoke-interface {p2, p0, p3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_23} :catch_24

    goto :goto_38

    :catch_24
    move-exception p2

    .line 275
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "UsdSession linkToDeath "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "UsdRequestManager"

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    :goto_38
    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mCreationTimeMillis:J

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 1

    .line 282
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    return-void
.end method


# virtual methods
.method public addPeerOnce(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V
    .registers 5

    .line 224
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 225
    :cond_9
    invoke-static {}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$sfgetsNextPeerHash()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$sfputsNextPeerHash(I)V

    .line 226
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$maddPeerToGlobalMap(Lcom/android/server/wifi/usd/UsdRequestManager;ILcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V

    return-void
.end method

.method public binderDied()V
    .registers 3

    .line 282
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getPeerHash(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)I
    .registers 3

    .line 234
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getRole()Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 1

    .line 209
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-object p0
.end method

.method public releasePeers()V
    .registers 4

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 243
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v2, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$mremovePeerFromGlobalMap(Lcom/android/server/wifi/usd/UsdRequestManager;I)V

    goto :goto_a

    .line 245
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionPeers:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public sessionCleanup()V
    .registers 4

    .line 289
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->releasePeers()V

    .line 290
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_14

    .line 291
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mIPublishSessionCallback:Landroid/net/wifi/usd/IPublishSessionCallback;

    invoke-interface {v0}, Landroid/net/wifi/usd/IPublishSessionCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_1d

    .line 293
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mISubscribeSessionCallback:Landroid/net/wifi/usd/ISubscribeSessionCallback;

    invoke-interface {v0}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 295
    :goto_1d
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$misSingleSession(Lcom/android/server/wifi/usd/UsdRequestManager;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 296
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {v0, v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fputmRequesterRole(Lcom/android/server/wifi/usd/UsdRequestManager;Lcom/android/server/wifi/usd/UsdRequestManager$Role;)V

    .line 297
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$mstopCleaningUpExpiredSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)V

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 302
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    if-ne v0, v1, :cond_3b

    .line 300
    invoke-static {v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$mbroadcastSubscriberStatus(Lcom/android/server/wifi/usd/UsdRequestManager;)V

    goto :goto_3e

    .line 302
    :cond_3b
    invoke-static {v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$mbroadcastPublisherStatus(Lcom/android/server/wifi/usd/UsdRequestManager;)V

    .line 305
    :cond_3e
    :goto_3e
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 306
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mSessionRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-void
.end method

.method public setSessionId(I)V
    .registers 2

    .line 216
    iput p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->mId:I

    return-void
.end method
