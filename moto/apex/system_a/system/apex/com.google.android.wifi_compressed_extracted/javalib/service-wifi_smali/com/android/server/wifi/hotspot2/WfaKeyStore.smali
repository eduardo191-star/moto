.class public Lcom/android/server/wifi/hotspot2/WfaKeyStore;
.super Ljava/lang/Object;
.source "WfaKeyStore.java"


# instance fields
.field private mKeyStore:Ljava/security/KeyStore;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mVerboseLoggingEnabled:Z

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mKeyStore:Ljava/security/KeyStore;

    return-void
.end method


# virtual methods
.method public get()Ljava/security/KeyStore;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mKeyStore:Ljava/security/KeyStore;

    return-object p0
.end method

.method public load()V
    .registers 7

    .line 44
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mKeyStore:Ljava/security/KeyStore;

    if-eqz v0, :cond_5

    goto :goto_49

    .line 49
    :cond_5
    :try_start_5
    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mKeyStore:Ljava/security/KeyStore;

    const/4 v1, 0x0

    .line 50
    invoke-virtual {v0, v1, v1}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 51
    const-string v0, "/apex/com.android.wifi/etc/security/cacerts_wfa"

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/WfaCertBuilder;->loadCertsFromDisk(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 52
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 53
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->mKeyStore:Ljava/security/KeyStore;

    const-string v4, "%d"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    :cond_40
    if-gtz v1, :cond_49

    .line 57
    const-string p0, "PasspointWfaKeyStore"

    const-string v0, "No certs loaded"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/security/KeyStoreException; {:try_start_5 .. :try_end_49} :catch_4a
    .catch Ljava/security/cert/CertificateException; {:try_start_5 .. :try_end_49} :catch_4a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_49} :catch_4a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_49} :catch_4a

    :cond_49
    :goto_49
    return-void

    :catch_4a
    move-exception p0

    .line 61
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
