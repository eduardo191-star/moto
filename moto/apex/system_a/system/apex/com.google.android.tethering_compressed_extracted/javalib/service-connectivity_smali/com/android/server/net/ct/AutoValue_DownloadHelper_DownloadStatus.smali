.class final Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;
.super Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
.source "AutoValue_DownloadHelper_DownloadStatus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;
    }
.end annotation


# instance fields
.field private final downloadId:J

.field private final reason:I

.field private final status:I


# direct methods
.method private constructor <init>(JII)V
    .registers 5

    .line 17
    invoke-direct {p0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;-><init>()V

    .line 18
    iput-wide p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->downloadId:J

    .line 19
    iput p3, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->status:I

    .line 20
    iput p4, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->reason:I

    return-void
.end method

.method synthetic constructor <init>(JIILcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;-><init>(JII)V

    return-void
.end method


# virtual methods
.method downloadId()J
    .registers 3

    .line 25
    iget-wide v0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->downloadId:J

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 52
    :cond_4
    instance-of v1, p1, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    .line 53
    check-cast p1, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    .line 54
    iget-wide v3, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->downloadId:J

    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->downloadId()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_26

    iget v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->status:I

    .line 55
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->status()I

    move-result v3

    if-ne v1, v3, :cond_26

    iget p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->reason:I

    .line 56
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->reason()I

    move-result p1

    if-ne p0, p1, :cond_26

    return v0

    :cond_26
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 65
    iget-wide v0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->downloadId:J

    const/16 v2, 0x20

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    long-to-int v0, v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 67
    iget v2, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->status:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 69
    iget p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->reason:I

    xor-int/2addr p0, v0

    return p0
.end method

.method reason()I
    .registers 1

    .line 35
    iget p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->reason:I

    return p0
.end method

.method status()I
    .registers 1

    .line 30
    iget p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->status:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DownloadStatus{downloadId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->downloadId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;->reason:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
