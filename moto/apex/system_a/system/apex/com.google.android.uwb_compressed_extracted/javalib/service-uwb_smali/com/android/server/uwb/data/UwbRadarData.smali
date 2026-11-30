.class public Lcom/android/server/uwb/data/UwbRadarData;
.super Ljava/lang/Object;
.source "UwbRadarData.java"


# instance fields
.field public bitsPerSample:I

.field public radarDataType:I

.field public radarSweepData:[Lcom/android/server/uwb/data/UwbRadarSweepData;

.field public samplesPerSweep:I

.field public sessionId:J

.field public statusCode:I

.field public sweepOffset:I


# direct methods
.method public constructor <init>(JIIIII[Lcom/android/server/uwb/data/UwbRadarSweepData;)V
    .registers 9

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbRadarData;->sessionId:J

    .line 41
    iput p3, p0, Lcom/android/server/uwb/data/UwbRadarData;->statusCode:I

    .line 42
    iput p4, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarDataType:I

    .line 43
    iput p5, p0, Lcom/android/server/uwb/data/UwbRadarData;->samplesPerSweep:I

    .line 44
    iput p6, p0, Lcom/android/server/uwb/data/UwbRadarData;->bitsPerSample:I

    .line 45
    iput p7, p0, Lcom/android/server/uwb/data/UwbRadarData;->sweepOffset:I

    .line 46
    iput-object p8, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarSweepData:[Lcom/android/server/uwb/data/UwbRadarSweepData;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 51
    iget v0, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarDataType:I

    if-nez v0, :cond_5a

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbRadarData {  SessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->sessionId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", StatusCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->statusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RadarDataType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarDataType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", SamplesPerSweep = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->samplesPerSweep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", BitsPerSample = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->bitsPerSample:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", SweepOffset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->sweepOffset:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RadarSweepData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarSweepData:[Lcom/android/server/uwb/data/UwbRadarSweepData;

    .line 66
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 69
    :cond_5a
    const-string p0, "Unknown uwb radar data type"

    return-object p0
.end method
