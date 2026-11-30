.class Lcom/android/server/net/ct/LogListFileProviderJson;
.super Ljava/lang/Object;
.source "LogListFileProviderJson.java"

# interfaces
.implements Lcom/android/server/net/ct/LogListFile$Provider;


# instance fields
.field private final mVersionDirectory:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/net/ct/LogListFileProviderJson;->mVersionDirectory:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public fromBytes([B)Lcom/android/server/net/ct/LogListFile;
    .registers 6

    .line 49
    const-string v0, "logs-"

    .line 52
    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 53
    new-instance p1, Ljava/io/File;

    iget-object p0, p0, Lcom/android/server/net/ct/LogListFileProviderJson;->mVersionDirectory:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "version"

    .line 54
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    const-string p0, "log_list_timestamp"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2d
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2d} :catch_49

    .line 60
    invoke-static {}, Lcom/android/server/net/ct/LogListFile;->builder()Lcom/android/server/net/ct/LogListFile$Builder;

    move-result-object p0

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/LogListFile$Builder;->setDirectory(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;

    move-result-object p0

    new-instance v2, Ljava/io/File;

    const-string v3, "log_list.json"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0, v2}, Lcom/android/server/net/ct/LogListFile$Builder;->setFile(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;

    move-result-object p0

    .line 63
    invoke-virtual {p0, v0, v1}, Lcom/android/server/net/ct/LogListFile$Builder;->setTimestamp(J)Lcom/android/server/net/ct/LogListFile$Builder;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListFile$Builder;->build()Lcom/android/server/net/ct/LogListFile;

    move-result-object p0

    return-object p0

    :catch_49
    move-exception p0

    .line 57
    new-instance p1, Ljava/io/IOException;

    const-string v0, "invalid log list format"

    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public fromFile(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile;
    .registers 3

    .line 69
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 70
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object p1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_11

    .line 71
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 73
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/LogListFileProviderJson;->fromBytes([B)Lcom/android/server/net/ct/LogListFile;

    move-result-object p0

    return-object p0

    :catchall_11
    move-exception p0

    .line 69
    :try_start_12
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1a
    throw p0
.end method
