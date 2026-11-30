.class public Lcom/android/server/wifi/WifiDiagnostics;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"


# static fields
.field public static final DRIVER_DUMP_SECTION_HEADER:Ljava/lang/String; = "Driver state dump"

.field public static final FIRMWARE_DUMP_SECTION_HEADER:Ljava/lang/String; = "FW Memory dump"

.field public static final LOGCAT_READ_TIMEOUT_MILLIS:J = 0x32L

.field private static final MinBufferSizes:[I

.field private static final MinWakeupIntervals:[I


# instance fields
.field private final mActiveInterfaces:Ljava/util/Set;

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mDriverVersion:Ljava/lang/String;

.field private mFirmwareVersion:Ljava/lang/String;

.field private mHalLogLevel:I

.field private final mHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

.field private mIsLoggingEventHandlerRegistered:Z

.field private final mJavaRuntime:Ljava/lang/Runtime;

.field private final mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

.field private mLastBugReportTime:J

.field private final mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

.field private final mLastDumpTime:Landroid/util/SparseLongArray;

.field private final mLastMileLogger:Lcom/android/server/wifi/LastMileLogger;

.field private mLatestIfaceLogged:Ljava/lang/String;

.field private final mLog:Lcom/android/server/wifi/WifiLog;

.field private mMaxRingBufferSizeBytes:I

.field private mPacketFatesForLastFailure:Lcom/android/server/wifi/WifiDiagnostics$PacketFates;

.field private mPerPacketRingBuffer:Lcom/android/server/wifi/WifiNative$RingBufferStatus;

.field private final mRingBufferData:Ljava/util/HashMap;

.field private mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

.field private mSupportedFeatureSet:I

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWorkerThreadHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$Gt-9pe676kf0X_b8v1soRbtS-fY(Lcom/android/server/wifi/WifiDiagnostics;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->lambda$triggerBugReportDataCapture$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$rz9KIhBY3l7fV85dTTlrETh9t0I(Lcom/android/server/wifi/WifiDiagnostics;I[B)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->lambda$triggerAlertDataCapture$1(I[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDiagnostics;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcompressToBase64(Lcom/android/server/wifi/WifiDiagnostics;[B)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->compressToBase64([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x3c

    const/16 v1, 0xa

    const/4 v2, 0x0

    const/16 v3, 0xe10

    .line 114
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiDiagnostics;->MinWakeupIntervals:[I

    const/16 v0, 0x4000

    const/high16 v1, 0x10000

    .line 116
    filled-new-array {v2, v0, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiDiagnostics;->MinBufferSizes:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/BuildProperties;Lcom/android/server/wifi/LastMileLogger;Lcom/android/server/wifi/Clock;Landroid/os/Looper;)V
    .registers 11

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Landroid/util/SparseLongArray;

    invoke-direct {v0}, Landroid/util/SparseLongArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastDumpTime:Landroid/util/SparseLongArray;

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    .line 158
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    .line 159
    const-string v1, ""

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLatestIfaceLogged:Ljava/lang/String;

    .line 488
    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    .line 490
    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    .line 492
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    .line 494
    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDiagnostics$1;-><init>(Lcom/android/server/wifi/WifiDiagnostics;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    .line 165
    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    .line 166
    iput-object p3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 167
    iput-object p4, p0, Lcom/android/server/wifi/WifiDiagnostics;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 168
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mIsLoggingEventHandlerRegistered:Z

    .line 169
    const-string p1, "WifiDiags"

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiInjector;->makeLog(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    .line 170
    iput-object p5, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastMileLogger:Lcom/android/server/wifi/LastMileLogger;

    .line 171
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getJavaRuntime()Ljava/lang/Runtime;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mJavaRuntime:Ljava/lang/Runtime;

    .line 172
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 173
    iput-object p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 174
    iput-object p6, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    .line 175
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWorkerThreadHandler:Landroid/os/Handler;

    return-void
.end method

.method private captureBugreport(IZ)Lcom/android/server/wifi/WifiDiagnostics$BugReport;
    .registers 12

    .line 681
    new-instance v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiDiagnostics$BugReport;-><init>(Lcom/android/server/wifi/WifiDiagnostics;)V

    .line 682
    iput p1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->errorCode:I

    .line 683
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->systemTimeMs:J

    .line 684
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelTimeNanos:J

    .line 686
    monitor-enter p0

    .line 687
    :try_start_14
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    if-eqz p1, :cond_58

    .line 688
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_58

    aget-object v4, p1, v3

    .line 690
    iget-object v5, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v6, v4, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/android/server/wifi/WifiNative;->getRingBufferData(Ljava/lang/String;)Z

    .line 691
    iget-object v5, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    iget-object v6, v4, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/util/ByteArrayRingBuffer;

    .line 692
    invoke-virtual {v5}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->getNumBuffers()I

    move-result v6

    new-array v6, v6, [[B

    move v7, v2

    .line 693
    :goto_37
    invoke-virtual {v5}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->getNumBuffers()I

    move-result v8

    if-ge v7, v8, :cond_4e

    .line 694
    invoke-virtual {v5, v7}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->getBuffer(I)[B

    move-result-object v8

    invoke-virtual {v8}, [B->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_37

    :catchall_4c
    move-exception p1

    goto :goto_7a

    .line 696
    :cond_4e
    iget-object v5, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->ringBuffers:Ljava/util/HashMap;

    iget-object v4, v4, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual {v5, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 699
    :cond_58
    monitor-exit p0
    :try_end_59
    .catchall {:try_start_14 .. :try_end_59} :catchall_4c

    const/16 p1, 0x7f

    .line 702
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->getLogcatSystem(I)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->logcatLines:Ljava/util/ArrayList;

    .line 703
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->getLogcatKernel(I)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelLogLines:Ljava/util/ArrayList;

    if-eqz p2, :cond_79

    .line 706
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNative;->getFwMemoryDump()[B

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->fwMemoryDump:[B

    .line 707
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->getDriverStateDump()[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    :cond_79
    return-object v0

    .line 699
    :goto_7a
    :try_start_7a
    monitor-exit p0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_4c

    throw p1
.end method

.method private clearVerboseLogs()V
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 554
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_18

    .line 555
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiDiagnostics$BugReport;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->clearVerboseLogs()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 558
    :cond_18
    :goto_18
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 559
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiDiagnostics$BugReport;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->clearVerboseLogs()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_2e
    return-void
.end method

.method private compressToBase64([B)Ljava/lang/String;
    .registers 7

    .line 725
    new-instance v0, Ljava/util/zip/Deflater;

    invoke-direct {v0}, Ljava/util/zip/Deflater;-><init>()V

    const/4 v1, 0x1

    .line 726
    invoke-virtual {v0, v1}, Ljava/util/zip/Deflater;->setLevel(I)V

    .line 727
    invoke-virtual {v0, p1}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 728
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 729
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v2, p1

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v2, 0x400

    .line 730
    new-array v2, v2, [B

    .line 732
    :goto_19
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_28

    .line 733
    invoke-virtual {v0, v2}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v3

    .line 734
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_19

    .line 738
    :cond_28
    :try_start_28
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 739
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2e} :catch_3c

    .line 746
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 753
    array-length v0, p0

    array-length v1, p1

    if-ge v0, v1, :cond_37

    move-object p1, p0

    .line 752
    :cond_37
    invoke-static {p1, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 741
    :catch_3c
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v0, "ByteArrayOutputStream close error"

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    .line 742
    invoke-static {p1, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dumpPacketFates(Ljava/io/PrintWriter;)V
    .registers 6

    .line 834
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mPacketFatesForLastFailure:Lcom/android/server/wifi/WifiDiagnostics$PacketFates;

    .line 835
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->isHalVerboseLoggingEnabled()Z

    move-result v1

    .line 834
    const-string v2, "Last failed connection fates"

    invoke-static {p1, v2, v0, v1}, Lcom/android/server/wifi/WifiDiagnostics;->dumpPacketFatesInternal(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/wifi/WifiDiagnostics$PacketFates;Z)V

    .line 836
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->fetchPacketFatesForAllClientIfaces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;

    .line 837
    const-string v2, "Latest fates"

    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->isHalVerboseLoggingEnabled()Z

    move-result v3

    invoke-static {p1, v2, v1, v3}, Lcom/android/server/wifi/WifiDiagnostics;->dumpPacketFatesInternal(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/wifi/WifiDiagnostics$PacketFates;Z)V

    goto :goto_13

    :cond_29
    return-void
.end method

.method private static dumpPacketFatesInternal(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/wifi/WifiDiagnostics$PacketFates;Z)V
    .registers 6

    if-nez p2, :cond_c

    .line 844
    const-string p2, "No fates fetched for \"%s\"\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void

    .line 847
    :cond_c
    iget-object v0, p2, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;->mergedFates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1e

    .line 848
    const-string p2, "HAL provided zero fates for \"%s\"\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void

    .line 852
    :cond_1e
    const-string v0, "--------------------- %s ----------------------\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 853
    iget-object p1, p2, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;->clientModeManagerInfo:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ClientModeManagerInfo=%s ---------------\n"

    invoke-virtual {p0, v0, p1}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 855
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 856
    invoke-static {}, Lcom/android/server/wifi/WifiNative$FateReport;->getTableHeader()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 857
    iget-object p2, p2, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;->mergedFates:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_44
    :goto_44
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNative$FateReport;

    .line 858
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative$FateReport;->toTableRowString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    if-eqz p3, :cond_44

    .line 862
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative$FateReport;->toVerboseStringWithPiiAllowed()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 863
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_44

    :cond_66
    if-eqz p3, :cond_77

    const/4 p2, 0x0

    .line 868
    new-array p2, p2, [Ljava/lang/Object;

    const-string p3, "\n>>> VERBOSE PACKET FATE DUMP <<<\n\n"

    invoke-virtual {p0, p3, p2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 869
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 872
    :cond_77
    const-string p1, "--------------------------------------------------------------------"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private enableVerboseLoggingForDogfood()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method private fetchPacketFatesForAllClientIfaces()Ljava/util/List;
    .registers 4

    .line 824
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 825
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    .line 826
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 827
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ClientModeManager;

    .line 828
    new-instance v2, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;-><init>(Lcom/android/server/wifi/ClientModeManager;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_28
    return-object v0
.end method

.method private fetchRingBuffers()Z
    .registers 11

    .line 564
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 566
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getRingBufferStatus()[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    const/4 v2, 0x0

    if-eqz v0, :cond_3a

    .line 568
    array-length v3, v0

    move v4, v2

    :goto_13
    if-ge v4, v3, :cond_41

    aget-object v5, v0, v4

    .line 570
    iget-object v6, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    iget-object v7, v5, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2f

    .line 571
    iget-object v6, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    iget-object v7, v5, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    new-instance v8, Lcom/android/server/wifi/util/ByteArrayRingBuffer;

    iget v9, p0, Lcom/android/server/wifi/WifiDiagnostics;->mMaxRingBufferSizeBytes:I

    invoke-direct {v8, v9}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;-><init>(I)V

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    :cond_2f
    iget v6, v5, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->flag:I

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_37

    .line 575
    iput-object v5, p0, Lcom/android/server/wifi/WifiDiagnostics;->mPerPacketRingBuffer:Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    :cond_37
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 579
    :cond_3a
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v3, "no ring buffers found"

    invoke-interface {v0, v3}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    .line 582
    :cond_41
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    if-eqz p0, :cond_46

    return v1

    :cond_46
    return v2
.end method

.method private flushDump(I)Z
    .registers 10

    const/4 v0, 0x7

    const/4 v1, 0x0

    if-ne p1, v0, :cond_5

    return v1

    .line 665
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    .line 666
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastDumpTime:Landroid/util/SparseLongArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseLongArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_23

    .line 668
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastDumpTime:Landroid/util/SparseLongArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseLongArray;->valueAt(I)J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0x927c0

    cmp-long v0, v4, v6

    if-gez v0, :cond_23

    return v1

    .line 672
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->flushRingBufferData()Z

    move-result v0

    if-nez v0, :cond_33

    .line 673
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "could not flush ringbuffer"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    return v1

    .line 676
    :cond_33
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastDumpTime:Landroid/util/SparseLongArray;

    invoke-virtual {p0, p1, v2, v3}, Landroid/util/SparseLongArray;->put(IJ)V

    const/4 p0, 0x1

    return p0
.end method

.method private getLogcat(Ljava/lang/String;I)Ljava/util/ArrayList;
    .registers 8

    .line 778
    const-string v0, "logcat -b "

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 781
    :try_start_8
    iget-object v3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mJavaRuntime:Ljava/lang/Runtime;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -t "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 782
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    .line 783
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 782
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiDiagnostics;->readLogcatStreamLinesWithTimeout(Ljava/io/BufferedReader;Ljava/util/List;)V

    .line 784
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    .line 785
    invoke-virtual {v2}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 784
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiDiagnostics;->readLogcatStreamLinesWithTimeout(Ljava/io/BufferedReader;Ljava/util/List;)V

    .line 786
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x32

    invoke-virtual {v2, v3, v4, p1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_4b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_4b} :catch_51
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_4b} :catch_51
    .catchall {:try_start_8 .. :try_end_4b} :catchall_4f

    .line 791
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    return-object v1

    :catchall_4f
    move-exception p0

    goto :goto_6b

    :catch_51
    move-exception p1

    .line 788
    :try_start_52
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p2, "Exception while capturing logcat: %"

    invoke-interface {p0, p2}, Lcom/android/server/wifi/WifiLog;->dump(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V
    :try_end_65
    .catchall {:try_start_52 .. :try_end_65} :catchall_4f

    if-eqz v2, :cond_6a

    .line 791
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_6a
    return-object v1

    :goto_6b
    if-eqz v2, :cond_70

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 793
    :cond_70
    throw p0
.end method

.method private getLogcatKernel(I)Ljava/util/ArrayList;
    .registers 3

    .line 804
    const-string v0, "kernel"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->getLogcat(Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private getLogcatSystem(I)Ljava/util/ArrayList;
    .registers 3

    .line 799
    const-string v0, "main,system,crash"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->getLogcat(Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private isHalVerboseLoggingEnabled()Z
    .registers 2

    .line 550
    iget p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    const/4 v0, 0x1

    if-le p0, v0, :cond_6

    return v0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$triggerAlertDataCapture$1(I[B)V
    .registers 4

    .line 307
    monitor-enter p0

    .line 308
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->isHalVerboseLoggingEnabled()Z

    move-result v0

    .line 309
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_47

    .line 311
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiDiagnostics;->captureBugreport(IZ)Lcom/android/server/wifi/WifiDiagnostics$BugReport;

    move-result-object v0

    .line 312
    monitor-enter p0

    .line 313
    :try_start_b
    iput-object p2, v0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->alertData:[B

    .line 314
    iget-object p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->addLast(Ljava/lang/Object;)V

    .line 317
    iget-object p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f01001d

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p2

    .line 319
    invoke-interface {p2}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    const/16 p1, 0xa

    .line 320
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->flushDump(I)Z

    goto :goto_43

    :catchall_41
    move-exception p1

    goto :goto_45

    .line 322
    :cond_43
    :goto_43
    monitor-exit p0

    return-void

    :goto_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_b .. :try_end_46} :catchall_41

    throw p1

    :catchall_47
    move-exception p1

    .line 309
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p1
.end method

.method private synthetic lambda$triggerBugReportDataCapture$0(I)V
    .registers 2

    .line 300
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->captureBugReportData(I)V

    return-void
.end method

.method private readLogcatStreamLinesWithTimeout(Ljava/io/BufferedReader;Ljava/util/List;)V
    .registers 9

    .line 764
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 765
    :goto_6
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x32

    add-long/2addr v4, v0

    cmp-long v2, v2, v4

    if-gez v2, :cond_2c

    .line 767
    :goto_13
    invoke-virtual {p1}, Ljava/io/BufferedReader;->ready()Z

    move-result v2

    if-eqz v2, :cond_24

    .line 768
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_20

    goto :goto_2c

    .line 770
    :cond_20
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 772
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    const-wide/16 v3, 0x5

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/Clock;->sleep(J)V

    goto :goto_6

    :cond_2c
    :goto_2c
    return-void
.end method

.method private resizeRingBuffers()V
    .registers 4

    .line 586
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/util/ByteArrayRingBuffer;

    .line 587
    iget v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mMaxRingBufferSizeBytes:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->resize(I)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method private shouldTakeBugreport(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12

    .line 1027
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 1028
    iget-wide v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReportTime:J

    sub-long/2addr v0, v2

    .line 1029
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1030
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->getBugReportMinWindowMs()I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    const-string v2, ")"

    const-string v3, "("

    const-string v4, "WifiDiags"

    if-gez v0, :cond_42

    iget-wide v5, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReportTime:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_42

    .line 1032
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Bugreport was filed recently, skip "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1035
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1036
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisabledAutoBugreportTitleAndDetails()Ljava/util/Set;

    move-result-object p0

    .line 1037
    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7c

    .line 1038
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Bugreport explicitly disabled "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_7c
    const/4 p0, 0x1

    return p0
.end method

.method private startLoggingAllExceptPerPacketBuffers()Z
    .registers 6

    .line 608
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 613
    :cond_6
    array-length v2, v0

    :goto_7
    if-ge v1, v2, :cond_18

    aget-object v3, v0, v1

    .line 615
    iget v4, v3, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->flag:I

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_12

    goto :goto_15

    .line 621
    :cond_12
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiDiagnostics;->startLoggingRingBuffer(Lcom/android/server/wifi/WifiNative$RingBufferStatus;)Z

    :goto_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private startLoggingRingBuffer(Lcom/android/server/wifi/WifiNative$RingBufferStatus;)Z
    .registers 9

    .line 629
    sget-object v0, Lcom/android/server/wifi/WifiDiagnostics;->MinWakeupIntervals:[I

    iget v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    aget v4, v0, v2

    .line 630
    sget-object v0, Lcom/android/server/wifi/WifiDiagnostics;->MinBufferSizes:[I

    aget v5, v0, v2

    .line 632
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v3, 0x0

    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiNative;->startLoggingRingBuffer(IIIILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17

    const/4 p0, 0x0

    return p0

    :cond_17
    const/4 p0, 0x1

    return p0
.end method

.method private startLoggingRingBuffers()V
    .registers 2

    .line 592
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->isHalVerboseLoggingEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 593
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->clearVerboseLogs()V

    .line 595
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    if-nez v0, :cond_10

    .line 596
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->fetchRingBuffers()Z

    .line 598
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    if-eqz v0, :cond_1d

    .line 600
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->stopLoggingAllBuffers()Z

    .line 601
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->resizeRingBuffers()V

    .line 602
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->startLoggingAllExceptPerPacketBuffers()Z

    :cond_1d
    return-void
.end method

.method private stopLoggingAllBuffers()Z
    .registers 5

    .line 649
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    if-eqz v0, :cond_10

    .line 650
    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_10

    aget-object v3, v0, v2

    .line 651
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiDiagnostics;->stopLoggingRingBuffer(Lcom/android/server/wifi/WifiNative$RingBufferStatus;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_10
    const/4 p0, 0x1

    return p0
.end method

.method private stopLoggingRingBuffer(Lcom/android/server/wifi/WifiNative$RingBufferStatus;)Z
    .registers 8

    .line 642
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v4, 0x0

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/WifiNative;->startLoggingRingBuffer(IIIILjava/lang/String;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private takeBugReportThroughBugreportManager(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 358
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/BugreportManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BugreportManager;

    .line 359
    new-instance v1, Landroid/os/BugreportParams;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/os/BugreportParams;-><init>(I)V

    .line 361
    :try_start_10
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/BugreportManager;->requestBugreport(Landroid/os/BugreportParams;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 362
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReportTime:J
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p1

    .line 364
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p2, "error taking bugreport: %"

    invoke-interface {p0, p2}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-void
.end method

.method private takeBugreportThroughBetterBug(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 999
    const-string v0, "Taking the bugreport "

    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;-><init>(Lcom/android/server/wifi/WifiDiagnostics;)V

    .line 1001
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setIssueTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    move-result-object v1

    .line 1002
    invoke-virtual {v1, p2}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setIssueDescription(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    move-result-object v1

    .line 1003
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setHappenedTimestamp(J)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    move-result-object v1

    .line 1004
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->build()Landroid/content/Intent;

    move-result-object v1

    .line 1006
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x100000

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 1007
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    .line 1008
    const-string v4, "WifiDiags"

    if-eqz v2, :cond_42

    .line 1009
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "BetterBugIntent is unsafe and skip bugreport through betterBug "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_42
    const/high16 v2, 0x10000000

    .line 1015
    :try_start_44
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1016
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 1017
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1018
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReportTime:J
    :try_end_70
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_70} :catch_72

    const/4 p0, 0x1

    return p0

    :catch_72
    move-exception p0

    .line 1021
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Error taking bugreport: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method private triggerAlertDataCapture(I[B)V
    .registers 5

    .line 305
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWorkerThreadHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDiagnostics;I[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public captureBugReportData(I)V
    .registers 4

    .line 283
    monitor-enter p0

    .line 284
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->isHalVerboseLoggingEnabled()Z

    move-result v0

    .line 285
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_18

    .line 286
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiDiagnostics;->captureBugreport(IZ)Lcom/android/server/wifi/WifiDiagnostics$BugReport;

    move-result-object v0

    .line 287
    monitor-enter p0

    .line 288
    :try_start_b
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->addLast(Ljava/lang/Object;)V

    .line 289
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->flushDump(I)Z

    .line 290
    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_15

    throw p1

    :catchall_18
    move-exception p1

    .line 285
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw p1
.end method

.method public declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    const-string p1, "Supported Feature set: "

    const-string p3, "Driver Version is: "

    const-string v0, "FW Version is: "

    monitor-enter p0

    .line 327
    :try_start_7
    const-string v1, "Chipset information :-----------------------------------------------"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 328
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mFirmwareVersion:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mDriverVersion:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 330
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mSupportedFeatureSet:I

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    move p3, p1

    .line 332
    :goto_41
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_75

    .line 333
    const-string v0, "--------------------------------------------------------------------"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Alert dump "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 336
    const-string v0, "--------------------------------------------------------------------"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_41

    :catchall_73
    move-exception p1

    goto :goto_d5

    .line 339
    :cond_75
    :goto_75
    iget-object p3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {p3}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_a7

    .line 340
    const-string p3, "--------------------------------------------------------------------"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 341
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Bug dump "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 342
    iget-object p3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;

    invoke-virtual {p3, p1}, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 343
    const-string p3, "--------------------------------------------------------------------"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_75

    .line 346
    :cond_a7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Last Flush Time: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastDumpTime:Landroid/util/SparseLongArray;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 347
    const-string p1, "--------------------------------------------------------------------"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 349
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiDiagnostics;->dumpPacketFates(Ljava/io/PrintWriter;)V

    .line 350
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastMileLogger:Lcom/android/server/wifi/LastMileLogger;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/LastMileLogger;->dump(Ljava/io/PrintWriter;)V

    .line 352
    const-string p1, "--------------------------------------------------------------------"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_d3
    .catchall {:try_start_7 .. :try_end_d3} :catchall_73

    .line 353
    monitor-exit p0

    return-void

    :goto_d5
    :try_start_d5
    monitor-exit p0
    :try_end_d6
    .catchall {:try_start_d5 .. :try_end_d6} :catchall_73

    throw p1
.end method

.method public declared-synchronized enableVerboseLogging(ZZ)V
    .registers 5

    monitor-enter p0

    .line 530
    :try_start_1
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f050095

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    mul-int/lit16 p1, p1, 0x400

    .line 532
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050096

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x400

    if-eqz p2, :cond_29

    const/4 p1, 0x2

    .line 535
    iput p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    .line 536
    iput v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mMaxRingBufferSizeBytes:I

    goto :goto_35

    :catchall_27
    move-exception p1

    goto :goto_49

    :cond_29
    const/4 p2, 0x1

    .line 538
    iput p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    .line 539
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->enableVerboseLoggingForDogfood()Z

    move-result p2

    if-eqz p2, :cond_33

    move p1, v0

    .line 540
    :cond_33
    iput p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mMaxRingBufferSizeBytes:I

    .line 543
    :goto_35
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_47

    .line 544
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p2, "verbosity changed: restart logging"

    invoke-interface {p1, p2}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    .line 545
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->startLoggingRingBuffers()V
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_27

    .line 547
    :cond_47
    monitor-exit p0

    return-void

    :goto_49
    :try_start_49
    monitor-exit p0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_27

    throw p1
.end method

.method declared-synchronized getAlertReports()Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;
    .registers 2

    monitor-enter p0

    .line 719
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastAlerts:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized getBugReports()Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;
    .registers 2

    monitor-enter p0

    .line 714
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastBugReports:Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized onRingBufferData(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    .registers 4

    monitor-enter p0

    .line 508
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBufferData:Ljava/util/HashMap;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/util/ByteArrayRingBuffer;

    if-eqz p1, :cond_13

    .line 510
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->appendBuffer([B)Z
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_11

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_15

    .line 512
    :cond_13
    :goto_13
    monitor-exit p0

    return-void

    :goto_15
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_11

    throw p1
.end method

.method declared-synchronized onWifiAlert(I[B)V
    .registers 4

    monitor-enter p0

    .line 515
    :try_start_1
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->triggerAlertDataCapture(I[B)V

    .line 519
    iget-object p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLatestIfaceLogged:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lcom/android/server/wifi/WifiMetrics;->logFirmwareAlert(Ljava/lang/String;I)V

    .line 520
    iget-object p2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiScoreCard()Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiScoreCard;->noteFirmwareAlert(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 521
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public declared-synchronized reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V
    .registers 5

    monitor-enter p0

    .line 268
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLastMileLogger:Lcom/android/server/wifi/LastMileLogger;

    invoke-interface {p2}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/LastMileLogger;->reportConnectionEvent(Ljava/lang/String;B)V

    const/4 v0, 0x2

    if-eq p1, v0, :cond_10

    const/4 v0, 0x3

    if-ne p1, v0, :cond_17

    .line 270
    :cond_10
    new-instance p1, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;-><init>(Lcom/android/server/wifi/ClientModeManager;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mPacketFatesForLastFailure:Lcom/android/server/wifi/WifiDiagnostics$PacketFates;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    .line 272
    :cond_17
    monitor-exit p0

    return-void

    :catchall_19
    move-exception p1

    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public declared-synchronized startLogging(Ljava/lang/String;)V
    .registers 5

    const-string v0, "startLogging() iface list is "

    const-string v1, "Interface: "

    monitor-enter p0

    .line 186
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 187
    const-string v0, "WifiDiags"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " had already started logging"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_25

    .line 188
    monitor-exit p0

    return-void

    :catchall_25
    move-exception p1

    goto :goto_7c

    .line 190
    :cond_27
    :try_start_27
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_58

    .line 191
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->getFirmwareVersion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mFirmwareVersion:Ljava/lang/String;

    .line 192
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->getDriverVersion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mDriverVersion:Ljava/lang/String;

    .line 193
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->getSupportedLoggerFeatureSet()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mSupportedFeatureSet:I

    .line 195
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mIsLoggingEventHandlerRegistered:Z

    if-nez v1, :cond_55

    .line 196
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->setLoggingEventHandler(Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mIsLoggingEventHandlerRegistered:Z

    .line 199
    :cond_55
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->startLoggingRingBuffers()V

    .line 202
    :cond_58
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 203
    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLatestIfaceLogged:Ljava/lang/String;

    .line 205
    const-string v1, "WifiDiags"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " after adding "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a
    .catchall {:try_start_27 .. :try_end_7a} :catchall_25

    .line 207
    monitor-exit p0

    return-void

    :goto_7c
    :try_start_7c
    monitor-exit p0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_25

    throw p1
.end method

.method public startPktFateMonitoring(Ljava/lang/String;)V
    .registers 3

    .line 881
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->startPktFateMonitoring(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 882
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to start packet fate monitoring"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method public declared-synchronized stopLogging(Ljava/lang/String;)V
    .registers 5

    const-string v0, "stopLogging() iface list is "

    const-string v1, "ifaceName: "

    monitor-enter p0

    .line 233
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 234
    const-string v0, "WifiDiags"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not in the start log user list"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_25

    .line 235
    monitor-exit p0

    return-void

    :catchall_25
    move-exception p1

    goto :goto_73

    .line 238
    :cond_27
    :try_start_27
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 240
    const-string v1, "WifiDiags"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " after removing "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mActiveInterfaces:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1
    :try_end_4d
    .catchall {:try_start_27 .. :try_end_4d} :catchall_25

    if-nez p1, :cond_51

    .line 244
    monitor-exit p0

    return-void

    .line 246
    :cond_51
    :try_start_51
    iget p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mHalLogLevel:I

    if-eqz p1, :cond_5b

    .line 247
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics;->stopLoggingAllBuffers()Z

    const/4 p1, 0x0

    .line 248
    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mRingBuffers:[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    .line 250
    :cond_5b
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mIsLoggingEventHandlerRegistered:Z

    if-eqz p1, :cond_71

    .line 251
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNative;->resetLogHandler()Z

    move-result p1

    if-nez p1, :cond_6e

    .line 252
    iget-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v0, "Fail to reset log handler"

    invoke-interface {p1, v0}, Lcom/android/server/wifi/WifiLog;->wC(Ljava/lang/String;)V

    :cond_6e
    const/4 p1, 0x0

    .line 258
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiDiagnostics;->mIsLoggingEventHandlerRegistered:Z
    :try_end_71
    .catchall {:try_start_51 .. :try_end_71} :catchall_25

    .line 260
    :cond_71
    monitor-exit p0

    return-void

    :goto_73
    :try_start_73
    monitor-exit p0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_25

    throw p1
.end method

.method public takeBugReport(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 1049
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-interface {v0}, Lcom/android/server/wifi/BuildProperties;->isUserBuild()Z

    move-result v0

    const-string v1, ")"

    const-string v2, "("

    const-string v3, "WifiDiags"

    if-nez v0, :cond_66

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f020080

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_66

    .line 1056
    :cond_1e
    const-string v0, "Subsystem Restart"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f02008e

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_50

    .line 1058
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "config_wifi_subsystem_restart_bugreport_enabled is disabled, skip "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1063
    :cond_50
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->shouldTakeBugreport(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_57

    goto :goto_65

    .line 1067
    :cond_57
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->logBugReport()V

    .line 1068
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugreportThroughBetterBug(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    .line 1069
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReportThroughBugreportManager(Ljava/lang/String;Ljava/lang/String;)V

    :cond_65
    :goto_65
    return-void

    .line 1051
    :cond_66
    :goto_66
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Bugreport can be triggered only in userdebug build, skip "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public triggerBugReportDataCapture(I)V
    .registers 4

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics;->mWorkerThreadHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiDiagnostics$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiDiagnostics$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiDiagnostics;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
