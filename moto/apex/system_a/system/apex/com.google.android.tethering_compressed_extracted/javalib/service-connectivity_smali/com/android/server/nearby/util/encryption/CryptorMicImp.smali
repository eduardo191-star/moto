.class public Lcom/android/server/nearby/util/encryption/CryptorMicImp;
.super Lcom/android/server/nearby/util/encryption/Cryptor;
.source "CryptorMicImp.java"


# static fields
.field private static final ADV_NONCE_INFO_BYTES_ENCRYPTION_INFO_DE:[B

.field private static final ADV_NONCE_INFO_BYTES_SALT_DE:[B

.field private static final AES_KEY_INFO_BYTES:[B

.field private static final METADATA_KEY_HMAC_KEY_INFO_BYTES:[B

.field private static final MIC_HMAC_KEY_INFO_BYTES:[B

.field private static sCryptor:Lcom/android/server/nearby/util/encryption/CryptorMicImp;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 53
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const-string v1, "Unsigned Section AES key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->AES_KEY_INFO_BYTES:[B

    .line 55
    const-string v1, "Unsigned Section IV"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->ADV_NONCE_INFO_BYTES_SALT_DE:[B

    .line 57
    const-string v1, "V1 derived salt"

    .line 58
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->ADV_NONCE_INFO_BYTES_ENCRYPTION_INFO_DE:[B

    .line 59
    const-string v1, "Unsigned Section metadata key HMAC key"

    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->METADATA_KEY_HMAC_KEY_INFO_BYTES:[B

    .line 61
    const-string v1, "Unsigned Section HMAC key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->MIC_HMAC_KEY_INFO_BYTES:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Lcom/android/server/nearby/util/encryption/Cryptor;-><init>()V

    return-void
.end method

.method public static generateAdvNonce([B)[B
    .registers 5

    .line 107
    sget-object v0, Lcom/android/server/nearby/util/encryption/Cryptor;->NP_HKDF_SALT:[B

    sget-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->ADV_NONCE_INFO_BYTES_SALT_DE:[B

    const/16 v2, 0x10

    const-string v3, "HmacSHA256"

    invoke-static {v3, p0, v0, v1, v2}, Lcom/android/server/nearby/util/encryption/Cryptor;->computeHkdf(Ljava/lang/String;[B[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateAdvNonce([BI)[B
    .registers 5

    const/4 v0, 0x4

    .line 122
    new-array v0, v0, [B

    const/4 v1, 0x3

    int-to-byte p1, p1

    .line 123
    aput-byte p1, v0, v1

    .line 124
    sget-object p1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->ADV_NONCE_INFO_BYTES_ENCRYPTION_INFO_DE:[B

    filled-new-array {p1, v0}, [[B

    move-result-object p1

    .line 125
    invoke-static {p1}, Lcom/android/server/nearby/util/ArrayUtils;->concatByteArrays([[B)[B

    move-result-object p1

    .line 126
    sget-object v0, Lcom/android/server/nearby/util/encryption/Cryptor;->NP_HKDF_SALT:[B

    const/16 v1, 0xc

    const-string v2, "HmacSHA256"

    invoke-static {v2, p0, v0, p1, v1}, Lcom/android/server/nearby/util/encryption/Cryptor;->computeHkdf(Ljava/lang/String;[B[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static generateAesKey([B)[B
    .registers 5

    .line 260
    sget-object v0, Lcom/android/server/nearby/util/encryption/Cryptor;->NP_HKDF_SALT:[B

    sget-object v1, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->AES_KEY_INFO_BYTES:[B

    const/16 v2, 0x10

    const-string v3, "HmacSHA256"

    invoke-static {v3, p0, v0, v1, v2}, Lcom/android/server/nearby/util/encryption/Cryptor;->computeHkdf(Ljava/lang/String;[B[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static generateHmacKey([B[B)[B
    .registers 5

    .line 279
    sget-object v0, Lcom/android/server/nearby/util/encryption/Cryptor;->NP_HKDF_SALT:[B

    const/16 v1, 0x20

    const-string v2, "HmacSHA256"

    invoke-static {v2, p0, v0, p1, v1}, Lcom/android/server/nearby/util/encryption/Cryptor;->computeHkdf(Ljava/lang/String;[B[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateMetadataEncryptionKeyTag([B[B)[B
    .registers 3

    .line 93
    :try_start_0
    invoke-static {p1}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateMetadataKeyHmacKey([B)[B

    move-result-object p1

    .line 94
    const-string v0, "HmacSHA256"

    invoke-static {v0, p0, p1}, Lcom/android/server/nearby/util/encryption/Cryptor;->generateHmac(Ljava/lang/String;[B[B)[B

    move-result-object p0
    :try_end_a
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    .line 97
    const-string p1, "NearbyService"

    const-string v0, "Failed to generate Metadata encryption key tag."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static generateMetadataKeyHmacKey([B)[B
    .registers 2

    .line 270
    sget-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->METADATA_KEY_HMAC_KEY_INFO_BYTES:[B

    invoke-static {p0, v0}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateHmacKey([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static generateMicHmacKey([B)[B
    .registers 2

    .line 274
    sget-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->MIC_HMAC_KEY_INFO_BYTES:[B

    invoke-static {p0, v0}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateHmacKey([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getInstance()Lcom/android/server/nearby/util/encryption/CryptorMicImp;
    .registers 1

    .line 77
    sget-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->sCryptor:Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    if-nez v0, :cond_b

    .line 78
    new-instance v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    invoke-direct {v0}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;-><init>()V

    sput-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->sCryptor:Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    .line 80
    :cond_b
    sget-object v0, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->sCryptor:Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    return-object v0
.end method


# virtual methods
.method public decrypt([B[B[B)[B
    .registers 8

    .line 178
    const-string p0, "NearbyService"

    const/4 v0, 0x0

    if-eqz p1, :cond_44

    if-eqz p2, :cond_44

    if-nez p3, :cond_a

    goto :goto_44

    .line 184
    :cond_a
    :try_start_a
    const-string v1, "AES/CTR/NoPadding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1
    :try_end_10
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_a .. :try_end_10} :catch_3e
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_a .. :try_end_10} :catch_3e

    .line 191
    :try_start_10
    invoke-static {p3}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAesKey([B)[B

    move-result-object p3
    :try_end_14
    .catch Ljava/security/GeneralSecurityException; {:try_start_10 .. :try_end_14} :catch_37

    .line 196
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v2, p3, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 198
    :try_start_1b
    new-instance p3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p3, p2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 p2, 0x2

    invoke-virtual {v1, p2, v2, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_24
    .catch Ljava/security/InvalidKeyException; {:try_start_1b .. :try_end_24} :catch_30
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1b .. :try_end_24} :catch_30

    .line 205
    :try_start_24
    invoke-virtual {v1, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_28
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_24 .. :try_end_28} :catch_29
    .catch Ljavax/crypto/BadPaddingException; {:try_start_24 .. :try_end_28} :catch_29

    return-object p0

    :catch_29
    move-exception p1

    .line 207
    const-string p2, "Failed to decrypt bytes with secret key."

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    :catch_30
    move-exception p1

    .line 200
    const-string p2, "Failed to initialize cipher."

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    :catch_37
    move-exception p1

    .line 193
    const-string p2, "Decryption failed because failed to generate the AES key."

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    :catch_3e
    move-exception p1

    .line 186
    const-string p2, "Failed to get cipher instance."

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_44
    :goto_44
    return-object v0
.end method

.method public encrypt([B[B[B)[B
    .registers 9

    .line 137
    const-string p0, "Failed to encrypt with secret key."

    const-string v0, "NearbyService"

    const/4 v1, 0x0

    if-eqz p1, :cond_4a

    if-eqz p2, :cond_4a

    if-nez p3, :cond_c

    goto :goto_4a

    .line 142
    :cond_c
    :try_start_c
    const-string v2, "AES/CTR/NoPadding"

    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2
    :try_end_12
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c .. :try_end_12} :catch_46
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_c .. :try_end_12} :catch_46

    .line 150
    :try_start_12
    invoke-static {p3}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAesKey([B)[B

    move-result-object p3
    :try_end_16
    .catch Ljava/security/GeneralSecurityException; {:try_start_12 .. :try_end_16} :catch_3f

    if-nez p3, :cond_1e

    .line 156
    const-string p0, "Failed to generate the AES key."

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 159
    :cond_1e
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, p3, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 161
    :try_start_25
    new-instance p3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p3, p2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 p2, 0x1

    invoke-virtual {v2, p2, v3, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_2e
    .catch Ljava/security/InvalidKeyException; {:try_start_25 .. :try_end_2e} :catch_38
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_25 .. :try_end_2e} :catch_38

    .line 168
    :try_start_2e
    invoke-virtual {v2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_32
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_2e .. :try_end_32} :catch_33
    .catch Ljavax/crypto/BadPaddingException; {:try_start_2e .. :try_end_32} :catch_33

    return-object p0

    :catch_33
    move-exception p1

    .line 170
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :catch_38
    move-exception p0

    .line 163
    const-string p1, "Failed to initialize cipher."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :catch_3f
    move-exception p0

    .line 152
    const-string p1, "Encryption failed because failed to generate the AES key."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :catch_46
    move-exception p1

    .line 144
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4a
    :goto_4a
    return-object v1
.end method

.method generateHmacTag([B[B)[B
    .registers 4

    const/4 p0, 0x0

    if-eqz p1, :cond_26

    if-nez p2, :cond_6

    goto :goto_26

    .line 245
    :cond_6
    :try_start_6
    invoke-static {p2}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateMicHmacKey([B)[B

    move-result-object p2

    .line 246
    const-string v0, "HmacSHA256"

    invoke-static {v0, p1, p2}, Lcom/android/server/nearby/util/encryption/Cryptor;->generateHmac(Ljava/lang/String;[B[B)[B

    move-result-object p1

    .line 248
    invoke-static {p1}, Lcom/android/server/nearby/util/ArrayUtils;->isEmpty([B)Z

    move-result p2

    if-eqz p2, :cond_17

    return-object p0

    :cond_17
    const/16 p2, 0x10

    .line 251
    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0
    :try_end_1d
    .catch Ljava/security/GeneralSecurityException; {:try_start_6 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p1

    .line 253
    const-string p2, "NearbyService"

    const-string v0, "Failed to generate mic hmac key."

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_26
    :goto_26
    return-object p0
.end method

.method public getSignatureLength()I
    .registers 1

    .line 0
    const/16 p0, 0x10

    return p0
.end method

.method public sign([B[B)[B
    .registers 3

    .line 215
    invoke-virtual {p0, p1, p2}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateHmacTag([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public verify([B[B[B)Z
    .registers 4

    .line 226
    invoke-virtual {p0, p1, p2}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->sign([B[B)[B

    move-result-object p0

    invoke-static {p0, p3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method
