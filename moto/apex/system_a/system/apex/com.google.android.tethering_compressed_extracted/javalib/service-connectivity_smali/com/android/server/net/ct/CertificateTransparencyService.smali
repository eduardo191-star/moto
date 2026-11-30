.class public Lcom/android/server/net/ct/CertificateTransparencyService;
.super Landroid/net/connectivity/android/net/ct/ICertificateTransparencyManager$Stub;
.source "CertificateTransparencyService.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field private final mCertificateTransparencyJob:Lcom/android/server/net/ct/CertificateTransparencyJob;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 9

    .line 54
    invoke-direct {p0}, Landroid/net/connectivity/android/net/ct/ICertificateTransparencyManager$Stub;-><init>()V

    .line 55
    new-instance v3, Lcom/android/server/net/ct/SignatureVerifier;

    invoke-direct {v3, p1}, Lcom/android/server/net/ct/SignatureVerifier;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v0, Lcom/android/server/net/ct/CompatibilityVersion;

    const-string v1, "https://www.gstatic.com/android/certificate_transparency/v2/log_list.sig"

    const-string v2, "https://www.gstatic.com/android/certificate_transparency/v2/log_list.json"

    const-string v4, "v2"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/net/ct/CompatibilityVersion;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {v0}, [Lcom/android/server/net/ct/CompatibilityVersion;

    move-result-object v0

    .line 57
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 63
    new-instance v6, Lcom/android/server/net/ct/CertificateTransparencyJob;

    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    new-instance v2, Lcom/android/server/net/ct/DownloadHelper;

    invoke-direct {v2, p1}, Lcom/android/server/net/ct/DownloadHelper;-><init>(Landroid/content/Context;)V

    new-instance v4, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;

    invoke-direct {v4}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;-><init>()V

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;-><init>(Landroid/content/Context;Lcom/android/server/net/ct/DownloadHelper;Lcom/android/server/net/ct/SignatureVerifier;Lcom/android/server/net/ct/CertificateTransparencyLogger;Ljava/util/Collection;)V

    invoke-direct {v6, v1, v0, v3, v5}, Lcom/android/server/net/ct/CertificateTransparencyJob;-><init>(Landroid/content/Context;Lcom/android/server/net/ct/CertificateTransparencyDownloader;Lcom/android/server/net/ct/SignatureVerifier;Ljava/util/Collection;)V

    iput-object v6, p0, Lcom/android/server/net/ct/CertificateTransparencyService;->mCertificateTransparencyJob:Lcom/android/server/net/ct/CertificateTransparencyJob;

    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .registers 1

    .line 50
    invoke-static {}, Lcom/android/server/net/ct/android/security/Flags;->certificateTransparencyConfiguration()Z

    move-result p0

    return p0
.end method

.method private startService()V
    .registers 1

    .line 115
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyService;->mCertificateTransparencyJob:Lcom/android/server/net/ct/CertificateTransparencyJob;

    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyJob;->schedule()V

    return-void
.end method

.method private stopService()V
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyService;->mCertificateTransparencyJob:Lcom/android/server/net/ct/CertificateTransparencyJob;

    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyJob;->cancel()V

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_5

    return-void

    .line 86
    :cond_5
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 84
    const-string v0, "network_security"

    invoke-static {v0, p1, p0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 88
    new-instance p1, Landroid/provider/DeviceConfig$Properties$Builder;

    invoke-direct {p1, v0}, Landroid/provider/DeviceConfig$Properties$Builder;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties$Builder;->build()Landroid/provider/DeviceConfig$Properties;

    move-result-object p1

    .line 88
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyService;->onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 4

    .line 97
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getNamespace()Ljava/lang/String;

    move-result-object p1

    const-string v0, "network_security"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 101
    :cond_d
    const-string p1, "CertificateTransparencyLogList__service_enabled"

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 105
    invoke-direct {p0}, Lcom/android/server/net/ct/CertificateTransparencyService;->startService()V

    return-void

    .line 107
    :cond_1a
    invoke-direct {p0}, Lcom/android/server/net/ct/CertificateTransparencyService;->stopService()V

    return-void
.end method
