.class public abstract Lcom/android/wifi/x/org/bouncycastle/util/Strings;
.super Ljava/lang/Object;
.source "Strings.java"


# static fields
.field private static LINE_SEPARATOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 24
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/util/Strings$1;

    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings$1;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->LINE_SEPARATOR:Ljava/lang/String;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    .line 39
    :catch_e
    :try_start_e
    const-string v0, "%n"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->LINE_SEPARATOR:Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_19} :catch_1a

    goto :goto_1e

    .line 43
    :catch_1a
    const-string v0, "\n"

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->LINE_SEPARATOR:Ljava/lang/String;

    :goto_1e
    return-void
.end method

.method public static asCharArray([B)[C
    .registers 5

    .line 291
    array-length v0, p0

    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_4
    if-eq v2, v0, :cond_10

    .line 295
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_10
    return-object v1
.end method

.method public static fromByteArray([B)Ljava/lang/String;
    .registers 2

    .line 280
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->asCharArray([B)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static fromUTF8ByteArray([B)Ljava/lang/String;
    .registers 4

    .line 50
    array-length v0, p0

    new-array v0, v0, [C

    .line 51
    invoke-static {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/UTF8;->transcodeToUTF16([B[C)I

    move-result p0

    if-ltz p0, :cond_10

    .line 56
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, p0}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    .line 54
    :cond_10
    const-string p0, "Invalid UTF-8 input"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static toByteArray(Ljava/lang/String;)[B
    .registers 5

    .line 218
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_7
    if-eq v2, v0, :cond_13

    .line 222
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    .line 224
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_13
    return-object v1
.end method
