.class public Lcom/android/server/wifi/WifiWakeMetrics$Event;
.super Ljava/lang/Object;
.source "WifiWakeMetrics.java"


# instance fields
.field public final mElapsedTime:J

.field public final mNumScans:I


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 351
    iput p1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mNumScans:I

    .line 352
    iput-wide p2, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mElapsedTime:J

    return-void
.end method


# virtual methods
.method public buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;
    .registers 4

    .line 357
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;-><init>()V

    .line 358
    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mNumScans:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedScans:I

    .line 359
    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mElapsedTime:J

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedTimeMillis:J

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ mNumScans: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mNumScans:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", elapsedTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Event;->mElapsedTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
