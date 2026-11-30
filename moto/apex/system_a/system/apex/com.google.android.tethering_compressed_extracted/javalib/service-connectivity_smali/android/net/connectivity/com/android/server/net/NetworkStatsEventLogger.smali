.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;
.super Ljava/lang/Object;
.source "NetworkStatsEventLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;
    }
.end annotation


# static fields
.field public static final MAX_EVENTS_LOGS:I = 0x32


# instance fields
.field private final mEventChanges:Landroid/net/connectivity/android/util/LocalLog;

.field private final mPollEventCounts:[I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroid/net/connectivity/android/util/LocalLog;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mEventChanges:Landroid/net/connectivity/android/util/LocalLog;

    const/16 v0, 0xa

    .line 68
    new-array v0, v0, [I

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mPollEventCounts:[I

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 2

    .line 111
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->dumpPollCountsPerReason(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 112
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->dumpRecentPollEvents(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void
.end method

.method public dumpPollCountsPerReason(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 86
    const-string v0, "Poll counts per reason:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 87
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    const/4 v0, 0x0

    :goto_9
    const/16 v1, 0x9

    if-gt v0, v1, :cond_2f

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;->pollReasonNameOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mPollEventCounts:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 91
    :cond_2f
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 92
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void
.end method

.method public dumpRecentPollEvents(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 3

    .line 100
    const-string v0, "Recent poll events:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 102
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mEventChanges:Landroid/net/connectivity/android/util/LocalLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->reverseDump(Ljava/io/PrintWriter;)V

    .line 103
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 104
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void
.end method

.method public logPollEvent(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 6

    .line 77
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mEventChanges:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Poll(flags="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 78
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->mPollEventCounts:[I

    iget p1, p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;->reason:I

    aget p2, p0, p1

    add-int/lit8 p2, p2, 0x1

    aput p2, p0, p1

    return-void
.end method
