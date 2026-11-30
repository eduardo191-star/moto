.class final Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;
.super Lcom/android/server/net/ct/LogListFile$Builder;
.source "AutoValue_LogListFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/AutoValue_LogListFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private directory:Ljava/io/File;

.field private file:Ljava/io/File;

.field private set$0:B

.field private timestamp:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 79
    invoke-direct {p0}, Lcom/android/server/net/ct/LogListFile$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/net/ct/LogListFile;
    .registers 9

    .line 105
    iget-byte v0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->set$0:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    iget-object v3, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->directory:Ljava/io/File;

    if-eqz v3, :cond_17

    iget-object v4, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->file:Ljava/io/File;

    if-nez v4, :cond_e

    goto :goto_17

    .line 120
    :cond_e
    new-instance v2, Lcom/android/server/net/ct/AutoValue_LogListFile;

    iget-wide v5, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->timestamp:J

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/android/server/net/ct/AutoValue_LogListFile;-><init>(Ljava/io/File;Ljava/io/File;JLcom/android/server/net/ct/AutoValue_LogListFile-IA;)V

    return-object v2

    .line 108
    :cond_17
    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    iget-object v2, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->directory:Ljava/io/File;

    if-nez v2, :cond_25

    .line 110
    const-string v2, " directory"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    :cond_25
    iget-object v2, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->file:Ljava/io/File;

    if-nez v2, :cond_2e

    .line 113
    const-string v2, " file"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :cond_2e
    iget-byte p0, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->set$0:B

    and-int/2addr p0, v1

    if-nez p0, :cond_38

    .line 116
    const-string p0, " timestamp"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_38
    const-string p0, "Missing required properties:"

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method setDirectory(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 86
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->directory:Ljava/io/File;

    return-object p0

    .line 84
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null directory"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setFile(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 94
    iput-object p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->file:Ljava/io/File;

    return-object p0

    .line 92
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null file"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setTimestamp(J)Lcom/android/server/net/ct/LogListFile$Builder;
    .registers 3

    .line 99
    iput-wide p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->timestamp:J

    .line 100
    iget-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;->set$0:B

    return-object p0
.end method
