.class final Lcom/android/server/net/ct/AutoValue_LogListFile;
.super Lcom/android/server/net/ct/LogListFile;
.source "AutoValue_LogListFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;
    }
.end annotation


# instance fields
.field private final directory:Ljava/io/File;

.field private final file:Ljava/io/File;

.field private final timestamp:J


# direct methods
.method private constructor <init>(Ljava/io/File;Ljava/io/File;J)V
    .registers 5

    .line 18
    invoke-direct {p0}, Lcom/android/server/net/ct/LogListFile;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->directory:Ljava/io/File;

    .line 20
    iput-object p2, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->file:Ljava/io/File;

    .line 21
    iput-wide p3, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->timestamp:J

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/File;Ljava/io/File;JLcom/android/server/net/ct/AutoValue_LogListFile-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/net/ct/AutoValue_LogListFile;-><init>(Ljava/io/File;Ljava/io/File;J)V

    return-void
.end method


# virtual methods
.method directory()Ljava/io/File;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->directory:Ljava/io/File;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 53
    :cond_4
    instance-of v1, p1, Lcom/android/server/net/ct/LogListFile;

    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    .line 54
    check-cast p1, Lcom/android/server/net/ct/LogListFile;

    .line 55
    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->directory:Ljava/io/File;

    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->directory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->file:Ljava/io/File;

    .line 56
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->file()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-wide v3, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->timestamp:J

    .line 57
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->timestamp()J

    move-result-wide p0

    cmp-long p0, v3, p0

    if-nez p0, :cond_2e

    return v0

    :cond_2e
    return v2
.end method

.method file()Ljava/io/File;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->file:Ljava/io/File;

    return-object p0
.end method

.method public hashCode()I
    .registers 6

    .line 66
    iget-object v0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 68
    iget-object v2, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 70
    iget-wide v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->timestamp:J

    const/16 p0, 0x20

    ushr-long v3, v1, p0

    xor-long/2addr v1, v3

    long-to-int p0, v1

    xor-int/2addr p0, v0

    return p0
.end method

.method timestamp()J
    .registers 3

    .line 36
    iget-wide v0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->timestamp:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LogListFile{directory="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->directory:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", file="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
