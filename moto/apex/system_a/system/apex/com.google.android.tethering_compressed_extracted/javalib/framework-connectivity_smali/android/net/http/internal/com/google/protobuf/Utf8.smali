.class final Landroid/net/http/internal/com/google/protobuf/Utf8;
.super Ljava/lang/Object;
.source "Utf8.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;,
        Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;,
        Landroid/net/http/internal/com/google/protobuf/Utf8$UnsafeProcessor;,
        Landroid/net/http/internal/com/google/protobuf/Utf8$SafeProcessor;,
        Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;
    }
.end annotation


# static fields
.field private static final blacklist ASCII_MASK_LONG:J = -0x7f7f7f7f7f7f7f80L

.field static final blacklist COMPLETE:I = 0x0

.field static final blacklist MALFORMED:I = -0x1

.field static final blacklist MAX_BYTES_PER_CHAR:I = 0x3

.field private static final blacklist UNSAFE_COUNT_ASCII_THRESHOLD:I = 0x10

.field private static final blacklist processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smestimateConsecutiveAscii(Ljava/nio/ByteBuffer;II)I
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->estimateConsecutiveAscii(Ljava/nio/ByteBuffer;II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smincompleteStateFor(I)I
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smincompleteStateFor(II)I
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smincompleteStateFor(III)I
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(III)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smincompleteStateFor(Ljava/nio/ByteBuffer;III)I
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(Ljava/nio/ByteBuffer;III)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smincompleteStateFor([BII)I
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor([BII)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 62
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Utf8$UnsafeProcessor;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Android;->isOnAndroidDevice()Z

    move-result v0

    if-nez v0, :cond_12

    .line 63
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/Utf8$UnsafeProcessor;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/Utf8$UnsafeProcessor;-><init>()V

    goto :goto_17

    .line 64
    :cond_12
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/Utf8$SafeProcessor;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/Utf8$SafeProcessor;-><init>()V

    :goto_17
    sput-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    .line 61
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 1935
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist decodeUtf8(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 4
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "index"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 308
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->decodeUtf8(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static blacklist decodeUtf8([BII)Ljava/lang/String;
    .registers 4
    .param p0, "bytes"    # [B
    .param p1, "index"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 318
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static blacklist encode(Ljava/lang/String;[BII)I
    .registers 5
    .param p0, "in"    # Ljava/lang/String;
    .param p1, "out"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 271
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->encodeUtf8(Ljava/lang/String;[BII)I

    move-result v0

    return v0
.end method

.method static blacklist encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p0, "in"    # Ljava/lang/String;
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 332
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 333
    return-void
.end method

.method static blacklist encodedLength(Ljava/lang/String;)I
    .registers 10
    .param p0, "string"    # Ljava/lang/String;

    .line 219
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 220
    .local v0, "utf16Length":I
    move v1, v0

    .line 221
    .local v1, "utf8Length":I
    const/4 v2, 0x0

    .line 224
    .local v2, "i":I
    :goto_6
    if-ge v2, v0, :cond_13

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x80

    if-ge v3, v4, :cond_13

    .line 225
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 229
    :cond_13
    :goto_13
    if-ge v2, v0, :cond_2b

    .line 230
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 231
    .local v3, "c":C
    const/16 v4, 0x800

    if-ge v3, v4, :cond_25

    .line 232
    rsub-int/lit8 v4, v3, 0x7f

    ushr-int/lit8 v4, v4, 0x1f

    add-int/2addr v1, v4

    .line 229
    .end local v3    # "c":C
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 234
    .restart local v3    # "c":C
    :cond_25
    invoke-static {p0, v2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLengthGeneral(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v1, v4

    .line 235
    nop

    .line 239
    .end local v3    # "c":C
    :cond_2b
    if-lt v1, v0, :cond_2e

    .line 244
    return v1

    .line 241
    :cond_2e
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UTF-8 length does not fit in int: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    int-to-long v5, v1

    const-wide v7, 0x100000000L

    add-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static blacklist encodedLengthGeneral(Ljava/lang/String;I)I
    .registers 8
    .param p0, "string"    # Ljava/lang/String;
    .param p1, "start"    # I

    .line 248
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 249
    .local v0, "utf16Length":I
    const/4 v1, 0x0

    .line 250
    .local v1, "utf8Length":I
    move v2, p1

    .local v2, "i":I
    :goto_6
    if-ge v2, v0, :cond_36

    .line 251
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 252
    .local v3, "c":C
    const/16 v4, 0x800

    if-ge v3, v4, :cond_16

    .line 253
    rsub-int/lit8 v4, v3, 0x7f

    ushr-int/lit8 v4, v4, 0x1f

    add-int/2addr v1, v4

    goto :goto_33

    .line 255
    :cond_16
    add-int/lit8 v1, v1, 0x2

    .line 257
    const v4, 0xd800

    if-gt v4, v3, :cond_33

    const v4, 0xdfff

    if-gt v3, v4, :cond_33

    .line 259
    invoke-static {p0, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    .line 260
    .local v4, "cp":I
    const/high16 v5, 0x10000

    if-lt v4, v5, :cond_2d

    .line 263
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    .line 261
    :cond_2d
    new-instance v5, Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;

    invoke-direct {v5, v2, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    throw v5

    .line 250
    .end local v3    # "c":C
    .end local v4    # "cp":I
    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 267
    .end local v2    # "i":I
    :cond_36
    return v1
.end method

.method private static blacklist estimateConsecutiveAscii(Ljava/nio/ByteBuffer;II)I
    .registers 9
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "index"    # I
    .param p2, "limit"    # I

    .line 347
    move v0, p1

    .line 348
    .local v0, "i":I
    add-int/lit8 v1, p2, -0x7

    .line 352
    .local v1, "lim":I
    :goto_3
    if-ge v0, v1, :cond_18

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v2

    const-wide v4, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_18

    add-int/lit8 v0, v0, 0x8

    goto :goto_3

    .line 353
    :cond_18
    sub-int v2, v0, p1

    return v2
.end method

.method private static blacklist incompleteStateFor(I)I
    .registers 2
    .param p0, "byte1"    # I

    .line 158
    const/16 v0, -0xc

    if-le p0, v0, :cond_6

    const/4 v0, -0x1

    goto :goto_7

    :cond_6
    move v0, p0

    :goto_7
    return v0
.end method

.method private static blacklist incompleteStateFor(II)I
    .registers 3
    .param p0, "byte1"    # I
    .param p1, "byte2"    # I

    .line 162
    const/16 v0, -0xc

    if-gt p0, v0, :cond_d

    const/16 v0, -0x41

    if-le p1, v0, :cond_9

    goto :goto_d

    :cond_9
    shl-int/lit8 v0, p1, 0x8

    xor-int/2addr v0, p0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, -0x1

    :goto_e
    return v0
.end method

.method private static blacklist incompleteStateFor(III)I
    .registers 5
    .param p0, "byte1"    # I
    .param p1, "byte2"    # I
    .param p2, "byte3"    # I

    .line 166
    const/16 v0, -0xc

    if-gt p0, v0, :cond_12

    const/16 v0, -0x41

    if-gt p1, v0, :cond_12

    if-le p2, v0, :cond_b

    goto :goto_12

    .line 168
    :cond_b
    shl-int/lit8 v0, p1, 0x8

    xor-int/2addr v0, p0

    shl-int/lit8 v1, p2, 0x10

    xor-int/2addr v0, v1

    goto :goto_13

    .line 167
    :cond_12
    :goto_12
    const/4 v0, -0x1

    .line 166
    :goto_13
    return v0
.end method

.method private static blacklist incompleteStateFor(Ljava/nio/ByteBuffer;III)I
    .registers 6
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "byte1"    # I
    .param p2, "index"    # I
    .param p3, "remaining"    # I

    .line 187
    packed-switch p3, :pswitch_data_26

    .line 195
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 193
    :pswitch_9
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    invoke-static {p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(III)I

    move-result v0

    return v0

    .line 191
    :pswitch_18
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(II)I

    move-result v0

    return v0

    .line 189
    :pswitch_21
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(I)I

    move-result v0

    return v0

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_21
        :pswitch_18
        :pswitch_9
    .end packed-switch
.end method

.method private static blacklist incompleteStateFor([BII)I
    .registers 6
    .param p0, "bytes"    # [B
    .param p1, "index"    # I
    .param p2, "limit"    # I

    .line 172
    add-int/lit8 v0, p1, -0x1

    aget-byte v0, p0, v0

    .line 173
    .local v0, "byte1":I
    sub-int v1, p2, p1

    packed-switch v1, :pswitch_data_26

    .line 181
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 179
    :pswitch_f
    aget-byte v1, p0, p1

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(III)I

    move-result v1

    return v1

    .line 177
    :pswitch_1a
    aget-byte v1, p0, p1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(II)I

    move-result v1

    return v1

    .line 175
    :pswitch_21
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->incompleteStateFor(I)I

    move-result v1

    return v1

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1a
        :pswitch_f
    .end packed-switch
.end method

.method static blacklist isValidUtf8(Ljava/nio/ByteBuffer;)Z
    .registers 4
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 285
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->isValidUtf8(Ljava/nio/ByteBuffer;II)Z

    move-result v0

    return v0
.end method

.method static blacklist isValidUtf8([B)Z
    .registers 4
    .param p0, "bytes"    # [B

    .line 125
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    const/4 v1, 0x0

    array-length v2, p0

    invoke-virtual {v0, p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->isValidUtf8([BII)Z

    move-result v0

    return v0
.end method

.method static blacklist isValidUtf8([BII)Z
    .registers 4
    .param p0, "bytes"    # [B
    .param p1, "index"    # I
    .param p2, "limit"    # I

    .line 137
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->isValidUtf8([BII)Z

    move-result v0

    return v0
.end method

.method static blacklist partialIsValidUtf8(ILjava/nio/ByteBuffer;II)I
    .registers 5
    .param p0, "state"    # I
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "limit"    # I

    .line 298
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(ILjava/nio/ByteBuffer;II)I

    move-result v0

    return v0
.end method

.method static blacklist partialIsValidUtf8(I[BII)I
    .registers 5
    .param p0, "state"    # I
    .param p1, "bytes"    # [B
    .param p2, "index"    # I
    .param p3, "limit"    # I

    .line 154
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Utf8;->processor:Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(I[BII)I

    move-result v0

    return v0
.end method
