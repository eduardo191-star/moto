.class public Lcom/android/server/wifi/hotspot2/ANQPRequestManager;
.super Ljava/lang/Object;
.source "ANQPRequestManager.java"


# static fields
.field public static final ANQP_REQUEST_ALARM_TAG:Ljava/lang/String; = "anqpRequestAlarm"

.field public static final BASE_HOLDOFF_TIME_MILLISECONDS:I = 0x2710

.field public static final MAX_HOLDOFF_COUNT:I = 0x6

.field private static final R1_ANQP_BASE_SET:Ljava/util/List;

.field private static final R2_ANQP_BASE_SET:Ljava/util/List;


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAnqpRequestListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mAnqpRequestPending:Z

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mHandler:Landroid/os/Handler;

.field private final mHoldOffInfo:Ljava/util/Map;

.field private final mPasspointHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

.field private final mPendingQueries:Ljava/util/Map;

.field private final mPendingRequest:Ljava/util/Queue;


# direct methods
.method static bridge synthetic -$$Nest$fputmAnqpRequestPending(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestPending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessNextRequest(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->processNextRequest()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 8

    .line 84
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPIPAddrAvailability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPNAIRealm:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v3, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQP3GPPNetwork:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v4, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v5, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSFriendlyName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v6, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    sget-object v7, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSConnCapability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    filled-new-array/range {v0 .. v7}, [Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->R1_ANQP_BASE_SET:Ljava/util/List;

    .line 94
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    filled-new-array {v0}, [Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->R2_ANQP_BASE_SET:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointEventHandler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V
    .registers 6

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingRequest:Ljava/util/Queue;

    .line 127
    new-instance v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;-><init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 137
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPasspointHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    .line 138
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 139
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getAlarmManager()Landroid/app/AlarmManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 140
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 141
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    .line 142
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingQueries:Ljava/util/Map;

    .line 143
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private canSendRequestNow(J)Z
    .registers 7

    .line 240
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;

    if-eqz p0, :cond_46

    .line 242
    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffExpirationTime:J

    cmp-long v2, v2, v0

    if-lez v2, :cond_46

    .line 243
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Not allowed to send ANQP request to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for another "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffExpirationTime:J

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " seconds"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ANQPRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_46
    const/4 p0, 0x1

    return p0
.end method

.method private static getRequestElementIDs(ZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;)Ljava/util/List;
    .registers 4

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 281
    sget-object v1, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->R1_ANQP_BASE_SET:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz p0, :cond_11

    .line 283
    sget-object p0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    :cond_11
    sget-object p0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R1:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    if-ne p1, p0, :cond_16

    return-object v0

    .line 291
    :cond_16
    sget-object p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->R2_ANQP_BASE_SET:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private processNextRequest()V
    .registers 11

    .line 167
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestPending:Z

    if-eqz v0, :cond_5

    goto :goto_2c

    .line 171
    :cond_5
    :goto_5
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingRequest:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;

    if-eqz v0, :cond_2a

    .line 173
    iget-wide v1, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mBssid:J

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->canSendRequestNow(J)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_5

    .line 177
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPasspointHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    iget-wide v2, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mBssid:J

    iget-boolean v4, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mRcOIs:Z

    iget-object v5, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-static {v4, v5}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->getRequestElementIDs(ZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->requestANQP(JLjava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_2a
    if-nez v0, :cond_2d

    :goto_2c
    return-void

    .line 187
    :cond_2d
    iget-wide v1, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mBssid:J

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->updateHoldOffInfo(J)V

    .line 188
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingQueries:Ljava/util/Map;

    iget-wide v2, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mBssid:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mAnqpNetworkKey:Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 192
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x7d0

    add-long v5, v0, v4

    iget-object v8, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v9, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    .line 190
    const-string v7, "anqpRequestAlarm"

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 196
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestPending:Z

    return-void
.end method

.method private updateHoldOffInfo(J)V
    .registers 7

    .line 258
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;

    if-nez v0, :cond_1d

    .line 260
    new-instance v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;-><init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;Lcom/android/server/wifi/hotspot2/ANQPRequestManager-IA;)V

    .line 261
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_1d
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p0

    iget p2, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffCount:I

    const/4 v1, 0x1

    shl-int v2, v1, p2

    mul-int/lit16 v2, v2, 0x2710

    int-to-long v2, v2

    add-long/2addr p0, v2

    iput-wide p0, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffExpirationTime:J

    const/4 p0, 0x6

    if-ge p2, p0, :cond_34

    add-int/2addr p2, v1

    .line 266
    iput p2, v0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffCount:I

    :cond_34
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 320
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingQueries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 322
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestPending:Z

    .line 324
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingRequest:Ljava/util/Queue;

    invoke-interface {p0}, Ljava/util/Queue;->clear()V

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 9

    .line 304
    const-string v0, "ANQPRequestManager - Begin ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 305
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 306
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 307
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "For BBSID: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 308
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "holdOffCount: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;

    iget v3, v3, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Not allowed to send ANQP request for another "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 310
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;

    iget-wide v3, v1, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;->holdOffExpirationTime:J

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 311
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " seconds"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 309
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_f

    .line 313
    :cond_7c
    const-string p0, "ANQPRequestManager - End ---"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onRequestCompleted(JZ)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;
    .registers 5

    if-eqz p3, :cond_b

    .line 224
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mHoldOffInfo:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_b
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {p3, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 p3, 0x0

    .line 228
    iput-boolean p3, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mAnqpRequestPending:Z

    .line 229
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->processNextRequest()V

    .line 230
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingQueries:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    return-object p0
.end method

.method public requestANQPElements(JLcom/android/server/wifi/hotspot2/ANQPNetworkKey;ZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;)V
    .registers 13

    .line 162
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPendingRequest:Ljava/util/Queue;

    new-instance v1, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;

    move-wide v2, p1

    move-object v6, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;-><init>(JZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 163
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->processNextRequest()V

    return-void
.end method

.method public requestVenueUrlAnqpElement(JLcom/android/server/wifi/hotspot2/ANQPNetworkKey;)Z
    .registers 4

    .line 207
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->mPasspointHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->requestVenueUrlAnqp(J)Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 p0, 0x1

    return p0
.end method
