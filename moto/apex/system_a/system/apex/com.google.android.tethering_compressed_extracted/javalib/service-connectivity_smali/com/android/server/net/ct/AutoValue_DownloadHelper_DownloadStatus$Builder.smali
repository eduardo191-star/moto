.class final Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;
.super Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
.source "AutoValue_DownloadHelper_DownloadStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private downloadId:J

.field private reason:I

.field private set$0:B

.field private status:I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
    .registers 7

    .line 100
    iget-byte v0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    const/4 v1, 0x7

    if-eq v0, v1, :cond_32

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    iget-byte v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_15

    .line 103
    const-string v1, " downloadId"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    :cond_15
    iget-byte v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_20

    .line 106
    const-string v1, " status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    :cond_20
    iget-byte p0, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    and-int/lit8 p0, p0, 0x4

    if-nez p0, :cond_2b

    .line 109
    const-string p0, " reason"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    :cond_2b
    const-string p0, "Missing required properties:"

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 113
    :cond_32
    new-instance v0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;

    iget-wide v1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->downloadId:J

    iget v3, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->status:I

    iget v4, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->reason:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus;-><init>(JIILcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus-IA;)V

    return-object v0
.end method

.method setDownloadId(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    .registers 3

    .line 82
    iput-wide p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->downloadId:J

    .line 83
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    return-object p0
.end method

.method setReason(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    .registers 2

    .line 94
    iput p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->reason:I

    .line 95
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    return-object p0
.end method

.method setStatus(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    .registers 2

    .line 88
    iput p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->status:I

    .line 89
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->set$0:B

    return-object p0
.end method
