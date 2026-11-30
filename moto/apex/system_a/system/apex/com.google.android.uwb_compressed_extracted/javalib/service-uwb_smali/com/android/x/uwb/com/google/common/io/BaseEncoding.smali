.class public abstract Lcom/android/x/uwb/com/google/common/io/BaseEncoding;
.super Ljava/lang/Object;
.source "BaseEncoding.java"


# static fields
.field private static final BASE16:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

.field private static final BASE32:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

.field private static final BASE32_HEX:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

.field private static final BASE64:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

.field private static final BASE64_URL:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 333
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;

    const/16 v1, 0x3d

    .line 335
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "base64()"

    const-string v3, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-direct {v0, v2, v3, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V

    sput-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE64:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    .line 354
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;

    const-string v2, "base64Url()"

    const-string v3, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

    .line 356
    invoke-direct {v0, v2, v3, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V

    sput-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE64_URL:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    .line 376
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;

    const-string v2, "base32()"

    const-string v3, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"

    .line 377
    invoke-direct {v0, v2, v3, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V

    sput-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE32:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    .line 395
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;

    const-string v2, "base32Hex()"

    const-string v3, "0123456789ABCDEFGHIJKLMNOPQRSTUV"

    .line 396
    invoke-direct {v0, v2, v3, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V

    sput-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE32_HEX:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    .line 414
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;

    const-string v1, "base16()"

    const-string v2, "0123456789ABCDEF"

    invoke-direct {v0, v1, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE16:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;
    .registers 1

    .line 430
    sget-object v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->BASE16:Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    return-object v0
.end method

.method private static extract([BI)[B
    .registers 4

    .line 192
    array-length v0, p0

    if-ne p1, v0, :cond_4

    return-object p0

    .line 195
    :cond_4
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 196
    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method public final decode(Ljava/lang/CharSequence;)[B
    .registers 2

    .line 217
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decodeChecked(Ljava/lang/CharSequence;)[B

    move-result-object p0
    :try_end_4
    .catch Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 219
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method final decodeChecked(Ljava/lang/CharSequence;)[B
    .registers 3

    .line 232
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->trimTrailingPadding(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 233
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->maxDecodedSize(I)I

    move-result v0

    new-array v0, v0, [B

    .line 234
    invoke-virtual {p0, v0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decodeTo([BLjava/lang/CharSequence;)I

    move-result p0

    .line 235
    invoke-static {v0, p0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->extract([BI)[B

    move-result-object p0

    return-object p0
.end method

.method abstract decodeTo([BLjava/lang/CharSequence;)I
.end method

.method abstract maxDecodedSize(I)I
.end method

.method abstract trimTrailingPadding(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
.end method
