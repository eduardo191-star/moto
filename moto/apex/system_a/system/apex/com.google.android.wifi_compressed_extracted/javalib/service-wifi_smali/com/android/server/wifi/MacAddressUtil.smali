.class public Lcom/android/server/wifi/MacAddressUtil;
.super Ljava/lang/Object;
.source "MacAddressUtil.java"


# static fields
.field public static final MAC_RANDOMIZATION_ALIAS:Ljava/lang/String; = "MacRandSecret"

.field public static final MAC_RANDOMIZATION_SAP_ALIAS:Ljava/lang/String; = "MacRandSapSecret"


# instance fields
.field private final mKeystoreWrapper:Lcom/android/server/wifi/util/KeystoreWrapper;

.field private mMacForSap:Ljavax/crypto/Mac;

.field private mMacForSta:Ljavax/crypto/Mac;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/util/KeystoreWrapper;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSta:Ljavax/crypto/Mac;

    .line 48
    iput-object v0, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSap:Ljavax/crypto/Mac;

    .line 51
    iput-object p1, p0, Lcom/android/server/wifi/MacAddressUtil;->mKeystoreWrapper:Lcom/android/server/wifi/util/KeystoreWrapper;

    return-void
.end method

.method private cacheHashFunction(Ljava/lang/String;Ljavax/crypto/Mac;)V
    .registers 4

    .line 135
    const-string v0, "MacRandSecret"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 136
    iput-object p2, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSta:Ljavax/crypto/Mac;

    return-void

    .line 137
    :cond_b
    const-string v0, "MacRandSapSecret"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 138
    iput-object p2, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSap:Ljavax/crypto/Mac;

    :cond_15
    return-void
.end method

.method private calculatePersistentMacInternal(Ljava/lang/String;Ljavax/crypto/Mac;)Landroid/net/MacAddress;
    .registers 5

    const/4 p0, 0x0

    if-eqz p1, :cond_49

    if-nez p2, :cond_6

    goto :goto_49

    .line 66
    :cond_6
    :try_start_6
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0
    :try_end_10
    .catch Ljava/security/ProviderException; {:try_start_6 .. :try_end_10} :catch_41
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_10} :catch_41

    .line 71
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 72
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p1

    const-wide v0, 0xffffffffffffL

    and-long/2addr p1, v0

    const-wide v0, 0x20000000000L

    or-long/2addr p1, v0

    const-wide v0, -0x10000000001L

    and-long/2addr p1, v0

    .line 80
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v0, 0x0

    .line 81
    invoke-virtual {p0, v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 85
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    const/4 p1, 0x2

    const/16 p2, 0x8

    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-static {p0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0

    :catch_41
    move-exception p1

    .line 68
    const-string p2, "MacAddressUtil"

    const-string v0, "Failure in calculatePersistentMac"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_49
    :goto_49
    return-object p0
.end method

.method private calculatePersistentMacWithCachedHash(Ljava/lang/String;ILjava/lang/String;)Landroid/net/MacAddress;
    .registers 5

    .line 91
    invoke-direct {p0, p3}, Lcom/android/server/wifi/MacAddressUtil;->getCachedHashFunction(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacInternal(Ljava/lang/String;Ljavax/crypto/Mac;)Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_d

    return-object v0

    .line 100
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/MacAddressUtil;->mKeystoreWrapper:Lcom/android/server/wifi/util/KeystoreWrapper;

    invoke-virtual {v0, p2, p3}, Lcom/android/server/wifi/util/KeystoreWrapper;->getHmacSHA256ForUid(ILjava/lang/String;)Ljavax/crypto/Mac;

    move-result-object p2

    .line 101
    invoke-direct {p0, p3, p2}, Lcom/android/server/wifi/MacAddressUtil;->cacheHashFunction(Ljava/lang/String;Ljavax/crypto/Mac;)V

    .line 102
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacInternal(Ljava/lang/String;Ljavax/crypto/Mac;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private getCachedHashFunction(Ljava/lang/String;)Ljavax/crypto/Mac;
    .registers 3

    .line 126
    const-string v0, "MacRandSecret"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 127
    iget-object p0, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSta:Ljavax/crypto/Mac;

    return-object p0

    .line 128
    :cond_b
    const-string v0, "MacRandSapSecret"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/MacAddressUtil;->mMacForSap:Ljavax/crypto/Mac;

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public static nextMacAddress(Landroid/net/MacAddress;)Landroid/net/MacAddress;
    .registers 3

    .line 146
    invoke-virtual {p0}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p0

    const/4 v0, 0x5

    .line 147
    aget-byte v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 149
    invoke-static {p0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized calculatePersistentMacForSap(Ljava/lang/String;I)Landroid/net/MacAddress;
    .registers 4

    monitor-enter p0

    if-nez p1, :cond_6

    .line 120
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 122
    :cond_6
    :try_start_6
    const-string v0, "MacRandSapSecret"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacWithCachedHash(Ljava/lang/String;ILjava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-object p1

    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method public calculatePersistentMacForSta(Ljava/lang/String;I)Landroid/net/MacAddress;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 112
    :cond_4
    const-string v0, "MacRandSecret"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacWithCachedHash(Ljava/lang/String;ILjava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method
