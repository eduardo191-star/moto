.class public abstract Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;
.super Ljava/lang/Object;
.source "Utf8Utils.java"


# static fields
.field private static final localBuffer:Ljava/lang/ThreadLocal;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 69
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils$1;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils$1;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->localBuffer:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private static throwBadUtf8(II)Ljava/lang/String;
    .registers 5

    .line 283
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad utf-8 byte "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/util/Hex;->u1(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " at offset "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/util/Hex;->u4(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static utf8BytesWithUtf16LengthToString([BII[I)Ljava/lang/String;
    .registers 15

    .line 193
    sget-object v0, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->localBuffer:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    if-eqz v1, :cond_d

    .line 194
    array-length v2, v1

    if-ge v2, p2, :cond_12

    .line 195
    :cond_d
    new-array v1, p2, [C

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_12
    const/4 v0, 0x0

    move v2, p1

    move v3, v0

    :goto_15
    if-lez p2, :cond_92

    .line 202
    aget-byte v4, p0, v2

    and-int/lit16 v5, v4, 0xff

    shr-int/lit8 v6, v5, 0x4

    const/16 v7, 0x80

    packed-switch v6, :pswitch_data_a2

    .line 259
    :pswitch_22
    invoke-static {v5, v2}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_27
    add-int/lit8 v5, v2, 0x1

    .line 236
    aget-byte v6, p0, v5

    and-int/lit16 v8, v6, 0xff

    and-int/lit16 v9, v6, 0xc0

    if-eq v9, v7, :cond_36

    .line 238
    invoke-static {v8, v5}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_36
    add-int/lit8 v5, v2, 0x2

    .line 240
    aget-byte v8, p0, v5

    and-int/lit16 v9, v8, 0xff

    and-int/lit16 v10, v8, 0xc0

    if-eq v10, v7, :cond_45

    .line 242
    invoke-static {v9, v5}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_45
    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0xc

    and-int/lit8 v6, v6, 0x3f

    shl-int/lit8 v6, v6, 0x6

    or-int/2addr v4, v6

    and-int/lit8 v6, v8, 0x3f

    or-int/2addr v4, v6

    const/16 v6, 0x800

    if-ge v4, v6, :cond_5a

    .line 251
    invoke-static {v9, v5}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5a
    int-to-char v4, v4

    add-int/lit8 v2, v2, 0x3

    goto :goto_8b

    :pswitch_5e
    add-int/lit8 v5, v2, 0x1

    .line 218
    aget-byte v6, p0, v5

    and-int/lit16 v8, v6, 0xff

    and-int/lit16 v9, v6, 0xc0

    if-eq v9, v7, :cond_6d

    .line 220
    invoke-static {v8, v5}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6d
    and-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v4, v6

    if-eqz v4, :cond_7d

    if-ge v4, v7, :cond_7d

    .line 228
    invoke-static {v8, v5}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7d
    int-to-char v4, v4

    add-int/lit8 v2, v2, 0x2

    goto :goto_8b

    :pswitch_81
    if-nez v5, :cond_88

    .line 210
    invoke-static {v5, v2}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_88
    int-to-char v4, v5

    add-int/lit8 v2, v2, 0x1

    .line 262
    :goto_8b
    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_15

    :cond_92
    if-eqz p3, :cond_9c

    .line 266
    array-length p0, p3

    if-lez p0, :cond_9c

    sub-int/2addr v2, p1

    .line 267
    aput v2, p3, v0

    .line 268
    aput v2, p3, v0

    .line 270
    :cond_9c
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v0, v3}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_81
        :pswitch_22
        :pswitch_22
        :pswitch_22
        :pswitch_22
        :pswitch_5e
        :pswitch_5e
        :pswitch_27
    .end packed-switch
.end method
