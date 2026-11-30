.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;
.super Ljava/lang/Object;
.source "NetworkDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Measurement"
.end annotation


# instance fields
.field description:Ljava/lang/String;

.field finishTime:J

.field result:Ljava/lang/String;

.field startTime:J

.field private succeeded:Z

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

.field thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)V
    .registers 2

    .line 138
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    const-string p1, ""

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    .line 148
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->result:Ljava/lang/String;

    return-void
.end method

.method private maybeFixupTimes()V
    .registers 5

    .line 174
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_e

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    .line 178
    :cond_e
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_18

    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    :cond_18
    return-void
.end method


# virtual methods
.method public checkSucceeded()Z
    .registers 1

    .line 151
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->succeeded:Z

    return p0
.end method

.method recordFailure(Ljava/lang/String;)V
    .registers 4

    .line 163
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->maybeFixupTimes()V

    const/4 v0, 0x0

    .line 164
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->succeeded:Z

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FAILED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->result:Ljava/lang/String;

    .line 166
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 167
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_27
    return-void
.end method

.method recordSuccess(Ljava/lang/String;)V
    .registers 4

    .line 154
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->maybeFixupTimes()V

    const/4 v0, 0x1

    .line 155
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->succeeded:Z

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SUCCEEDED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->result:Ljava/lang/String;

    .line 157
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 158
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_27
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->result:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
