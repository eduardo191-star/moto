.class Lcom/android/server/compos/IsolatedCompilationMetrics;
.super Ljava/lang/Object;
.source "IsolatedCompilationMetrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/compos/IsolatedCompilationMetrics$ScheduleJobResult;,
        Lcom/android/server/compos/IsolatedCompilationMetrics$CompilationResult;
    }
.end annotation


# static fields
.field public static final RESULT_COMPILATION_FAILED:I = 0x5

.field public static final RESULT_COMPOSD_DIED:I = 0x7

.field public static final RESULT_FAILED_TO_ENABLE_FSVERITY:I = 0x8

.field public static final RESULT_FAILED_TO_START:I = 0x3

.field public static final RESULT_JOB_CANCELED:I = 0x4

.field public static final RESULT_SUCCESS:I = 0x1

.field public static final RESULT_UNEXPECTED_COMPILATION_RESULT:I = 0x6

.field public static final RESULT_UNKNOWN:I = 0x0

.field public static final RESULT_UNKNOWN_FAILURE:I = 0x2

.field public static final SCHEDULING_FAILURE:I = 0x1

.field public static final SCHEDULING_RESULT_UNKNOWN:I = 0x0

.field public static final SCHEDULING_SUCCESS:I = 0x2

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCompilationStartTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const-class v0, Lcom/android/server/compos/IsolatedCompilationMetrics;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/compos/IsolatedCompilationMetrics;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/compos/IsolatedCompilationMetrics;->mCompilationStartTimeMs:J

    return-void
.end method

.method public static onCompilationScheduled(I)V
    .registers 4
    .param p0, "result"    # I

    .line 91
    const/16 v0, 0x1c9

    invoke-static {v0, p0}, Lcom/android/internal/art/ArtStatsLog;->write(II)V

    .line 92
    sget-object v0, Lcom/android/server/compos/IsolatedCompilationMetrics;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ISOLATED_COMPILATION_SCHEDULED: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    return-void
.end method

.method private statsLogPostCompilation(II)V
    .registers 9
    .param p1, "result"    # I
    .param p2, "jobStopReason"    # I

    .line 110
    iget-wide v0, p0, Lcom/android/server/compos/IsolatedCompilationMetrics;->mCompilationStartTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    const-wide/16 v0, -0x1

    goto :goto_12

    .line 111
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/android/server/compos/IsolatedCompilationMetrics;->mCompilationStartTimeMs:J

    sub-long/2addr v0, v4

    :goto_12
    nop

    .line 112
    .local v0, "compilationTime":J
    iput-wide v2, p0, Lcom/android/server/compos/IsolatedCompilationMetrics;->mCompilationStartTimeMs:J

    .line 114
    const/16 v2, 0x1ca

    invoke-static {v2, v0, v1, p1, p2}, Lcom/android/internal/art/ArtStatsLog;->write(IJII)V

    .line 116
    sget-object v2, Lcom/android/server/compos/IsolatedCompilationMetrics;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ISOLATED_COMPILATION_ENDED: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    return-void
.end method


# virtual methods
.method public onCompilationEnded(I)V
    .registers 3
    .param p1, "result"    # I

    .line 104
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/compos/IsolatedCompilationMetrics;->statsLogPostCompilation(II)V

    .line 105
    return-void
.end method

.method public onCompilationJobCanceled(I)V
    .registers 3
    .param p1, "jobStopReason"    # I

    .line 100
    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/android/server/compos/IsolatedCompilationMetrics;->statsLogPostCompilation(II)V

    .line 101
    return-void
.end method

.method public onCompilationStarted()V
    .registers 3

    .line 96
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/compos/IsolatedCompilationMetrics;->mCompilationStartTimeMs:J

    .line 97
    return-void
.end method
