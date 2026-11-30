.class public Lcom/android/server/net/ct/SignatureVerifier;
.super Ljava/lang/Object;
.source "SignatureVerifier.java"


# instance fields
.field private final mAllowedKeys:Ljava/util/Set;

.field private final mContext:Landroid/content/Context;

.field private mPublicKey:Ljava/util/Optional;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mPublicKey:Ljava/util/Optional;

    .line 62
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mAllowedKeys:Ljava/util/Set;

    .line 65
    iput-object p1, p0, Lcom/android/server/net/ct/SignatureVerifier;->mContext:Landroid/content/Context;

    return-void
.end method

.method private setPublicKey(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 6

    .line 100
    const-string v0, "SignatureVerifier"

    .line 101
    invoke-static {}, Lcom/android/server/net/ct/LogListUpdateStatus;->builder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v1

    .line 104
    :try_start_6
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p1

    .line 105
    const-string v2, "RSA"

    .line 106
    invoke-static {v2}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v2

    new-instance v3, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v3, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 107
    invoke-virtual {v2, v3}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    .line 105
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/SignatureVerifier;->setPublicKey(Ljava/security/PublicKey;)V
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_20} :catch_23
    .catch Ljava/security/GeneralSecurityException; {:try_start_6 .. :try_end_20} :catch_21

    goto :goto_3a

    :catch_21
    move-exception p0

    goto :goto_25

    :catch_23
    move-exception p0

    goto :goto_30

    .line 112
    :goto_25
    sget-object p1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 113
    const-string p1, "Public key not in allowlist"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3a

    .line 109
    :goto_30
    sget-object p1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 110
    const-string p1, "Invalid public key base64 encoding"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    :goto_3a
    invoke-virtual {v1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method addAllowedKey(Ljava/security/PublicKey;)Z
    .registers 2

    .line 180
    iget-object p0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mAllowedKeys:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method clearAllowedKeys()V
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mAllowedKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method getPublicKey()Ljava/util/Optional;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/security/PublicKey;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object p0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mPublicKey:Ljava/util/Optional;

    return-object p0
.end method

.method loadAllowedKeys()V
    .registers 3

    .line 69
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    iget-object v1, p0, Lcom/android/server/net/ct/SignatureVerifier;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f0d0000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_11
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_11} :catch_2c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_2c

    .line 71
    :try_start_11
    iget-object p0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mAllowedKeys:Ljava/util/Set;

    invoke-static {v0}, Lcom/android/server/net/ct/PemReader;->readKeysFrom(Ljava/io/InputStream;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_20

    if-eqz v0, :cond_1f

    .line 72
    :try_start_1c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catch Ljava/security/GeneralSecurityException; {:try_start_1c .. :try_end_1f} :catch_2c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_2c

    :cond_1f
    return-void

    :catchall_20
    move-exception p0

    if-eqz v0, :cond_2b

    .line 69
    :try_start_23
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v0

    :try_start_28
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    :goto_2b
    throw p0
    :try_end_2c
    .catch Ljava/security/GeneralSecurityException; {:try_start_28 .. :try_end_2c} :catch_2c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2c} :catch_2c

    :catch_2c
    move-exception p0

    .line 73
    const-string v0, "SignatureVerifier"

    const-string v1, "Error loading public keys"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method setPublicKey(Ljava/security/PublicKey;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mAllowedKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 124
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/net/ct/SignatureVerifier;->mPublicKey:Ljava/util/Optional;

    return-void

    .line 122
    :cond_f
    new-instance p0, Ljava/security/GeneralSecurityException;

    const-string p1, "Public key not in allowlist"

    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setPublicKeyFrom(Landroid/net/Uri;)Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 4

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_27

    .line 92
    :try_start_a
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {p0, v0}, Lcom/android/server/net/ct/SignatureVerifier;->setPublicKey(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_1b

    .line 93
    :try_start_17
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_27

    return-object p0

    :catchall_1b
    move-exception p0

    if-eqz p1, :cond_26

    .line 91
    :try_start_1e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception p1

    :try_start_23
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw p0
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_27} :catch_27

    :catch_27
    move-exception p0

    .line 94
    const-string p1, "SignatureVerifier"

    const-string v0, "Could not read the public key file"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 95
    invoke-static {}, Lcom/android/server/net/ct/LogListUpdateStatus;->builder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    sget-object p1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0
.end method

.method verify(Landroid/net/Uri;Landroid/net/Uri;)Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 7

    .line 128
    invoke-static {}, Lcom/android/server/net/ct/LogListUpdateStatus;->builder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    .line 130
    iget-object v1, p0, Lcom/android/server/net/ct/SignatureVerifier;->mPublicKey:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    const-string v2, "SignatureVerifier"

    if-nez v1, :cond_1d

    .line 131
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 132
    const-string p0, "No public key found for log list verification"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    .line 136
    :cond_1d
    iget-object v1, p0, Lcom/android/server/net/ct/SignatureVerifier;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 138
    :try_start_23
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_23 .. :try_end_27} :catch_85
    .catch Ljava/security/InvalidKeyException; {:try_start_23 .. :try_end_27} :catch_83
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_27} :catch_81
    .catch Ljava/security/GeneralSecurityException; {:try_start_23 .. :try_end_27} :catch_7f

    .line 139
    :try_start_27
    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_87

    .line 140
    :try_start_2b
    const-string v1, "SHA256withRSA"

    invoke-static {v1}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v1

    .line 141
    iget-object p0, p0, Lcom/android/server/net/ct/SignatureVerifier;->mPublicKey:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/PublicKey;

    invoke-virtual {v1, p0}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 142
    invoke-virtual {p1}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/Signature;->update([B)V

    .line 144
    invoke-virtual {p2}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object p0

    .line 145
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v3}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setSignature(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 147
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/util/Base64$Decoder;->decode([B)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/Signature;->verify([B)Z

    move-result p0

    if-nez p0, :cond_65

    .line 150
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    :try_end_62
    .catchall {:try_start_2b .. :try_end_62} :catchall_63

    goto :goto_65

    :catchall_63
    move-exception p0

    goto :goto_89

    .line 152
    :cond_65
    :goto_65
    :try_start_65
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_87

    :try_start_68
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_68 .. :try_end_6b} :catch_85
    .catch Ljava/security/InvalidKeyException; {:try_start_68 .. :try_end_6b} :catch_83
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6b} :catch_81
    .catch Ljava/security/GeneralSecurityException; {:try_start_68 .. :try_end_6b} :catch_7f

    .line 171
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->hasSignature()Z

    move-result p0

    if-nez p0, :cond_7a

    .line 172
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 175
    :cond_7a
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    :catch_7f
    move-exception p0

    goto :goto_9f

    :catch_81
    move-exception p0

    goto :goto_ae

    :catch_83
    move-exception p0

    goto :goto_bd

    :catch_85
    move-exception p0

    goto :goto_cc

    :catchall_87
    move-exception p0

    goto :goto_94

    :goto_89
    if-eqz p2, :cond_93

    .line 138
    :try_start_8b
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p2

    :try_start_90
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_87

    :goto_94
    if-eqz p1, :cond_9e

    :try_start_96
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_9a

    goto :goto_9e

    :catchall_9a
    move-exception p1

    :try_start_9b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9e
    :goto_9e
    throw p0
    :try_end_9f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9b .. :try_end_9f} :catch_85
    .catch Ljava/security/InvalidKeyException; {:try_start_9b .. :try_end_9f} :catch_83
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_9f} :catch_81
    .catch Ljava/security/GeneralSecurityException; {:try_start_9b .. :try_end_9f} :catch_7f

    .line 165
    :goto_9f
    const-string p1, "Could not verify new log list"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 167
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    .line 161
    :goto_ae
    const-string p1, "Could not read log list file"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 162
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 163
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    .line 157
    :goto_bd
    const-string p1, "Key invalid for log list verification"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 159
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    .line 153
    :goto_cc
    const-string p1, "Invalid signature base64 encoding"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 154
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    .line 155
    invoke-virtual {v0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0
.end method
