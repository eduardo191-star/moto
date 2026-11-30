.class public Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;
.super Ljava/lang/Object;
.source "EapAkaResponse.java"


# instance fields
.field private mResponse:Ljava/lang/String;

.field private mSynchronizationFailureResponse:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateMac([B[B)[B
    .registers 8

    .line 292
    const-string v0, "ServiceEntitlement"

    const-string v1, "HmacSHA1"

    const-string v2, "Invalid result! length should be 20, but "

    const/4 v3, 0x0

    :try_start_7
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v4

    .line 293
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v5, p0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 294
    invoke-virtual {v4, v5}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 295
    invoke-virtual {v4, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0

    if-eqz p0, :cond_2a

    .line 297
    array-length p1, p0

    const/16 v1, 0x14

    if-eq p1, v1, :cond_1f

    goto :goto_2a

    :cond_1f
    const/16 p1, 0x10

    .line 302
    new-array v1, p1, [B

    const/4 v2, 0x0

    .line 303
    invoke-static {p0, v2, v1, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :catch_28
    move-exception p0

    goto :goto_3b

    .line 298
    :cond_2a
    :goto_2a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_3a} :catch_28
    .catch Ljava/security/InvalidKeyException; {:try_start_7 .. :try_end_3a} :catch_28

    return-object v3

    .line 306
    :goto_3b
    const-string p1, "calculateMac failed!"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3
.end method

.method private static createEapAkaChallengeResponse([BB)[B
    .registers 9

    .line 231
    array-length v0, p0

    add-int/lit8 v0, v0, 0x20

    new-array v1, v0, [B

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 234
    aput-byte v3, v1, v2

    const/4 v4, 0x1

    .line 236
    aput-byte p1, v1, v4

    .line 238
    invoke-static {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object p1

    .line 239
    aget-byte v0, p1, v3

    aput-byte v0, v1, v3

    const/4 v0, 0x3

    .line 240
    aget-byte p1, p1, v0

    aput-byte p1, v1, v0

    const/16 p1, 0x17

    const/4 v5, 0x4

    .line 241
    aput-byte p1, v1, v5

    const/4 p1, 0x5

    .line 242
    aput-byte v4, v1, p1

    const/4 v4, 0x6

    .line 244
    aput-byte v2, v1, v4

    const/4 v4, 0x7

    .line 245
    aput-byte v2, v1, v4

    const/16 v4, 0x8

    .line 250
    aput-byte v0, v1, v4

    .line 255
    array-length v6, p0

    add-int/2addr v6, v5

    div-int/2addr v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    const/16 v6, 0x9

    .line 256
    aput-byte v5, v1, v6

    .line 259
    array-length v5, p0

    mul-int/2addr v5, v4

    invoke-static {v5}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object v4

    .line 260
    aget-byte v3, v4, v3

    const/16 v5, 0xa

    aput-byte v3, v1, v5

    .line 261
    aget-byte v0, v4, v0

    const/16 v3, 0xb

    aput-byte v0, v1, v3

    .line 262
    array-length v0, p0

    const/16 v4, 0xc

    invoke-static {p0, v2, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    array-length p0, p0

    add-int/2addr v4, p0

    add-int/lit8 v0, p0, 0xd

    .line 266
    aput-byte v3, v1, v4

    add-int/lit8 v3, p0, 0xe

    .line 269
    aput-byte p1, v1, v0

    add-int/lit8 p1, p0, 0xf

    .line 271
    aput-byte v2, v1, v3

    add-int/lit8 v0, p0, 0x10

    .line 272
    aput-byte v2, v1, p1

    add-int/lit8 p0, p0, 0x20

    .line 277
    invoke-static {v1, v0, p0, v2}, Ljava/util/Arrays;->fill([BIIB)V

    return-object v1
.end method

.method static generateEapAkaChallengeResponse([BB[B)[B
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    if-nez p2, :cond_6

    goto :goto_1a

    .line 175
    :cond_6
    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->createEapAkaChallengeResponse([BB)[B

    move-result-object p1

    .line 178
    invoke-static {p2, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->calculateMac([B[B)[B

    move-result-object p2

    if-nez p2, :cond_11

    return-object v0

    .line 185
    :cond_11
    array-length p0, p0

    add-int/lit8 p0, p0, 0x10

    const/4 v0, 0x0

    .line 186
    array-length v1, p2

    invoke-static {p2, v0, p1, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_1a
    :goto_1a
    return-object v0
.end method

.method static generateEapAkaSynchronizationFailureResponse([BB)[B
    .registers 8

    .line 199
    array-length v0, p0

    const/16 v1, 0xa

    add-int/2addr v0, v1

    new-array v2, v0, [B

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 202
    aput-byte v4, v2, v3

    const/4 v5, 0x1

    .line 204
    aput-byte p1, v2, v5

    .line 206
    invoke-static {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object p1

    .line 207
    aget-byte v0, p1, v4

    aput-byte v0, v2, v4

    const/4 v0, 0x3

    .line 208
    aget-byte p1, p1, v0

    aput-byte p1, v2, v0

    const/16 p1, 0x17

    const/4 v0, 0x4

    .line 209
    aput-byte p1, v2, v0

    const/4 p1, 0x5

    .line 210
    aput-byte v0, v2, p1

    const/4 p1, 0x6

    .line 212
    aput-byte v3, v2, p1

    const/4 p1, 0x7

    .line 213
    aput-byte v3, v2, p1

    const/16 p1, 0x8

    .line 216
    aput-byte v0, v2, p1

    const/16 p1, 0x9

    .line 219
    aput-byte v0, v2, p1

    .line 220
    array-length p1, p0

    invoke-static {p0, v3, v2, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method public static respondToEapAkaChallenge(Landroid/content/Context;ILcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;
    .registers 10

    .line 91
    const-class v0, Landroid/telephony/TelephonyManager;

    .line 92
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 93
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    const/16 p1, 0x14

    .line 100
    :try_start_e
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;->getSimAuthenticationRequest()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/16 v2, 0x81

    .line 98
    invoke-virtual {p0, v1, v2, v0}, Landroid/telephony/TelephonyManager;->getIccAuthentication(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_19
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_e .. :try_end_19} :catch_a0

    if-eqz v0, :cond_98

    .line 111
    invoke-static {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->from(Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;

    move-result-object v0

    .line 112
    new-instance v2, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;

    invoke-direct {v2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;-><init>()V

    .line 114
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->getRes()[B

    move-result-object v3

    .line 115
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->getIk()[B

    move-result-object v4

    .line 116
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->getCk()[B

    move-result-object v5

    .line 117
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->getAuts()[B

    move-result-object v0

    if-eqz v3, :cond_7b

    if-eqz v4, :cond_7b

    if-eqz v5, :cond_7b

    .line 124
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object p0

    .line 123
    invoke-static {v0, p0, p3}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->getImsiEap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-static {p0, v4, v5}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->create(Ljava/lang/String;[B[B)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;

    move-result-object p0

    if-eqz p0, :cond_73

    .line 130
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->getAut()[B

    move-result-object p3

    if-eqz p3, :cond_73

    .line 138
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;->getIdentifier()B

    move-result p2

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->getAut()[B

    move-result-object p0

    .line 137
    invoke-static {v3, p2, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->generateEapAkaChallengeResponse([BB[B)[B

    move-result-object p0

    if-eqz p0, :cond_6b

    .line 145
    invoke-static {p0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->mResponse:Ljava/lang/String;

    return-object v2

    .line 140
    :cond_6b
    new-instance p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string p2, "Failed to generate EAP-AKA Challenge Response data!"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 131
    :cond_73
    new-instance p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string p2, "Can\'t generate K_Aut!"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p0

    :cond_7b
    if-eqz v0, :cond_90

    .line 150
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;->getIdentifier()B

    move-result p0

    .line 149
    invoke-static {v0, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->generateEapAkaSynchronizationFailureResponse([BB)[B

    move-result-object p0

    .line 152
    invoke-static {p0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->mSynchronizationFailureResponse:Ljava/lang/String;

    return-object v2

    .line 155
    :cond_90
    new-instance p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string p2, "Invalid SIM EAP-AKA authentication response!"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 107
    :cond_98
    new-instance p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string p2, "EAP-AKA response is null!"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p0

    :catch_a0
    move-exception p0

    .line 102
    new-instance p2, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "UnsupportedOperationException"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    invoke-virtual {p0}, Ljava/lang/UnsupportedOperationException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p1, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public response()Ljava/lang/String;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->mResponse:Ljava/lang/String;

    return-object p0
.end method

.method public synchronizationFailureResponse()Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->mSynchronizationFailureResponse:Ljava/lang/String;

    return-object p0
.end method
