.class final Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;
.super Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.source "AutoValue_LogListUpdateStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private downloadStatus:Ljava/util/Optional;

.field private httpErrorStatusCode:I

.field private logListTimestamp:J

.field private set$0:B

.field private signature:Ljava/lang/String;

.field private state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 112
    invoke-direct {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;-><init>()V

    .line 110
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->downloadStatus:Ljava/util/Optional;

    return-void
.end method

.method constructor <init>(Lcom/android/server/net/ct/LogListUpdateStatus;)V
    .registers 4

    .line 114
    invoke-direct {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;-><init>()V

    .line 110
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->downloadStatus:Ljava/util/Optional;

    .line 115
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 116
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->signature()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->signature:Ljava/lang/String;

    .line 117
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->logListTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->logListTimestamp:J

    .line 118
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->httpErrorStatusCode()I

    move-result v0

    iput v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->httpErrorStatusCode:I

    .line 119
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->downloadStatus()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->downloadStatus:Ljava/util/Optional;

    const/4 p1, 0x3

    .line 120
    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 11

    .line 160
    iget-byte v0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1b

    iget-object v3, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eqz v3, :cond_1b

    iget-object v4, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->signature:Ljava/lang/String;

    if-nez v4, :cond_e

    goto :goto_1b

    .line 178
    :cond_e
    new-instance v2, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;

    iget-wide v5, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->logListTimestamp:J

    iget v7, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->httpErrorStatusCode:I

    iget-object v8, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->downloadStatus:Ljava/util/Optional;

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus;-><init>(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;Ljava/lang/String;JILjava/util/Optional;Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus-IA;)V

    return-object v2

    .line 163
    :cond_1b
    :goto_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 164
    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-nez v1, :cond_29

    .line 165
    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :cond_29
    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->signature:Ljava/lang/String;

    if-nez v1, :cond_32

    .line 168
    const-string v1, " signature"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :cond_32
    iget-byte v1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_3d

    .line 171
    const-string v1, " logListTimestamp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    :cond_3d
    iget-byte p0, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    and-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_48

    .line 174
    const-string p0, " httpErrorStatusCode"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_48
    const-string p0, "Missing required properties:"

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method setDownloadStatus(Ljava/util/Optional;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 155
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->downloadStatus:Ljava/util/Optional;

    return-object p0

    .line 153
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null downloadStatus"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setHttpErrorStatusCode(I)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 2

    .line 146
    iput p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->httpErrorStatusCode:I

    .line 147
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    return-object p0
.end method

.method setLogListTimestamp(J)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 3

    .line 140
    iput-wide p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->logListTimestamp:J

    .line 141
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->set$0:B

    return-object p0
.end method

.method setSignature(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 135
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->signature:Ljava/lang/String;

    return-object p0

    .line 133
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null signature"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 127
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->state:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    return-object p0

    .line 125
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null state"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
