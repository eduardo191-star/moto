.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;
.super Ljava/lang/Object;
.source "MdnsReplySender.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;
    }
.end annotation


# static fields
.field static final MSG_SEND:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MdnsReplySender"


# instance fields
.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

.field private final mEnableDebugLog:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mPacketCreationBuffer:[B

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

.field private final mSrcReplies:Ljava/util/Map;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSrcReplies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSrcReplies:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 15

    .line 121
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    invoke-direct {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 9

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSrcReplies:Ljava/util/Map;

    .line 130
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    .line 131
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 132
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mPacketCreationBuffer:[B

    .line 133
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 134
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mEnableDebugLog:Z

    .line 135
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    .line 136
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-void
.end method

.method private createRawDnsPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B
    .registers 9

    .line 234
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mPacketCreationBuffer:[B

    invoke-virtual {v0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p0
    :try_end_8
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    .line 237
    :catch_9
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    iget v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->transactionId:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    .line 244
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(IILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 245
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mPacketCreationBuffer:[B

    .line 246
    invoke-virtual {p1, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p1

    .line 250
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "The message is too large to fit in a single packet. The additional records are not included."

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-object p1
.end method

.method static getReplyDestination(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;
    .registers 5

    .line 142
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    invoke-virtual {p0, v0}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    invoke-virtual {p0, v1}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_1e

    .line 148
    :cond_11
    invoke-virtual {p1, v0}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p1, v1}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1d
    return-object p1

    :cond_1e
    :goto_1e
    return-object p0
.end method


# virtual methods
.method public cancelAll()V
    .registers 3

    .line 261
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 262
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->removeMessages(Landroid/os/Handler;I)V

    return-void
.end method

.method public queueReply(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;)V
    .registers 16

    .line 159
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 161
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isKnownAnswerSuppressionEnabled()Z

    move-result v0

    .line 204
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    const/4 v2, 0x1

    if-eqz v0, :cond_c4

    .line 162
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    invoke-virtual {v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->removeEqualMessages(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 164
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSrcReplies:Ljava/util/Map;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    .line 165
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 166
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 167
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    if-eqz v0, :cond_41

    .line 169
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->answers:Ljava/util/List;

    invoke-virtual {v1, v5}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 170
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->additionalAnswers:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 171
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->knownAnswers:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 173
    :cond_41
    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->answers:Ljava/util/List;

    invoke-virtual {v1, v5}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 174
    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->additionalAnswers:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 175
    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->knownAnswers:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 180
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_54
    :goto_54
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 181
    invoke-virtual {v1, v6}, Landroid/util/ArraySet;->indexOf(Ljava/lang/Object;)I

    move-result v7

    if-ltz v7, :cond_54

    .line 182
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v8

    invoke-virtual {v1, v7}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v10

    const-wide/16 v12, 0x2

    div-long/2addr v10, v12

    cmp-long v6, v8, v10

    if-lez v6, :cond_54

    .line 183
    invoke-virtual {v1, v7}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    goto :goto_54

    .line 187
    :cond_7f
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v5

    if-nez v5, :cond_86

    goto :goto_e6

    .line 191
    :cond_86
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-wide v9, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->sendDelayMs:J

    if-nez v0, :cond_9a

    .line 195
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    :goto_98
    move-object v11, v0

    goto :goto_a3

    .line 196
    :cond_9a
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->getReplyDestination(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v0

    goto :goto_98

    :goto_a3
    iget-object v12, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct/range {v6 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;-><init>(Ljava/util/List;Ljava/util/List;JLjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;Ljava/util/List;)V

    .line 200
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSrcReplies:Ljava/util/Map;

    iget-object v1, v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    iget-object v3, v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    .line 202
    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    iget-wide v3, v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->sendDelayMs:J

    .line 201
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V

    goto :goto_cf

    .line 204
    :cond_c4
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    .line 205
    invoke-virtual {v0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    iget-wide v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->sendDelayMs:J

    .line 204
    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V

    .line 208
    :goto_cf
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mEnableDebugLog:Z

    if-eqz v0, :cond_e6

    .line 209
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scheduling "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    :cond_e6
    :goto_e6
    return-void
.end method

.method public sendNow(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)I
    .registers 6

    .line 220
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 221
    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasJoinedIpv6()Z

    move-result v0

    if-nez v0, :cond_27

    .line 222
    :cond_16
    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasJoinedIpv4()Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_38

    .line 226
    :cond_27
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->createRawDnsPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p1

    .line 227
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    new-instance v0, Ljava/net/DatagramPacket;

    array-length v2, p1

    invoke-direct {v0, p1, v1, v2, p2}, Ljava/net/DatagramPacket;-><init>([BIILjava/net/SocketAddress;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->send(Ljava/net/DatagramPacket;)V

    const/4 p0, 0x1

    return p0

    :cond_38
    :goto_38
    return v1
.end method
