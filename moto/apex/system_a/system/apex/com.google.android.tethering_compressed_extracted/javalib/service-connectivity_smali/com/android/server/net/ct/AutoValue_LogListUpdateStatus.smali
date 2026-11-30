.class final Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;
.super Lcom/android/server/net/ct/LogListUpdateStatus;
.source "AutoValue_LogListUpdateStatus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;
    }
.end annotation


# instance fields
.field private final downloadStatus:Ljava/util/Optional;

.field private final httpErrorStatusCode:I

.field private final logListTimestamp:J

.field private final signature:Ljava/lang/String;

.field private final state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;


# direct methods
.method private constructor <init>(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;Ljava/lang/String;JILjava/util/Optional;)V
    .registers 7

    .line 24
    invoke-direct {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 26
    iput-object p2, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->signature:Ljava/lang/String;

    .line 27
    iput-wide p3, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->logListTimestamp:J

    .line 28
    iput p5, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->httpErrorStatusCode:I

    .line 29
    iput-object p6, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->downloadStatus:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;Ljava/lang/String;JILjava/util/Optional;Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;-><init>(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;Ljava/lang/String;JILjava/util/Optional;)V

    return-void
.end method


# virtual methods
.method downloadStatus()Ljava/util/Optional;
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->downloadStatus:Ljava/util/Optional;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 73
    :cond_4
    instance-of v1, p1, Lcom/android/server/net/ct/LogListUpdateStatus;

    const/4 v2, 0x0

    if-eqz v1, :cond_42

    .line 74
    check-cast p1, Lcom/android/server/net/ct/LogListUpdateStatus;

    .line 75
    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->signature:Ljava/lang/String;

    .line 76
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->signature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-wide v3, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->logListTimestamp:J

    .line 77
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->logListTimestamp()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_42

    iget v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->httpErrorStatusCode:I

    .line 78
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->httpErrorStatusCode()I

    move-result v3

    if-ne v1, v3, :cond_42

    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->downloadStatus:Ljava/util/Optional;

    .line 79
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->downloadStatus()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_42

    return v0

    :cond_42
    return v2
.end method

.method public hashCode()I
    .registers 7

    .line 88
    iget-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0}, Ljava/lang/Enum;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 90
    iget-object v2, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->signature:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 92
    iget-wide v2, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->logListTimestamp:J

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v2, v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 94
    iget v2, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->httpErrorStatusCode:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 96
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->downloadStatus:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method httpErrorStatusCode()I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->httpErrorStatusCode:I

    return p0
.end method

.method logListTimestamp()J
    .registers 3

    .line 44
    iget-wide v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->logListTimestamp:J

    return-wide v0
.end method

.method signature()Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->signature:Ljava/lang/String;

    return-object p0
.end method

.method state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    return-object p0
.end method

.method toBuilder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 2

    .line 102
    new-instance v0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;

    invoke-direct {v0, p0}, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;-><init>(Lcom/android/server/net/ct/LogListUpdateStatus;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LogListUpdateStatus{state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", signature="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->signature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", logListTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->logListTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", httpErrorStatusCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->httpErrorStatusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", downloadStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;->downloadStatus:Ljava/util/Optional;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
