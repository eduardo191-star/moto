.class Lcom/android/server/net/ct/CertificateTransparencyDownloader;
.super Landroid/content/BroadcastReceiver;
.source "CertificateTransparencyDownloader.java"


# static fields
.field private static final INSTALL_COMPLETE:Landroid/content/Intent;


# instance fields
.field private final mCompatVersions:Ljava/util/Collection;

.field private final mContext:Landroid/content/Context;

.field private final mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

.field private final mDownloadIds:Ljava/util/Map;

.field private final mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

.field private final mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;


# direct methods
.method public static synthetic $r8$lambda$9zKB_c1Ql_pusM77bNcqQMX0lsU(Ljava/lang/Long;)Z
    .registers 5

    .line 264
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$VDiug2sIQZZLixbZlK1hHj-495I(Ljava/lang/Long;)Z
    .registers 5

    .line 271
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 46
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.INSTALL_COMPLETE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->INSTALL_COMPLETE:Landroid/content/Intent;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/net/ct/DownloadHelper;Lcom/android/server/net/ct/SignatureVerifier;Lcom/android/server/net/ct/CertificateTransparencyLogger;Ljava/util/Collection;)V
    .registers 7

    .line 61
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    .line 62
    iput-object p1, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mContext:Landroid/content/Context;

    .line 63
    iput-object p3, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    .line 64
    iput-object p2, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    .line 65
    iput-object p4, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

    .line 66
    iput-object p5, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mCompatVersions:Ljava/util/Collection;

    return-void
.end method

.method private download(Ljava/lang/String;)J
    .registers 3

    .line 233
    :try_start_0
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/DownloadHelper;->startDownload(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_6} :catch_7

    return-wide p0

    :catch_7
    move-exception p0

    .line 235
    const-string p1, "CertificateTransparencyDownloader"

    const-string v0, "Download request failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private getContentDownloadUri(Lcom/android/server/net/ct/CompatibilityVersion;)Landroid/net/Uri;
    .registers 3

    .line 283
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getContentDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/net/ct/DownloadHelper;->getUri(J)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private getMetadataDownloadUri(Lcom/android/server/net/ct/CompatibilityVersion;)Landroid/net/Uri;
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getMetadataDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/net/ct/DownloadHelper;->getUri(J)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private getPublicKeyDownloadUri()Landroid/net/Uri;
    .registers 4

    .line 275
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getPublicKeyDownloadId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/net/ct/DownloadHelper;->getUri(J)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private handleContentDownloadCompleted(Lcom/android/server/net/ct/CompatibilityVersion;J)V
    .registers 6

    .line 178
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {v0, p2, p3}, Lcom/android/server/net/ct/DownloadHelper;->getDownloadStatus(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    move-result-object p2

    .line 179
    invoke-virtual {p2}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->isSuccessful()Z

    move-result p3

    if-nez p3, :cond_10

    .line 180
    invoke-direct {p0, p2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handleDownloadFailed(Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;)V

    return-void

    .line 184
    :cond_10
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getContentDownloadUri(Lcom/android/server/net/ct/CompatibilityVersion;)Landroid/net/Uri;

    move-result-object p2

    .line 185
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getMetadataDownloadUri(Lcom/android/server/net/ct/CompatibilityVersion;)Landroid/net/Uri;

    move-result-object p3

    .line 186
    const-string v0, "CertificateTransparencyDownloader"

    if-eqz p2, :cond_75

    if-nez p3, :cond_1f

    goto :goto_75

    .line 191
    :cond_1f
    iget-object v1, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    invoke-virtual {v1, p2, p3}, Lcom/android/server/net/ct/SignatureVerifier;->verify(Landroid/net/Uri;Landroid/net/Uri;)Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p3

    .line 193
    invoke-virtual {p3}, Lcom/android/server/net/ct/LogListUpdateStatus;->isSignatureVerified()Z

    move-result v1

    if-nez v1, :cond_36

    .line 194
    const-string p1, "Log list did not pass verification"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

    invoke-interface {p0, p3}, Lcom/android/server/net/ct/CertificateTransparencyLogger;->logCTLogListUpdateStateChangedEvent(Lcom/android/server/net/ct/LogListUpdateStatus;)V

    return-void

    .line 201
    :cond_36
    :try_start_36
    iget-object v1, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_40} :catch_4e

    .line 202
    :try_start_40
    invoke-virtual {p3}, Lcom/android/server/net/ct/LogListUpdateStatus;->toBuilder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/android/server/net/ct/CompatibilityVersion;->install(Ljava/io/InputStream;Lcom/android/server/net/ct/LogListUpdateStatus$Builder;)Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p1
    :try_end_48
    .catchall {:try_start_40 .. :try_end_48} :catchall_63

    if-eqz p2, :cond_50

    .line 203
    :try_start_4a
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_4e

    goto :goto_50

    :catch_4e
    move-exception p0

    goto :goto_6f

    .line 208
    :cond_50
    :goto_50
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->isLogListAvailable()Z

    move-result p2

    if-eqz p2, :cond_5d

    .line 209
    iget-object p2, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mContext:Landroid/content/Context;

    sget-object p3, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->INSTALL_COMPLETE:Landroid/content/Intent;

    invoke-virtual {p2, p3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 212
    :cond_5d
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

    invoke-interface {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLogger;->logCTLogListUpdateStateChangedEvent(Lcom/android/server/net/ct/LogListUpdateStatus;)V

    return-void

    :catchall_63
    move-exception p0

    if-eqz p2, :cond_6e

    .line 201
    :try_start_66
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception p1

    :try_start_6b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    :goto_6e
    throw p0
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6f} :catch_4e

    .line 204
    :goto_6f
    const-string p1, "Could not install new content"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 187
    :cond_75
    :goto_75
    const-string p0, "Invalid URIs"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleDownloadFailed(Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;)V
    .registers 4

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Download failed with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CertificateTransparencyDownloader"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    invoke-static {}, Lcom/android/server/net/ct/LogListUpdateStatus;->builder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    .line 219
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->isHttpError()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 220
    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->HTTP_ERROR:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 221
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v1

    .line 222
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->reason()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setHttpErrorStatusCode(I)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    goto :goto_3a

    .line 225
    :cond_2b
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->reason()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setDownloadStatus(Ljava/util/Optional;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 228
    :goto_3a
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLogger;->logCTLogListUpdateStateChangedEvent(Lcom/android/server/net/ct/LogListUpdateStatus;)V

    return-void
.end method

.method private handleMetadataDownloadCompleted(Lcom/android/server/net/ct/CompatibilityVersion;J)V
    .registers 6

    .line 164
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {v0, p2, p3}, Lcom/android/server/net/ct/DownloadHelper;->getDownloadStatus(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    move-result-object p2

    .line 165
    invoke-virtual {p2}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->isSuccessful()Z

    move-result p3

    if-nez p3, :cond_10

    .line 166
    invoke-direct {p0, p2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handleDownloadFailed(Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;)V

    return-void

    .line 169
    :cond_10
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->startContentDownload(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide p2

    const-wide/16 v0, -0x1

    cmp-long p0, p2, v0

    if-nez p0, :cond_31

    .line 170
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Content download failed for"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getCompatVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CertificateTransparencyDownloader"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_31
    return-void
.end method

.method private handlePublicKeyDownloadCompleted(J)V
    .registers 4

    .line 141
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadHelper:Lcom/android/server/net/ct/DownloadHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/net/ct/DownloadHelper;->getDownloadStatus(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->isSuccessful()Z

    move-result p2

    if-nez p2, :cond_10

    .line 143
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handleDownloadFailed(Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;)V

    return-void

    .line 147
    :cond_10
    invoke-direct {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getPublicKeyDownloadUri()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1e

    .line 149
    const-string p0, "CertificateTransparencyDownloader"

    const-string p1, "Invalid public key URI"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 153
    :cond_1e
    iget-object p2, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    invoke-virtual {p2, p1}, Lcom/android/server/net/ct/SignatureVerifier;->setPublicKeyFrom(Landroid/net/Uri;)Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->isPublicKeySet()Z

    move-result p2

    if-nez p2, :cond_30

    .line 155
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mLogger:Lcom/android/server/net/ct/CertificateTransparencyLogger;

    invoke-interface {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLogger;->logCTLogListUpdateStateChangedEvent(Lcom/android/server/net/ct/LogListUpdateStatus;)V

    return-void

    .line 159
    :cond_30
    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->startMetadataDownload()V

    return-void
.end method

.method private startMetadataDownload(Lcom/android/server/net/ct/CompatibilityVersion;)J
    .registers 6

    .line 78
    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getMetadataUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->download(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1b

    .line 80
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getMetadataPropertyName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    return-wide v0
.end method


# virtual methods
.method getContentDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J
    .registers 4

    .line 252
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getContentPropertyName()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method getMetadataDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J
    .registers 4

    .line 247
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getMetadataPropertyName()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method getPublicKeyDownloadId()J
    .registers 3

    .line 242
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "public_key_download_id"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method hasContentDownloadId()Z
    .registers 3

    .line 269
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mCompatVersions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/net/ct/CertificateTransparencyDownloader;)V

    .line 270
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda3;-><init>()V

    .line 271
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method hasMetadataDownloadId()Z
    .registers 3

    .line 262
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mCompatVersions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/net/ct/CertificateTransparencyDownloader;)V

    .line 263
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda1;-><init>()V

    .line 264
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method hasPublicKeyDownloadId()Z
    .registers 5

    .line 257
    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getPublicKeyDownloadId()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 107
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 108
    const-string v0, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "CertificateTransparencyDownloader"

    if-nez v0, :cond_20

    .line 109
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Received unexpected broadcast with action "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 113
    :cond_20
    const-string p1, "extra_download_id"

    const-wide/16 v2, -0x1

    .line 114
    invoke-virtual {p2, p1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-nez v0, :cond_32

    .line 116
    const-string p0, "Invalid completed download Id"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 120
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getPublicKeyDownloadId()J

    move-result-wide v2

    cmp-long v0, v2, p1

    if-nez v0, :cond_3e

    .line 121
    invoke-direct {p0, p1, p2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handlePublicKeyDownloadCompleted(J)V

    return-void

    .line 125
    :cond_3e
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mCompatVersions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/net/ct/CompatibilityVersion;

    .line 126
    invoke-virtual {p0, v2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getMetadataDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-nez v3, :cond_5c

    .line 127
    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handleMetadataDownloadCompleted(Lcom/android/server/net/ct/CompatibilityVersion;J)V

    return-void

    .line 131
    :cond_5c
    invoke-virtual {p0, v2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getContentDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-nez v3, :cond_44

    .line 132
    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->handleContentDownloadCompleted(Lcom/android/server/net/ct/CompatibilityVersion;J)V

    return-void

    .line 137
    :cond_68
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Download id "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " is not recognized."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method startContentDownload(Lcom/android/server/net/ct/CompatibilityVersion;)J
    .registers 6

    .line 98
    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getContentUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->download(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1b

    .line 100
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/net/ct/CompatibilityVersion;->getContentPropertyName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    return-wide v0
.end method

.method startMetadataDownload()V
    .registers 7

    .line 87
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mCompatVersions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/net/ct/CompatibilityVersion;

    .line 88
    invoke-direct {p0, v1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->startMetadataDownload(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_6

    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Metadata download not started for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/android/server/net/ct/CompatibilityVersion;->getCompatVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CertificateTransparencyDownloader"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_34
    return-void
.end method

.method startPublicKeyDownload()J
    .registers 5

    .line 70
    const-string v0, "https://www.gstatic.com/android/certificate_transparency/log_list.pub"

    invoke-direct {p0, v0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->download(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_17

    .line 72
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->mDownloadIds:Ljava/util/Map;

    const-string v2, "public_key_download_id"

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    return-wide v0
.end method
