.class public abstract Lcom/android/server/wifi/WifiNative$FateReport;
.super Ljava/lang/Object;
.source "WifiNative.java"


# static fields
.field static final dateFormatter:Ljava/text/SimpleDateFormat;


# instance fields
.field public final mDriverTimestampUSec:J

.field public final mEstimatedWallclockMSec:J

.field public final mFate:B

.field public final mFrameBytes:[B

.field public final mFrameType:B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 4728
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/WifiNative$FateReport;->dateFormatter:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method constructor <init>(BJB[B)V
    .registers 6

    .line 4736
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4737
    iput-byte p1, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFate:B

    .line 4738
    iput-wide p2, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mDriverTimestampUSec:J

    .line 4740
    invoke-static {p2, p3}, Lcom/android/server/wifi/WifiNative$FateReport;->convertDriverTimestampUSecToWallclockMSec(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mEstimatedWallclockMSec:J

    .line 4741
    iput-byte p4, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameType:B

    .line 4742
    iput-object p5, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameBytes:[B

    return-void
.end method

.method private static convertDriverTimestampUSecToWallclockMSec(J)J
    .registers 9

    .line 4809
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 4810
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    .line 4811
    div-long/2addr p0, v4

    const-wide/32 v4, 0x418937

    .line 4813
    rem-long/2addr v2, v4

    cmp-long v6, v2, p0

    if-gez v6, :cond_14

    add-long/2addr v2, v4

    :cond_14
    sub-long/2addr v2, p0

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static frameTypeToString(B)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_13

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x2

    if-eq p0, v0, :cond_d

    .line 4799
    invoke-static {p0}, Ljava/lang/Byte;->toString(B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4797
    :cond_d
    const-string p0, "802.11 management"

    return-object p0

    .line 4795
    :cond_10
    const-string p0, "data"

    return-object p0

    .line 4793
    :cond_13
    const-string p0, "unknown"

    return-object p0
.end method

.method public static getTableHeader()Ljava/lang/String;
    .registers 11

    .line 4777
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 4778
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 4779
    const-string v7, "Type"

    const-string v8, "Result"

    const-string v2, "Time usec"

    const-string v3, "Walltime"

    const-string v4, "Direction"

    const-string v5, "Fate"

    const-string v6, "Protocol"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "\n%-15s  %-12s  %-9s  %-32s  %-12s  %-23s  %s\n"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4781
    const-string v9, "----"

    const-string v10, "------"

    const-string v4, "---------"

    const-string v5, "--------"

    const-string v6, "---------"

    const-string v7, "----"

    const-string v8, "--------"

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%-15s  %-12s  %-9s  %-32s  %-12s  %-23s  %s\n"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4783
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected abstract directionToString()Ljava/lang/String;
.end method

.method protected abstract fateToString()Ljava/lang/String;
.end method

.method public toTableRowString()Ljava/lang/String;
    .registers 14

    .line 4746
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 4747
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 4748
    new-instance v2, Lcom/android/server/wifi/util/FrameParser;

    iget-byte v3, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameType:B

    iget-object v4, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameBytes:[B

    invoke-direct {v2, v3, v4}, Lcom/android/server/wifi/util/FrameParser;-><init>(B[B)V

    .line 4749
    sget-object v3, Lcom/android/server/wifi/WifiNative$FateReport;->dateFormatter:Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 4750
    iget-wide v4, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mDriverTimestampUSec:J

    .line 4751
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-instance v4, Ljava/util/Date;

    iget-wide v7, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mEstimatedWallclockMSec:J

    invoke-direct {v4, v7, v8}, Ljava/util/Date;-><init>(J)V

    .line 4752
    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 4753
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative$FateReport;->directionToString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative$FateReport;->fateToString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v2, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    iget-object v11, v2, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    iget-object v12, v2, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object p0

    .line 4750
    const-string v2, "%-15s  %12s  %-9s  %-32s  %-12s  %-23s  %s\n"

    invoke-virtual {v1, v2, p0}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4755
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toVerboseStringWithPiiAllowed()Ljava/lang/String;
    .registers 6

    .line 4759
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 4760
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 4761
    new-instance v2, Lcom/android/server/wifi/util/FrameParser;

    iget-byte v3, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameType:B

    iget-object v4, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameBytes:[B

    invoke-direct {v2, v3, v4}, Lcom/android/server/wifi/util/FrameParser;-><init>(B[B)V

    .line 4762
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative$FateReport;->directionToString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Frame direction: %s\n"

    invoke-virtual {v1, v4, v3}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4763
    iget-wide v3, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mDriverTimestampUSec:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Frame timestamp: %d\n"

    invoke-virtual {v1, v4, v3}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4764
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative$FateReport;->fateToString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Frame fate: %s\n"

    invoke-virtual {v1, v4, v3}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4765
    iget-byte v3, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameType:B

    invoke-static {v3}, Lcom/android/server/wifi/WifiNative$FateReport;->frameTypeToString(B)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Frame type: %s\n"

    invoke-virtual {v1, v4, v3}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4766
    iget-object v3, v2, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Frame protocol: %s\n"

    invoke-virtual {v1, v4, v3}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4767
    iget-object v2, v2, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Frame protocol type: %s\n"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4768
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameBytes:[B

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Frame length: %d\n"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 4769
    const-string v2, "Frame bytes"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    .line 4770
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFrameBytes:[B

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->dumpHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    .line 4771
    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    .line 4772
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
