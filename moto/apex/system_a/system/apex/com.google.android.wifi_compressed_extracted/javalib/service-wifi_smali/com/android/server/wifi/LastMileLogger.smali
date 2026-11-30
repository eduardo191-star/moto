.class public Lcom/android/server/wifi/LastMileLogger;
.super Ljava/lang/Object;
.source "LastMileLogger.java"


# instance fields
.field private final mBackgroundHandler:Landroid/os/Handler;

.field private mEventBufferPath:Ljava/lang/String;

.field private mEventEnablePath:Ljava/lang/String;

.field private mEventReleasePath:Ljava/lang/String;

.field private final mIfaceToConnectionStatus:Ljava/util/Map;

.field private mLastMileLogForLastFailure:[B

.field private mLastMileTraceHandle:Ljava/io/FileInputStream;

.field private mLog:Lcom/android/server/wifi/WifiLog;


# direct methods
.method public static synthetic $r8$lambda$T9DF7ddq_NpchFlCTbq7NYlxqC0(Lcom/android/server/wifi/LastMileLogger;ZZB)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/LastMileLogger;->lambda$reportConnectionEvent$0(ZZB)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;)V
    .registers 5

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mIfaceToConnectionStatus:Ljava/util/Map;

    .line 41
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mBackgroundHandler:Landroid/os/Handler;

    .line 42
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/kernel/tracing/instances/wifi/tracing_on"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 44
    const-string v0, "/sys/kernel/tracing/instances/wifi/trace"

    const-string v2, "/sys/kernel/tracing/instances/wifi/free_buffer"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/server/wifi/LastMileLogger;->initLastMileLogger(Lcom/android/server/wifi/WifiInjector;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_25
    const-string v0, "/sys/kernel/debug/tracing/instances/wifi/tracing_on"

    const-string v1, "/sys/kernel/debug/tracing/instances/wifi/free_buffer"

    const-string v2, "/sys/kernel/debug/tracing/instances/wifi/trace"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/server/wifi/LastMileLogger;->initLastMileLogger(Lcom/android/server/wifi/WifiInjector;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 7

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mIfaceToConnectionStatus:Ljava/util/Map;

    .line 55
    iput-object p5, p0, Lcom/android/server/wifi/LastMileLogger;->mBackgroundHandler:Landroid/os/Handler;

    .line 56
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/LastMileLogger;->initLastMileLogger(Lcom/android/server/wifi/WifiInjector;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private anyConnectionInProgress()Z
    .registers 2

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mIfaceToConnectionStatus:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private disableTracing()V
    .registers 3

    .line 150
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mEventEnablePath:Ljava/lang/String;

    const-string v1, "0"

    invoke-static {v0, v1}, Lcom/android/server/wifi/util/FileUtils;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    .line 152
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Failed to stop event tracing: %"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->r(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-void
.end method

.method private static dumpInternal(Ljava/io/PrintWriter;Ljava/lang/String;[B)V
    .registers 5

    if-eqz p2, :cond_1e

    .line 191
    array-length v0, p2

    const/4 v1, 0x1

    if-ge v0, v1, :cond_7

    goto :goto_1e

    .line 196
    :cond_7
    const-string v0, "-------------------------- %s ---------------------------\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 197
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 198
    const-string p1, "--------------------------------------------------------------------"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 192
    :cond_1e
    :goto_1e
    const-string p2, "No last mile log for \"%s\"\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method private enableTracing()V
    .registers 3

    .line 136
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->ensureFailSafeIsArmed()Z

    move-result v0

    if-nez v0, :cond_e

    .line 137
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v0, "Failed to arm fail-safe."

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    return-void

    .line 142
    :cond_e
    :try_start_e
    iget-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mEventEnablePath:Ljava/lang/String;

    const-string v1, "1"

    invoke-static {v0, v1}, Lcom/android/server/wifi/util/FileUtils;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    .line 144
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Failed to start event tracing: %"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->r(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-void
.end method

.method private ensureFailSafeIsArmed()Z
    .registers 4

    .line 166
    iget-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mLastMileTraceHandle:Ljava/io/FileInputStream;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 182
    :cond_6
    :try_start_6
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/android/server/wifi/LastMileLogger;->mEventReleasePath:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/wifi/LastMileLogger;->mLastMileTraceHandle:Ljava/io/FileInputStream;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_f} :catch_10

    return v1

    :catch_10
    move-exception v0

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Failed to open free_buffer pseudo-file: %"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->r(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    const/4 p0, 0x0

    return p0
.end method

.method private initLastMileLogger(Lcom/android/server/wifi/WifiInjector;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 129
    const-string v0, "LastMileLogger"

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiInjector;->makeLog(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    .line 130
    iput-object p2, p0, Lcom/android/server/wifi/LastMileLogger;->mEventBufferPath:Ljava/lang/String;

    .line 131
    iput-object p3, p0, Lcom/android/server/wifi/LastMileLogger;->mEventEnablePath:Ljava/lang/String;

    .line 132
    iput-object p4, p0, Lcom/android/server/wifi/LastMileLogger;->mEventReleasePath:Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$reportConnectionEvent$0(ZZB)V
    .registers 4

    if-nez p1, :cond_8

    if-eqz p2, :cond_8

    .line 72
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->enableTracing()V

    goto :goto_f

    :cond_8
    if-eqz p1, :cond_f

    if-nez p2, :cond_f

    .line 74
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->disableTracing()V

    :cond_f
    :goto_f
    const/4 p1, 0x2

    if-eq p3, p1, :cond_17

    const/4 p1, 0x3

    if-ne p3, p1, :cond_16

    goto :goto_17

    :cond_16
    return-void

    .line 78
    :cond_17
    :goto_17
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->readTrace()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/LastMileLogger;->mLastMileLogForLastFailure:[B

    return-void
.end method

.method private readTrace()[B
    .registers 4

    const/4 v0, 0x0

    .line 158
    :try_start_1
    iget-object v1, p0, Lcom/android/server/wifi/LastMileLogger;->mEventBufferPath:Ljava/lang/String;

    new-array v2, v0, [Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception v1

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/LastMileLogger;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v2, "Failed to read event trace: %"

    invoke-interface {p0, v2}, Lcom/android/server/wifi/WifiLog;->warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->r(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 161
    new-array p0, v0, [B

    return-object p0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 97
    const-string v0, "Last failed last-mile log"

    iget-object v1, p0, Lcom/android/server/wifi/LastMileLogger;->mLastMileLogForLastFailure:[B

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/LastMileLogger;->dumpInternal(Ljava/io/PrintWriter;Ljava/lang/String;[B)V

    .line 98
    const-string v0, "Latest last-mile log"

    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->readTrace()[B

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/android/server/wifi/LastMileLogger;->dumpInternal(Ljava/io/PrintWriter;Ljava/lang/String;[B)V

    return-void
.end method

.method public reportConnectionEvent(Ljava/lang/String;B)V
    .registers 6

    .line 64
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->anyConnectionInProgress()Z

    move-result v0

    .line 66
    iget-object v1, p0, Lcom/android/server/wifi/LastMileLogger;->mIfaceToConnectionStatus:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-direct {p0}, Lcom/android/server/wifi/LastMileLogger;->anyConnectionInProgress()Z

    move-result p1

    .line 70
    iget-object v1, p0, Lcom/android/server/wifi/LastMileLogger;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/LastMileLogger;ZZB)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
