.class public abstract Lcom/android/server/wifi/hotspot2/WfaCertBuilder;
.super Ljava/lang/Object;
.source "WfaCertBuilder.java"


# direct methods
.method public static loadCertsFromDisk(Ljava/lang/String;)Ljava/util/Set;
    .registers 8

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 46
    :try_start_5
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 47
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_3b

    .line 48
    array-length v1, p0

    if-gtz v1, :cond_14

    goto :goto_3b

    .line 51
    :cond_14
    const-string v1, "X.509"

    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 52
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_3b

    aget-object v4, p0, v3

    .line 53
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 54
    invoke-virtual {v1, v5}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v4

    .line 55
    instance-of v6, v4, Ljava/security/cert/X509Certificate;

    if-eqz v6, :cond_35

    .line 56
    check-cast v4, Ljava/security/cert/X509Certificate;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_35

    :catch_33
    move-exception p0

    goto :goto_3c

    .line 58
    :cond_35
    :goto_35
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_38
    .catch Ljava/security/cert/CertificateException; {:try_start_5 .. :try_end_38} :catch_33
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_38} :catch_33
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_38} :catch_33

    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_3b
    :goto_3b
    return-object v0

    .line 61
    :goto_3c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to read cert "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "PasspointWfaCertBuilder"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method
