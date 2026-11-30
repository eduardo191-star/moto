.class public Lcom/android/server/wifi/CertificateEventInfo;
.super Ljava/lang/Object;
.source "CertificateEventInfo.java"


# instance fields
.field private final mCert:Ljava/security/cert/X509Certificate;

.field private final mCertHash:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/security/cert/X509Certificate;

    iput-object p1, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCert:Ljava/security/cert/X509Certificate;

    .line 30
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCertHash:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCert()Ljava/security/cert/X509Certificate;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCert:Ljava/security/cert/X509Certificate;

    return-object p0
.end method

.method public getCertHash()Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCertHash:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " Certificate Hash: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    iget-object v1, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCertHash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string v1, " X509Certificate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/CertificateEventInfo;->mCert:Ljava/security/cert/X509Certificate;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
