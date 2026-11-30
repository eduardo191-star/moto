.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;
.super Ljava/lang/Object;
.source "MdnsInterfaceAdvertiser.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;
    }
.end annotation


# static fields
.field private static final DBG:Z

.field public static final EXIT_ANNOUNCEMENT_DELAY_MS:J = 0x64L


# instance fields
.field private final mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

.field private final mAnnouncingCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;

.field private final mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

.field private final mCbHandler:Landroid/os/Handler;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mPacketCreationBuffer:[B

.field private final mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

.field private final mProbingCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;

.field private final mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

.field private final mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;


# direct methods
.method public static synthetic $r8$lambda$Rf_h_r9YrgZjPIuMxVOyy6ydyTk(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->lambda$handlePacket$4(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$_B_c1gPihNBHfkY2U-P1goSwu_Q(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->lambda$handleProbingFinished$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ovZlzliClfpuJHALYvBMvfjPCsk(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->lambda$removeService$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$qCooPiKXY9a0igoZYlv9h_0fCPs(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->lambda$addService$2(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rOCZM3hE41qQsbsYAQgzOE-np1U(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;)Z
    .registers 2

    .line 149
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->getServiceId()I

    move-result p1

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result p0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCbHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecordRepository(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleProbingFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->handleProbingFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDBG()Z
    .registers 1

    .line 0
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->DBG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 52
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 19

    move-object/from16 v6, p9

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;

    const/4 v0, 0x0

    invoke-direct {v7, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser-IA;)V

    iput-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProbingCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;

    .line 57
    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;

    invoke-direct {v8, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser-IA;)V

    iput-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncingCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;

    move-object/from16 v0, p7

    .line 233
    invoke-virtual {p6, p3, v0, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;->makeRecordRepository(Landroid/os/Looper;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 234
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->updateAddresses(Ljava/util/List;)V

    .line 235
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 236
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    .line 237
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    .line 238
    invoke-virtual/range {p8 .. p8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->getTag()Ljava/lang/String;

    move-result-object v1

    move-object v3, p1

    move-object v2, p3

    move-object v4, p4

    move-object v0, p6

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;->makeReplySender(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    move-result-object v3

    move-object p1, v6

    iput-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    .line 240
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mPacketCreationBuffer:[B

    .line 241
    invoke-virtual/range {p8 .. p8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->getTag()Ljava/lang/String;

    move-result-object v2

    move-object v1, p6

    move-object/from16 v6, p8

    move-object v4, v3

    move-object v5, v8

    move-object v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;->makeMdnsAnnouncer(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    move-result-object p2

    move-object v3, v4

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    .line 243
    invoke-virtual/range {p8 .. p8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->getTag()Ljava/lang/String;

    move-result-object v1

    move-object v2, p3

    move-object/from16 v5, p8

    move-object v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;->makeMdnsProber(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    .line 245
    iput-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 246
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 19

    .line 224
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;

    invoke-direct {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method private handleProbingFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 7

    .line 131
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Probing finished for service "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 135
    :try_start_21
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->onProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    move-result-object v0
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_27} :catch_55

    .line 141
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->startSending(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;J)V

    .line 145
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getHostnameForServiceId(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_54

    .line 147
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 148
    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->restartAnnouncingForHostname(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 149
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    invoke-interface {v1, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 150
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->reannounceServices(Ljava/util/List;)V

    :cond_54
    return-void

    :catch_55
    move-exception p1

    .line 137
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Error building announcements"

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$addService$2(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 3

    .line 293
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    .line 294
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result p1

    .line 293
    invoke-interface {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;->onServiceProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;I)V

    return-void
.end method

.method private synthetic lambda$handlePacket$4(II)V
    .registers 4

    .line 441
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    invoke-interface {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;->onServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;II)V

    return-void
.end method

.method private synthetic lambda$handleProbingFinished$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 3

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    .line 133
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result p1

    .line 132
    invoke-interface {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;->onServiceProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;I)V

    return-void
.end method

.method private synthetic lambda$removeService$3()V
    .registers 2

    .line 324
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getServicesCount()I

    move-result v0

    if-nez v0, :cond_f

    .line 325
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;->onAllServicesRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    :cond_f
    return-void
.end method

.method private reannounceServices(Ljava/util/List;)V
    .registers 7

    .line 493
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    .line 494
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->getServiceId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 495
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    .line 496
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->getServiceId()I

    move-result v2

    const-wide/16 v3, 0x0

    .line 495
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->startSending(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;J)V

    goto :goto_4

    :cond_25
    return-void
.end method

.method private reprobeServices(Ljava/util/List;)V
    .registers 5

    .line 486
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    .line 487
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 488
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    goto :goto_4

    :cond_1f
    return-void
.end method


# virtual methods
.method public addService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)V
    .registers 7

    .line 278
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 279
    invoke-virtual {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)I

    move-result p2

    if-ltz p2, :cond_25

    .line 283
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " getting re-added, cancelling exit announcements"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 285
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 287
    :cond_25
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->setServiceProbing(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object p1

    .line 288
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->skipProbing()Z

    move-result p2

    if-eqz p2, :cond_35

    .line 289
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->handleProbingFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void

    .line 290
    :cond_35
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->isOffloadOnly()Z

    move-result p2

    if-eqz p2, :cond_5d

    .line 291
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "skip probing and announcing for offload only service "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 292
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 291
    invoke-virtual {p2, p3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 293
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 296
    :cond_5d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public destroyNow()V
    .registers 6

    .line 376
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->clearServices()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_19

    aget v3, v0, v2

    .line 377
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 378
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 380
    :cond_19
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->cancelAll()V

    .line 381
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->removePacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    return-void
.end method

.method public getRawOffloadPayload(I)[B
    .registers 4

    .line 477
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mPacketCreationBuffer:[B

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 478
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getOffloadPacket(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p1

    .line 477
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p0
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_c} :catch_d

    return-object p0

    :catch_d
    move-exception p1

    .line 480
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Cannot create rawOffloadPacket: "

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    .line 481
    new-array p0, p0, [B

    return-object p0
.end method

.method public getSentPacketCount(I)I
    .registers 3

    .line 354
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasActiveService(I)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 355
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getSentPacketCount(I)I

    move-result p0

    return p0
.end method

.method public getServiceRepliedRequestsCount(I)I
    .registers 3

    .line 346
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasActiveService(I)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 347
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getServiceRepliedRequestsCount(I)I

    move-result p0

    return p0
.end method

.method public getSocketInterfaceName()Ljava/lang/String;
    .registers 1

    .line 466
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->getInterface()Ljava/net/NetworkInterface;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public handlePacket([BILjava/net/InetSocketAddress;)V
    .registers 8

    .line 422
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-direct {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;-><init>([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p1
    :try_end_b
    .catch Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException; {:try_start_0 .. :try_end_b} :catch_bb

    .line 431
    new-instance p2, Ljava/net/InetSocketAddress;

    invoke-virtual {p3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p3

    invoke-direct {p2, v0, p3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 433
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 434
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getConflictingServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Ljava/util/Map;

    move-result-object p3

    .line 436
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_26
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 437
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 438
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 439
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;II)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_26

    .line 449
    :cond_51
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getReply(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    move-result-object p3

    .line 451
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->DBG:Z

    if-eqz v0, :cond_b2

    if-eqz p3, :cond_b2

    .line 452
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Parsed packet with transactionId("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->transactionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    .line 453
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " questions, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    .line 454
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " answers, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    .line 455
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " authority, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    .line 456
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " additional from "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 452
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    :cond_b2
    if-nez p3, :cond_b5

    goto :goto_df

    .line 459
    :cond_b5
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->queueReply(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;)V

    return-void

    :catch_bb
    move-exception p3

    .line 424
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Error parsing mDNS packet"

    invoke-virtual {v0, v1, p3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 425
    sget-boolean p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->DBG:Z

    if-eqz p3, :cond_df

    .line 426
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Packet: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    :cond_df
    :goto_df
    return-void
.end method

.method public isProbing(I)Z
    .registers 2

    .line 415
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->isProbing(I)Z

    move-result p0

    return p0
.end method

.method public maybeRestartProbingForConflict(I)Z
    .registers 4

    .line 388
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->setServiceProbing(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 391
    :cond_a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 392
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->restartForConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    const/4 p0, 0x1

    return p0
.end method

.method public removeService(I)V
    .registers 7

    .line 306
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasActiveService(I)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_4c

    .line 307
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 308
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    .line 309
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getHostnameForServiceId(I)Ljava/lang/String;

    move-result-object v0

    .line 310
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->exitService(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 319
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mAnnouncer:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    const-wide/16 v3, 0x64

    invoke-virtual {v2, p1, v1, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->startSending(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;J)V

    goto :goto_38

    .line 322
    :cond_29
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->removeService(I)V

    .line 323
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mCbHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_38
    if-eqz v0, :cond_4c

    .line 333
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 334
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->restartProbingForHostname(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 335
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->reprobeServices(Ljava/util/List;)V

    .line 336
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    .line 337
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->restartAnnouncingForHostname(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 338
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->reannounceServices(Ljava/util/List;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public renameServiceForConflict(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4

    .line 402
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->renameServiceForConflict(ILandroid/net/nsd/NsdServiceInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 406
    :cond_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mProber:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->restartForConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public start()V
    .registers 2

    .line 256
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->addPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    return-void
.end method

.method public updateAddresses(Ljava/util/List;)V
    .registers 2

    .line 364
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->updateAddresses(Ljava/util/List;)V

    return-void
.end method

.method public updateService(ILjava/util/Set;)V
    .registers 3

    .line 268
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->mRecordRepository:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->updateService(ILjava/util/Set;)V

    return-void
.end method
