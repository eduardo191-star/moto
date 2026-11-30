.class public final Lcom/android/org/conscrypt/CertBlocklistImpl;
.super Ljava/lang/Object;
.source "CertBlocklistImpl.java"

# interfaces
.implements Lcom/android/org/conscrypt/CertBlocklist;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;,
        Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    }
.end annotation


# static fields
.field private static final blacklist CACHE_SIZE:I = 0x40

.field private static final blacklist DIGEST_SHA1:Ljava/lang/String; = "SHA-1"

.field private static final blacklist DIGEST_SHA256:Ljava/lang/String; = "SHA-256"

.field static final blacklist SHA1_TEST:[B

.field static final blacklist SHA256_TEST:[B

.field private static final blacklist logger:Ljava/util/logging/Logger;


# instance fields
.field private blacklist cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Ljava/util/Optional<",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

.field private final blacklist serialBlocklist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/math/BigInteger;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist sha1PubkeyBlocklist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist sha256PubkeyBlocklist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$smreadPublicKeyBlockList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readPublicKeyBlockList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smreadSerialBlockList(Ljava/lang/String;)Ljava/util/Set;
    .registers 1

    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readSerialBlockList(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 51
    const-class v0, Lcom/android/org/conscrypt/CertBlocklistImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    .line 259
    const/16 v0, 0x14

    new-array v0, v0, [B

    fill-array-data v0, :array_20

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl;->SHA1_TEST:[B

    .line 270
    const/16 v0, 0x20

    new-array v0, v0, [B

    fill-array-data v0, :array_2e

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl;->SHA256_TEST:[B

    return-void

    nop

    :array_20
    .array-data 1
        -0x46t
        -0x19t
        -0x72t
        0x6bt
        -0x13t
        0x65t
        -0x5et
        -0x41t
        0x60t
        -0x23t
        -0x13t
        -0x22t
        0x7ft
        -0x27t
        0x1et
        -0x7et
        0x58t
        0x65t
        -0x17t
        0x3dt
    .end array-data

    :array_2e
    .array-data 1
        -0x80t
        -0x67t
        0x64t
        -0x4ft
        0x5et
        -0x65t
        -0x2dt
        0x12t
        -0x67t
        0x3dt
        -0x67t
        -0x7ct
        0x4t
        0x55t
        0x51t
        -0xbt
        0x3t
        -0xet
        -0x31t
        -0x72t
        0x68t
        -0xdt
        -0x6ft
        -0x78t
        -0x6et
        0x1bt
        -0x5dt
        0xft
        -0x1at
        0x23t
        -0x7t
        -0x3t
    .end array-data
.end method

.method private constructor blacklist <init>(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)V
    .registers 3
    .param p1, "builder"    # Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistImpl$1;

    invoke-direct {v0, p0}, Lcom/android/org/conscrypt/CertBlocklistImpl$1;-><init>(Lcom/android/org/conscrypt/CertBlocklistImpl;)V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->cache:Ljava/util/Map;

    .line 96
    invoke-static {p1}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->-$$Nest$fgetserialBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->serialBlocklist:Ljava/util/Set;

    .line 97
    invoke-static {p1}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->-$$Nest$fgetsha1PubkeyBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha1PubkeyBlocklist:Ljava/util/Map;

    .line 98
    invoke-static {p1}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->-$$Nest$fgetsha256PubkeyBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha256PubkeyBlocklist:Ljava/util/Map;

    .line 99
    invoke-static {p1}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->-$$Nest$fgetmetrics(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Lcom/android/org/conscrypt/metrics/StatsLog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    .line 100
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;Lcom/android/org/conscrypt/CertBlocklistImpl-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/CertBlocklistImpl;-><init>(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)V

    return-void
.end method

.method private static blacklist closeQuietly(Ljava/io/Closeable;)V
    .registers 2
    .param p0, "closeable"    # Ljava/io/Closeable;

    .line 225
    if-eqz p0, :cond_a

    .line 227
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_5} :catch_8
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_6

    .line 232
    goto :goto_a

    .line 230
    :catch_6
    move-exception v0

    goto :goto_a

    .line 228
    :catch_8
    move-exception v0

    .line 229
    .local v0, "rethrown":Ljava/lang/RuntimeException;
    throw v0

    .line 234
    .end local v0    # "rethrown":Ljava/lang/RuntimeException;
    :cond_a
    :goto_a
    return-void
.end method

.method public static blacklist getDefault()Lcom/android/org/conscrypt/CertBlocklistImpl;
    .registers 1

    .line 167
    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    invoke-direct {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->loadAllDefaults()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->build()Lcom/android/org/conscrypt/CertBlocklistImpl;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist isHex(Ljava/lang/String;)Z
    .registers 6
    .param p0, "value"    # Ljava/lang/String;

    .line 172
    :try_start_0
    new-instance v0, Ljava/math/BigInteger;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_7} :catch_9

    .line 173
    const/4 v0, 0x1

    return v0

    .line 174
    :catch_9
    move-exception v0

    .line 175
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not parse hex value "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 176
    const/4 v1, 0x0

    return v1
.end method

.method private static blacklist isPubkeyHash(Ljava/lang/String;I)Z
    .registers 6
    .param p0, "value"    # Ljava/lang/String;
    .param p1, "expectedHashLength"    # I

    .line 181
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, p1, :cond_26

    .line 182
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid pubkey hash length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 183
    const/4 v0, 0x0

    return v0

    .line 185
    :cond_26
    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->isHex(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static blacklist isPublicKeyBlockListed([BLjava/util/Map;Ljava/lang/String;)Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    .registers 8
    .param p0, "encodedPublicKey"    # [B
    .param p2, "hashType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;"
        }
    .end annotation

    .line 340
    .local p1, "blocklist":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/org/conscrypt/ByteArray;Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;>;"
    :try_start_0
    invoke-static {p2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_4} :catch_15

    .line 344
    .local v0, "md":Ljava/security/MessageDigest;
    nop

    .line 345
    new-instance v1, Lcom/android/org/conscrypt/ByteArray;

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    .line 346
    .local v1, "out":Lcom/android/org/conscrypt/ByteArray;
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    return-object v2

    .line 341
    .end local v0    # "md":Ljava/security/MessageDigest;
    .end local v1    # "out":Lcom/android/org/conscrypt/ByteArray;
    :catch_15
    move-exception v0

    .line 342
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to get "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " MessageDigest"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 343
    const/4 v1, 0x0

    return-object v1
.end method

.method private static blacklist readBlocklist(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "path"    # Ljava/lang/String;

    .line 190
    :try_start_0
    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readFileAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_4} :catch_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 193
    :catch_5
    move-exception v0

    .line 194
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Could not read blocklist"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 191
    .end local v0    # "e":Ljava/io/IOException;
    :catch_10
    move-exception v0

    .line 195
    nop

    .line 196
    :goto_12
    const-string v0, ""

    return-object v0
.end method

.method private static blacklist readFileAsBytes(Ljava/lang/String;)Ljava/io/ByteArrayOutputStream;
    .registers 6
    .param p0, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    const/4 v0, 0x0

    .line 208
    .local v0, "f":Ljava/io/RandomAccessFile;
    :try_start_1
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    .line 209
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 210
    .local v1, "bytes":Ljava/io/ByteArrayOutputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 212
    .local v2, "buffer":[B
    :goto_17
    invoke-virtual {v0, v2}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v3
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_28

    .line 213
    .local v3, "byteCount":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_23

    .line 214
    nop

    .line 219
    invoke-static {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->closeQuietly(Ljava/io/Closeable;)V

    .line 214
    return-object v1

    .line 216
    :cond_23
    const/4 v4, 0x0

    :try_start_24
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    .line 217
    .end local v3    # "byteCount":I
    goto :goto_17

    .line 219
    .end local v1    # "bytes":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buffer":[B
    :catchall_28
    move-exception v1

    invoke-static {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->closeQuietly(Ljava/io/Closeable;)V

    .line 220
    throw v1
.end method

.method private static blacklist readFileAsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readFileAsBytes(Ljava/lang/String;)Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist readPublicKeyBlockList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .registers 14
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "hashType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;"
        }
    .end annotation

    .line 286
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 288
    .local v0, "bl":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/org/conscrypt/ByteArray;Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;>;"
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "SHA-1"

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_110

    :cond_10
    goto :goto_23

    :sswitch_11
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    move v1, v3

    goto :goto_24

    :sswitch_19
    const-string v1, "SHA-256"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_24

    :goto_23
    move v1, v4

    :goto_24
    packed-switch v1, :pswitch_data_11a

    .line 301
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown hashType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Expected SHA-1 or SHA-256"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 293
    :pswitch_46
    new-instance v1, Lcom/android/org/conscrypt/ByteArray;

    sget-object v5, Lcom/android/org/conscrypt/CertBlocklistImpl;->SHA256_TEST:[B

    invoke-direct {v1, v5}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    new-instance v5, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    sget-object v6, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-direct {v5, v6, v3}, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;-><init>(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;I)V

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_58
    sget-object v3, Lcom/android/org/conscrypt/StaticBlocklist;->PUBLIC_KEYS:[[B

    array-length v3, v3

    if-ge v1, v3, :cond_73

    .line 296
    new-instance v3, Lcom/android/org/conscrypt/ByteArray;

    sget-object v5, Lcom/android/org/conscrypt/StaticBlocklist;->PUBLIC_KEYS:[[B

    aget-object v5, v5, v1

    invoke-direct {v3, v5}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    new-instance v5, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    sget-object v6, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-direct {v5, v6, v1}, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;-><init>(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;I)V

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    .line 299
    .end local v1    # "i":I
    :cond_73
    goto :goto_86

    .line 290
    :pswitch_74
    new-instance v1, Lcom/android/org/conscrypt/ByteArray;

    sget-object v5, Lcom/android/org/conscrypt/CertBlocklistImpl;->SHA1_TEST:[B

    invoke-direct {v1, v5}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    new-instance v5, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    sget-object v6, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-direct {v5, v6, v3}, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;-><init>(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;I)V

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    nop

    .line 307
    :goto_86
    :try_start_86
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1
    :try_end_8a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_86 .. :try_end_8a} :catch_ee

    .line 311
    .local v1, "md":Ljava/security/MessageDigest;
    nop

    .line 315
    invoke-virtual {v1}, Ljava/security/MessageDigest;->getDigestLength()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    .line 318
    .local v3, "hashLength":I
    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readBlocklist(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 319
    .local v5, "pubkeyBlocklist":Ljava/lang/String;
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    sget-object v2, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    goto :goto_a0

    :cond_9e
    sget-object v2, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    .line 320
    .local v2, "origin":Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    :goto_a0
    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ed

    .line 321
    const-string v6, ","

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 322
    .local v4, "fileBlocklist":[Ljava/lang/String;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_af
    array-length v7, v4

    if-ge v6, v7, :cond_ed

    .line 323
    aget-object v7, v4, v6

    .line 324
    .local v7, "value":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 325
    invoke-static {v7, v3}, Lcom/android/org/conscrypt/CertBlocklistImpl;->isPubkeyHash(Ljava/lang/String;I)Z

    move-result v8

    if-eqz v8, :cond_d0

    .line 326
    new-instance v8, Lcom/android/org/conscrypt/ByteArray;

    invoke-static {v7}, Lcom/android/org/conscrypt/Hex;->decodeHex(Ljava/lang/String;)[B

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    new-instance v9, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    invoke-direct {v9, v2, v6}, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;-><init>(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;I)V

    invoke-interface {v0, v8, v9}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ea

    .line 328
    :cond_d0
    sget-object v8, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v9, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Tried to blocklist invalid pubkey "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 322
    .end local v7    # "value":Ljava/lang/String;
    :goto_ea
    add-int/lit8 v6, v6, 0x1

    goto :goto_af

    .line 333
    .end local v4    # "fileBlocklist":[Ljava/lang/String;
    .end local v6    # "i":I
    :cond_ed
    return-object v0

    .line 308
    .end local v1    # "md":Ljava/security/MessageDigest;
    .end local v2    # "origin":Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    .end local v3    # "hashLength":I
    .end local v5    # "pubkeyBlocklist":Ljava/lang/String;
    :catch_ee
    move-exception v1

    .line 309
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    sget-object v2, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to get "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " MessageDigest"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 310
    return-object v0

    :sswitch_data_110
    .sparse-switch
        -0x5ad4ae6e -> :sswitch_19
        0x4b35330 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_11a
    .packed-switch 0x0
        :pswitch_74
        :pswitch_46
    .end packed-switch
.end method

.method private static blacklist readSerialBlockList(Ljava/lang/String;)Ljava/util/Set;
    .registers 12
    .param p0, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/math/BigInteger;",
            ">;"
        }
    .end annotation

    .line 242
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 243
    .local v0, "bl":Ljava/util/Set;, "Ljava/util/Set<Ljava/math/BigInteger;>;"
    invoke-static {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->readBlocklist(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 244
    .local v1, "serialBlocklist":Ljava/lang/String;
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_47

    .line 245
    const-string v2, ","

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1a
    if-ge v4, v3, :cond_47

    aget-object v5, v2, v4

    .line 247
    .local v5, "value":Ljava/lang/String;
    :try_start_1e
    new-instance v6, Ljava/math/BigInteger;

    const/16 v7, 0x10

    invoke-direct {v6, v5, v7}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catch Ljava/lang/NumberFormatException; {:try_start_1e .. :try_end_28} :catch_29

    .line 250
    goto :goto_44

    .line 248
    :catch_29
    move-exception v6

    .line 249
    .local v6, "e":Ljava/lang/NumberFormatException;
    sget-object v7, Lcom/android/org/conscrypt/CertBlocklistImpl;->logger:Ljava/util/logging/Logger;

    sget-object v8, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Tried to blacklist invalid serial number "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 245
    .end local v5    # "value":Ljava/lang/String;
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :goto_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 255
    :cond_47
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public blacklist isPublicKeyBlockListed(Ljava/security/PublicKey;)Z
    .registers 9
    .param p1, "publicKey"    # Ljava/security/PublicKey;

    .line 351
    invoke-interface {p1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v0

    .line 355
    .local v0, "encodedPublicKey":[B
    new-instance v1, Lcom/android/org/conscrypt/ByteArray;

    invoke-direct {v1, v0}, Lcom/android/org/conscrypt/ByteArray;-><init>([B)V

    .line 356
    .local v1, "cacheKey":Lcom/android/org/conscrypt/ByteArray;
    iget-object v2, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->cache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Optional;

    .line 357
    .local v2, "cachedResult":Ljava/util/Optional;, "Ljava/util/Optional<Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;>;"
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_28

    .line 358
    invoke-virtual {v2}, Ljava/util/Optional;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_27

    .line 359
    iget-object v3, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/org/conscrypt/CertBlocklistEntry;

    invoke-interface {v3, v5}, Lcom/android/org/conscrypt/metrics/StatsLog;->reportBlocklistHit(Lcom/android/org/conscrypt/CertBlocklistEntry;)V

    .line 360
    return v4

    .line 362
    :cond_27
    return v3

    .line 364
    :cond_28
    iget-object v5, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha1PubkeyBlocklist:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_49

    .line 365
    iget-object v5, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha1PubkeyBlocklist:Ljava/util/Map;

    .line 366
    const-string v6, "SHA-1"

    invoke-static {v0, v5, v6}, Lcom/android/org/conscrypt/CertBlocklistImpl;->isPublicKeyBlockListed([BLjava/util/Map;Ljava/lang/String;)Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    move-result-object v5

    .line 367
    .local v5, "entry":Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    if-eqz v5, :cond_49

    .line 368
    iget-object v3, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->cache:Ljava/util/Map;

    invoke-static {v5}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v6

    invoke-interface {v3, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    iget-object v3, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    invoke-interface {v3, v5}, Lcom/android/org/conscrypt/metrics/StatsLog;->reportBlocklistHit(Lcom/android/org/conscrypt/CertBlocklistEntry;)V

    .line 370
    return v4

    .line 373
    .end local v5    # "entry":Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    :cond_49
    iget-object v5, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha256PubkeyBlocklist:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6a

    .line 374
    iget-object v5, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->sha256PubkeyBlocklist:Ljava/util/Map;

    .line 375
    const-string v6, "SHA-256"

    invoke-static {v0, v5, v6}, Lcom/android/org/conscrypt/CertBlocklistImpl;->isPublicKeyBlockListed([BLjava/util/Map;Ljava/lang/String;)Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;

    move-result-object v5

    .line 376
    .restart local v5    # "entry":Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    if-eqz v5, :cond_6a

    .line 377
    iget-object v3, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->cache:Ljava/util/Map;

    invoke-static {v5}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v6

    invoke-interface {v3, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    iget-object v3, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    invoke-interface {v3, v5}, Lcom/android/org/conscrypt/metrics/StatsLog;->reportBlocklistHit(Lcom/android/org/conscrypt/CertBlocklistEntry;)V

    .line 379
    return v4

    .line 382
    .end local v5    # "entry":Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
    :cond_6a
    iget-object v4, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->cache:Ljava/util/Map;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v5

    invoke-interface {v4, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    return v3
.end method

.method public blacklist isSerialNumberBlockListed(Ljava/math/BigInteger;)Z
    .registers 3
    .param p1, "serial"    # Ljava/math/BigInteger;

    .line 388
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl;->serialBlocklist:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
