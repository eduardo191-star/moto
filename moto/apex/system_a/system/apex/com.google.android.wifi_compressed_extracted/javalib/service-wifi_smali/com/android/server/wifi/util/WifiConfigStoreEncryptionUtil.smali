.class public Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;
.super Ljava/lang/Object;
.source "WifiConfigStoreEncryptionUtil.java"


# instance fields
.field private final mDataFileName:Ljava/lang/String;

.field private mEncryptCipher:Ljavax/crypto/Cipher;

.field private final mSecretKeyReference:Ljavax/crypto/SecretKey;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 73
    iput-object p1, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mDataFileName:Ljava/lang/String;

    .line 74
    invoke-direct {p0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->getKeyAlias()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->getOrCreateSecretKey(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mSecretKeyReference:Ljavax/crypto/SecretKey;

    .line 76
    :try_start_15
    const-string p1, "AES/GCM/NoPadding"

    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mEncryptCipher:Ljavax/crypto/Cipher;
    :try_end_1d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_15 .. :try_end_1d} :catch_22
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_15 .. :try_end_1d} :catch_20
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p1

    goto :goto_24

    :catch_20
    move-exception p1

    goto :goto_2a

    :catch_22
    move-exception p1

    goto :goto_30

    .line 82
    :goto_24
    const-string v0, "exception caught"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_35

    .line 80
    :goto_2a
    const-string v0, "encrypt had a padding exception"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_35

    .line 78
    :goto_30
    const-string v0, "encrypt could not find the algorithm: AES/GCM/NoPadding"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_35
    return-void

    .line 70
    :cond_36
    const-string p0, "dataFileName must not be null or the empty string"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private getKeyAlias()Ljava/lang/String;
    .registers 2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mDataFileName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".data-encryption-key"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOrCreateSecretKey(Ljava/lang/String;)Ljavax/crypto/SecretKey;
    .registers 7

    .line 156
    const-string v0, "keystore contains the alias and the secret key entry was null"

    const/16 v1, 0x3f2

    const/4 v2, 0x0

    .line 158
    :try_start_5
    invoke-static {v1}, Landroid/security/keystore/AndroidKeyStoreProvider;->getKeyStoreForUid(I)Ljava/security/KeyStore;

    move-result-object v3

    .line 159
    invoke-virtual {v3, p1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_33

    .line 161
    invoke-virtual {v3, p1, v2}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object p1

    check-cast p1, Ljava/security/KeyStore$SecretKeyEntry;

    if-eqz p1, :cond_2a

    .line 163
    invoke-virtual {p1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object p0

    return-object p0

    :catch_1c
    move-exception p1

    goto :goto_6b

    :catch_1e
    move-exception p1

    goto :goto_71

    :catch_20
    move-exception p1

    goto :goto_77

    :catch_22
    move-exception p1

    goto :goto_7d

    :catch_24
    move-exception p1

    goto :goto_83

    :catch_26
    move-exception p1

    goto :goto_89

    :catch_28
    move-exception p1

    goto :goto_8f

    .line 165
    :cond_2a
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v2

    .line 170
    :cond_33
    const-string v0, "AES"

    const-string v3, "AndroidKeyStore"

    .line 171
    invoke-static {v0, v3}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    .line 173
    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v4, 0x3

    invoke-direct {v3, p1, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string p1, "GCM"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 175
    invoke-virtual {v3, p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const-string v3, "NoPadding"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 176
    invoke-virtual {p1, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const/16 v3, 0x100

    .line 177
    invoke-virtual {p1, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    .line 178
    invoke-virtual {p1, v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUid(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    .line 179
    invoke-virtual {p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object p1

    .line 181
    invoke-virtual {v0, p1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 182
    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0
    :try_end_6a
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_5 .. :try_end_6a} :catch_28
    .catch Ljava/security/KeyStoreException; {:try_start_5 .. :try_end_6a} :catch_26
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_6a} :catch_24
    .catch Ljava/security/NoSuchProviderException; {:try_start_5 .. :try_end_6a} :catch_22
    .catch Ljava/security/UnrecoverableEntryException; {:try_start_5 .. :try_end_6a} :catch_20
    .catch Ljava/security/ProviderException; {:try_start_5 .. :try_end_6a} :catch_1e
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_6a} :catch_1c

    return-object p0

    .line 197
    :goto_6b
    const-string v0, "exception caught"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 195
    :goto_71
    const-string v0, "getOrCreateSecretKey had a provider exception."

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 193
    :goto_77
    const-string v0, "getOrCreateSecretKey had an unrecoverable entry exception."

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 191
    :goto_7d
    const-string v0, "getOrCreateSecretKey cannot find crypto provider"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 189
    :goto_83
    const-string v0, "getOrCreateSecretKey cannot find algorithm"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 187
    :goto_89
    const-string v0, "getOrCreateSecretKey cannot find the keystore: AndroidKeyStore"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_94

    .line 185
    :goto_8f
    const-string v0, "getOrCreateSecretKey had an invalid algorithm parameter"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_94
    return-object v2
.end method

.method private reportException(Ljava/lang/Exception;Ljava/lang/String;)V
    .registers 4

    .line 203
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "An irrecoverable key store error was encountered: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "WifiConfigStoreEncryptionUtil"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B
    .registers 6

    .line 131
    :try_start_0
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 132
    new-instance v1, Ljavax/crypto/spec/GCMParameterSpec;

    invoke-virtual {p1}, Lcom/android/server/wifi/util/EncryptedData;->getIv()[B

    move-result-object v2

    const/16 v3, 0x80

    invoke-direct {v1, v3, v2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 133
    iget-object v2, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mSecretKeyReference:Ljavax/crypto/SecretKey;

    if-eqz v2, :cond_59

    const/4 v3, 0x2

    .line 134
    invoke-virtual {v0, v3, v2, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 135
    invoke-virtual {p1}, Lcom/android/server/wifi/util/EncryptedData;->getEncryptedData()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_21
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_21} :catch_2e
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_21} :catch_2c
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_21} :catch_2a
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_21} :catch_28
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_21} :catch_26
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_21} :catch_24
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_22

    return-object p0

    :catch_22
    move-exception p1

    goto :goto_30

    :catch_24
    move-exception p1

    goto :goto_36

    :catch_26
    move-exception p1

    goto :goto_3c

    :catch_28
    move-exception p1

    goto :goto_42

    :catch_2a
    move-exception p1

    goto :goto_48

    :catch_2c
    move-exception p1

    goto :goto_4e

    :catch_2e
    move-exception p1

    goto :goto_54

    .line 150
    :goto_30
    const-string v0, "exception caught"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 148
    :goto_36
    const-string v0, "decrypt had an invalid algorithm parameter"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 146
    :goto_3c
    const-string v0, "decrypt had an invalid key"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 144
    :goto_42
    const-string v0, "decrypt had bad padding"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 142
    :goto_48
    const-string v0, "decrypt had a illegal block size"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 140
    :goto_4e
    const-string v0, "decrypt could not find padding algorithm"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_59

    .line 138
    :goto_54
    const-string v0, "decrypt could not find cipher algorithm AES/GCM/NoPadding"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_59
    :goto_59
    const/4 p0, 0x0

    return-object p0
.end method

.method public encrypt([B)Lcom/android/server/wifi/util/EncryptedData;
    .registers 6

    .line 97
    const-string v0, "secretKeyReference is null."

    const/4 v1, 0x0

    if-eqz p1, :cond_4d

    array-length v2, p1

    if-nez v2, :cond_9

    goto :goto_4d

    .line 102
    :cond_9
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mSecretKeyReference:Ljavax/crypto/SecretKey;

    if-eqz v2, :cond_2d

    .line 103
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mEncryptCipher:Ljavax/crypto/Cipher;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 104
    new-instance v0, Lcom/android/server/wifi/util/EncryptedData;

    iget-object v2, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mEncryptCipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    iget-object v2, p0, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->mEncryptCipher:Ljavax/crypto/Cipher;

    .line 105
    invoke-virtual {v2}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    invoke-direct {v0, p1, v2}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    return-object v0

    :catch_25
    move-exception p1

    goto :goto_36

    :catch_27
    move-exception p1

    goto :goto_3c

    :catch_29
    move-exception p1

    goto :goto_42

    :catch_2b
    move-exception p1

    goto :goto_48

    .line 107
    :cond_2d
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_35
    .catch Ljavax/crypto/BadPaddingException; {:try_start_9 .. :try_end_35} :catch_2b
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_9 .. :try_end_35} :catch_29
    .catch Ljava/security/InvalidKeyException; {:try_start_9 .. :try_end_35} :catch_27
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_35} :catch_25

    return-object v1

    .line 117
    :goto_36
    const-string v0, "exception caught"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_4d

    .line 115
    :goto_3c
    const-string v0, "encrypt received an invalid key"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_4d

    .line 113
    :goto_42
    const-string v0, "encrypt had an illegal block size"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_4d

    .line 111
    :goto_48
    const-string v0, "encrypt had a padding problem"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_4d
    :goto_4d
    return-object v1
.end method
