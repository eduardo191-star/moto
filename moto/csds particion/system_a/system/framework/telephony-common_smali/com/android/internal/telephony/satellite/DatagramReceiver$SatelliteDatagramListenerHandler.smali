.class public final Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;
.super Landroid/os/Handler;
.source "DatagramReceiver.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/DatagramReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SatelliteDatagramListenerHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;
    }
.end annotation


# static fields
.field public static final blacklist EVENT_RECEIVED_ACK:I = 0x3

.field public static final blacklist EVENT_RETRY_DELIVERING_RECEIVED_DATAGRAM:I = 0x2

.field public static final blacklist EVENT_SATELLITE_DATAGRAM_RECEIVED:I = 0x1


# instance fields
.field private final blacklist mListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/ISatelliteDatagramCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSubId:I


# direct methods
.method public static synthetic blacklist $r8$lambda$2SM74nd66lgEg2AtQl_0H0fztQY(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;JLandroid/telephony/satellite/SatelliteDatagram;ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->lambda$handleMessage$1(JLandroid/telephony/satellite/SatelliteDatagram;ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$cJpc320A-aYmOxyAOPNgZ6GnQ0Q(J)J
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->lambda$getDatagramId$0(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public constructor blacklist <init>(Landroid/os/Looper;I)V
    .registers 3
    .param p1    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 225
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 226
    iput p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    .line 227
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private blacklist deleteDatagram(J)V
    .registers 10

    .line 296
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "datagram_id="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 298
    :try_start_11
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmContentResolver(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v0, Landroid/provider/Telephony$SatelliteDatagrams;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v2, v0

    move-object v4, p0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_24
    .catch Landroid/database/SQLException; {:try_start_11 .. :try_end_24} :catch_87

    if-eqz v1, :cond_68

    .line 301
    :try_start_26
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_68

    .line 302
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmContentResolver(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, p0, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_53

    .line 305
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot delete datagram with datagramId: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_81

    :catchall_51
    move-exception p0

    goto :goto_89

    .line 307
    :cond_53
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Deleted datagram with datagramId: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    goto :goto_81

    .line 310
    :cond_68
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Datagram with datagramId: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " is not present in DB."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V
    :try_end_81
    .catchall {:try_start_26 .. :try_end_81} :catchall_51

    :goto_81
    if-eqz v1, :cond_a8

    .line 312
    :try_start_83
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_86
    .catch Landroid/database/SQLException; {:try_start_83 .. :try_end_86} :catch_87

    goto :goto_a8

    :catch_87
    move-exception p0

    goto :goto_94

    :goto_89
    if-eqz v1, :cond_93

    .line 298
    :try_start_8b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p1

    :try_start_90
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p0
    :try_end_94
    .catch Landroid/database/SQLException; {:try_start_90 .. :try_end_94} :catch_87

    .line 313
    :goto_94
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "deleteDatagram SQLException e:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    :cond_a8
    :goto_a8
    return-void
.end method

.method private blacklist getDatagramId()J
    .registers 6

    .line 253
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_36

    .line 256
    :try_start_a
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmContext(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "satellite_shared_pref"

    const/4 v2, 0x0

    .line 257
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fputmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;Landroid/content/SharedPreferences;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_20} :catch_21

    goto :goto_36

    :catch_21
    move-exception p0

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot get default shared preferences: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 264
    :cond_36
    :goto_36
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_77

    .line 265
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetmNextDatagramId()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    .line 266
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-string v2, "satellite_datagram_id_key"

    invoke-interface {p0, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    .line 267
    sget-wide v3, Lcom/android/internal/telephony/satellite/DatagramController;->MAX_DATAGRAM_ID:J

    rem-long/2addr v0, v3

    .line 268
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetmNextDatagramId()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 269
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 270
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_89

    .line 272
    :cond_77
    const-string p0, "Shared preferences is null - returning default datagramId"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 273
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetmNextDatagramId()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndUpdate(Ljava/util/function/LongUnaryOperator;)J

    move-result-wide v0

    :goto_89
    return-wide v0
.end method

.method private blacklist getTimeoutToReceiveAck()I
    .registers 2

    .line 247
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmContext(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e012e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method private blacklist insertDatagram(JLandroid/telephony/satellite/SatelliteDatagram;)V
    .registers 6
    .param p3    # Landroid/telephony/satellite/SatelliteDatagram;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 281
    new-instance p0, Landroid/content/ContentValues;

    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    .line 283
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 282
    const-string v1, "datagram_id"

    invoke-virtual {p0, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 284
    const-string v0, "datagram"

    .line 285
    invoke-virtual {p3}, Landroid/telephony/satellite/SatelliteDatagram;->getSatelliteDatagram()[B

    move-result-object p3

    .line 284
    invoke-virtual {p0, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 286
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p3

    invoke-static {p3}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmContentResolver(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/ContentResolver;

    move-result-object p3

    sget-object v0, Landroid/provider/Telephony$SatelliteDatagrams;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p3, v0, p0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    if-nez p0, :cond_3c

    .line 289
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Cannot insert datagram with datagramId: "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_50

    .line 291
    :cond_3c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Inserted datagram with datagramId: "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    :goto_50
    return-void
.end method

.method private static synthetic blacklist lambda$getDatagramId$0(J)J
    .registers 4

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    .line 274
    sget-wide v0, Lcom/android/internal/telephony/satellite/DatagramController;->MAX_DATAGRAM_ID:J

    rem-long/2addr p0, v0

    return-wide p0
.end method

.method private synthetic blacklist lambda$handleMessage$1(JLandroid/telephony/satellite/SatelliteDatagram;ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 13

    .line 367
    new-instance v6, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;

    move-object v0, v6

    move-wide v1, p1

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;-><init>(JLandroid/telephony/satellite/SatelliteDatagram;ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V

    .line 369
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->onSatelliteDatagramReceived(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;)V

    const/4 p1, 0x2

    .line 372
    invoke-virtual {p0, p1, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 373
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->getTimeoutToReceiveAck()I

    move-result p2

    int-to-long p2, p2

    .line 371
    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist onSatelliteDatagramReceived(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 319
    :try_start_0
    new-instance v5, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$1;

    invoke-direct {v5, p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$1;-><init>(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;)V

    .line 334
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->listener:Landroid/telephony/satellite/ISatelliteDatagramCallback;

    iget-wide v1, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    iget-object v3, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagram:Landroid/telephony/satellite/SatelliteDatagram;

    iget v4, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->pendingCount:I

    invoke-interface/range {v0 .. v5}, Landroid/telephony/satellite/ISatelliteDatagramCallback;->onSatelliteDatagramReceived(JLandroid/telephony/satellite/SatelliteDatagram;ILcom/android/internal/telephony/IVoidConsumer;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_26

    :catch_11
    move-exception p0

    .line 337
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "EVENT_SATELLITE_DATAGRAM_RECEIVED RemoteException: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    :goto_26
    return-void
.end method


# virtual methods
.method public blacklist addListener(Landroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 3
    .param p1    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 231
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteDatagramCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist getNumOfListeners()I
    .registers 1

    .line 243
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p0

    return p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 12
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 343
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_d8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b9

    const/4 v2, 0x3

    if-eq v0, v2, :cond_23

    .line 430
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SatelliteDatagramListenerHandler unknown event: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smloge(Ljava/lang/String;)V

    goto/16 :goto_18c

    .line 409
    :cond_23
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;

    .line 410
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    .line 411
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The datagram "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " should have been deleted."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    return-void

    .line 414
    :cond_57
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    .line 415
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 417
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-wide v3, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Received EVENT_RECEIVED_ACK datagramId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 419
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    if-gtz v0, :cond_18c

    .line 423
    iget-wide v0, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->deleteDatagram(J)V

    .line 424
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p0

    iget-wide v0, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_18c

    .line 401
    :cond_b9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received EVENT_RETRY_DELIVERING_RECEIVED_DATAGRAM datagramId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;->datagramId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 404
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->onSatelliteDatagramReceived(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$DatagramRetryArgument;)V

    goto/16 :goto_18c

    .line 345
    :cond_d8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 346
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 348
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/telephony/satellite/SatelliteDatagram;

    .line 349
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received EVENT_SATELLITE_DATAGRAM_RECEIVED for subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " pendingCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$smlogd(Ljava/lang/String;)V

    const/4 v7, 0x0

    if-gtz p1, :cond_11e

    if-nez v0, :cond_11e

    .line 354
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmDatagramController(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object v1

    iget v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    const/4 v3, 0x6

    invoke-virtual {v1, v2, v3, p1, v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    goto :goto_15e

    :cond_11e
    if-eqz v0, :cond_15e

    .line 358
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmDatagramController(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object v1

    iget v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    const/4 v3, 0x5

    invoke-virtual {v1, v2, v3, p1, v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 362
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->getDatagramId()J

    move-result-wide v3

    .line 363
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->getNumOfListeners()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    invoke-direct {p0, v3, v4, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->insertDatagram(JLandroid/telephony/satellite/SatelliteDatagram;)V

    .line 366
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    new-instance v9, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$$ExternalSyntheticLambda0;

    move-object v1, v9

    move-object v2, p0

    move-object v5, v0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;JLandroid/telephony/satellite/SatelliteDatagram;I)V

    invoke-interface {v8, v9}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    :cond_15e
    :goto_15e
    if-gtz p1, :cond_16e

    .line 378
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$fgetmDatagramController(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object v1

    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    invoke-virtual {v1, p0, v7, p1, v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    goto :goto_185

    .line 383
    :cond_16e
    new-instance p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$2;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler$2;-><init>(Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;)V

    .line 390
    new-instance v1, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    .line 389
    invoke-static {v1}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p1

    .line 391
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object v1

    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mSubId:I

    invoke-static {v1, p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$mpollPendingSatelliteDatagramsInternal(Lcom/android/internal/telephony/satellite/DatagramReceiver;ILjava/util/function/Consumer;)V

    .line 395
    :goto_185
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p0

    invoke-static {p0, v0, v7}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->-$$Nest$mreportMetrics(Lcom/android/internal/telephony/satellite/DatagramReceiver;Landroid/telephony/satellite/SatelliteDatagram;I)V

    :cond_18c
    :goto_18c
    return-void
.end method

.method public blacklist hasListeners()Z
    .registers 1

    .line 239
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public blacklist removeListener(Landroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 2
    .param p1    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 235
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteDatagramCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
