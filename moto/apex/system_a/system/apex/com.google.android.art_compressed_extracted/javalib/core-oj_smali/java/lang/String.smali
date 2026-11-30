.class public final Ljava/lang/String;
.super Ljava/lang/Object;
.source "String.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;
.implements Ljava/lang/CharSequence;
.implements Ljava/lang/constant/Constable;
.implements Ljava/lang/constant/ConstantDesc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/String$CaseInsensitiveComparator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/CharSequence;",
        "Ljava/lang/constant/Constable;",
        "Ljava/lang/constant/ConstantDesc;"
    }
.end annotation


# static fields
.field public static final whitelist test-api CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist CODER_LATIN1:B = 0x0t

.field static final blacklist CODER_UTF16:B = 0x1t

.field static final blacklist COMPACT_STRINGS:Z = true

.field public static final blacklist EMPTY:Ljava/lang/String; = ""

.field private static final whitelist serialPersistentFields:[Ljava/io/ObjectStreamField;

.field private static final whitelist serialVersionUID:J = -0x5f0f5bc785c44cbeL


# instance fields
.field private final greylist count:I

.field private greylist-max-r hash:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 242
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/io/ObjectStreamField;

    sput-object v0, Ljava/lang/String;->serialPersistentFields:[Ljava/io/ObjectStreamField;

    .line 1932
    new-instance v0, Ljava/lang/String$CaseInsensitiveComparator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/String$CaseInsensitiveComparator;-><init>(Ljava/lang/String-IA;)V

    sput-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 3

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor greylist <init>(II[C)V
    .registers 6
    .param p1, "offset"    # I
    .param p2, "count"    # I
    .param p3, "value"    # [C
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 947
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "original"    # Ljava/lang/String;

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/StringBuffer;)V
    .registers 4
    .param p1, "buffer"    # Ljava/lang/StringBuffer;

    .line 890
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 895
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/StringBuilder;)V
    .registers 4
    .param p1, "builder"    # Ljava/lang/StringBuilder;

    .line 914
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 919
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([B)V
    .registers 4
    .param p1, "bytes"    # [B

    .line 872
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 877
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor blacklist <init>([BB)V
    .registers 5
    .param p1, "value"    # [B
    .param p2, "coder"    # B

    .line 4836
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4840
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BI)V
    .registers 5
    .param p1, "ascii"    # [B
    .param p2, "hibyte"    # I
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.1"
    .end annotation

    .line 485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 490
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BII)V
    .registers 6
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 852
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BIII)V
    .registers 7
    .param p1, "ascii"    # [B
    .param p2, "hibyte"    # I
    .param p3, "offset"    # I
    .param p4, "count"    # I
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.1"
    .end annotation

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 450
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BIILjava/lang/String;)V
    .registers 7
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "charsetName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 543
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 554
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BIILjava/nio/charset/Charset;)V
    .registers 7
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "charset"    # Ljava/nio/charset/Charset;

    .line 588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 752
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BLjava/lang/String;)V
    .registers 5
    .param p1, "bytes"    # [B
    .param p2, "charsetName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 780
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 785
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([BLjava/nio/charset/Charset;)V
    .registers 5
    .param p1, "bytes"    # [B
    .param p2, "charset"    # Ljava/nio/charset/Charset;

    .line 809
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 814
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([C)V
    .registers 4
    .param p1, "value"    # [C

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([CII)V
    .registers 6
    .param p1, "value"    # [C
    .param p2, "offset"    # I
    .param p3, "count"    # I

    .line 321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 331
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>([III)V
    .registers 6
    .param p1, "codePoints"    # [I
    .param p2, "offset"    # I
    .param p3, "count"    # I

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 383
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use StringFactory instead."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist checkBoundsBeginEnd(III)V
    .registers 6
    .param p0, "begin"    # I
    .param p1, "end"    # I
    .param p2, "length"    # I

    .line 4929
    if-ltz p0, :cond_7

    if-gt p0, p1, :cond_7

    if-gt p1, p2, :cond_7

    .line 4933
    return-void

    .line 4930
    :cond_7
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "begin "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", end "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist checkBoundsOffCount(III)V
    .registers 6
    .param p0, "offset"    # I
    .param p1, "count"    # I
    .param p2, "length"    # I

    .line 4890
    if-ltz p0, :cond_9

    if-ltz p1, :cond_9

    sub-int v0, p2, p1

    if-gt p0, v0, :cond_9

    .line 4894
    return-void

    .line 4891
    :cond_9
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "offset "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", count "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist checkIndex(II)V
    .registers 5
    .param p0, "index"    # I
    .param p1, "length"    # I

    .line 4864
    if-ltz p0, :cond_5

    if-ge p0, p1, :cond_5

    .line 4868
    return-void

    .line 4865
    :cond_5
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist checkOffset(II)V
    .registers 5
    .param p0, "offset"    # I
    .param p1, "length"    # I

    .line 4875
    if-ltz p0, :cond_5

    if-gt p0, p1, :cond_5

    .line 4879
    return-void

    .line 4876
    :cond_5
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "offset "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api copyValueOf([C)Ljava/lang/String;
    .registers 2
    .param p0, "data"    # [C

    .line 4589
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static whitelist test-api copyValueOf([CII)Ljava/lang/String;
    .registers 4
    .param p0, "data"    # [C
    .param p1, "offset"    # I
    .param p2, "count"    # I

    .line 4578
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, p1, p2}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private static blacklist decodeWithDecoder(Ljava/nio/charset/CharsetDecoder;[C[BII)I
    .registers 9
    .param p0, "cd"    # Ljava/nio/charset/CharsetDecoder;
    .param p1, "dst"    # [C
    .param p2, "src"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1036
    invoke-static {p2, p3, p4}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1037
    .local v0, "bb":Ljava/nio/ByteBuffer;
    const/4 v1, 0x0

    array-length v2, p1

    invoke-static {p1, v1, v2}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    move-result-object v1

    .line 1038
    .local v1, "cb":Ljava/nio/CharBuffer;
    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v2

    .line 1039
    .local v2, "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v3

    if-nez v3, :cond_18

    .line 1040
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 1041
    :cond_18
    invoke-virtual {p0, v1}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v2

    .line 1042
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v3

    if-nez v3, :cond_25

    .line 1043
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 1044
    :cond_25
    invoke-virtual {v1}, Ljava/nio/CharBuffer;->position()I

    move-result v3

    return v3
.end method

.method private native blacklist doRepeat(I)Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native greylist-max-o doReplace(CC)Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private static blacklist encodeWithEncoder(Ljava/nio/charset/Charset;Ljava/lang/String;Z)[B
    .registers 14
    .param p0, "cs"    # Ljava/nio/charset/Charset;
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "doReplace"    # Z

    .line 1157
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v2

    .line 1158
    .local v2, "ce":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    .line 1159
    .local v3, "len":I
    invoke-virtual {v2}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/String;->scale(IF)I

    move-result v4

    .line 1161
    .local v4, "en":I
    new-array v5, v4, [B

    .line 1162
    .local v5, "ba":[B
    if-nez v3, :cond_17

    .line 1163
    return-object v5

    .line 1165
    :cond_17
    if-eqz p2, :cond_24

    .line 1166
    sget-object v6, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v2, v6}, Ljava/nio/charset/CharsetEncoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    .line 1167
    invoke-virtual {v6, v7}, Ljava/nio/charset/CharsetEncoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    .line 1169
    :cond_24
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    .line 1170
    .local v6, "ca":[C
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 1171
    .local v7, "bb":Ljava/nio/ByteBuffer;
    invoke-static {v6, v1, v3}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    move-result-object v8

    .line 1173
    .local v8, "cb":Ljava/nio/CharBuffer;
    :try_start_30
    invoke-virtual {v2, v8, v7, v0}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v9

    .line 1174
    .local v9, "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v9}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v10

    if-nez v10, :cond_40

    .line 1175
    invoke-virtual {v9}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_40

    .line 1179
    .end local v9    # "cr":Ljava/nio/charset/CoderResult;
    :catch_3e
    move-exception v0

    goto :goto_63

    .line 1176
    .restart local v9    # "cr":Ljava/nio/charset/CoderResult;
    :cond_40
    :goto_40
    invoke-virtual {v2, v7}, Ljava/nio/charset/CharsetEncoder;->flush(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v10

    .line 1177
    .end local v9    # "cr":Ljava/nio/charset/CoderResult;
    .local v10, "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v10}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v9

    if-nez v9, :cond_4d

    .line 1178
    invoke-virtual {v10}, Ljava/nio/charset/CoderResult;->throwException()V
    :try_end_4d
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_30 .. :try_end_4d} :catch_3e

    .line 1185
    .end local v10    # "cr":Ljava/nio/charset/CoderResult;
    :cond_4d
    nop

    .line 1186
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v10

    if-nez v10, :cond_5d

    goto :goto_5e

    :cond_5d
    move v0, v1

    :goto_5e
    invoke-static {v5, v9, v0}, Ljava/lang/String;->safeTrim([BIZ)[B

    move-result-object v0

    return-object v0

    .line 1179
    :goto_63
    nop

    .line 1180
    .local v0, "x":Ljava/nio/charset/CharacterCodingException;
    if-nez p2, :cond_6c

    .line 1181
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1183
    :cond_6c
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private native greylist-max-o fastSubstring(II)Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist fillBytesLatin1([BI)V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist fillBytesUTF16([BI)V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static varargs whitelist test-api format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3
    .param p0, "format"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 4448
    new-instance v0, Ljava/util/Formatter;

    invoke-direct {v0}, Ljava/util/Formatter;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4
    .param p0, "l"    # Ljava/util/Locale;
    .param p1, "format"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 4489
    new-instance v0, Ljava/util/Formatter;

    invoke-direct {v0, p0}, Ljava/util/Formatter;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v0, p1, p2}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static blacklist getBytesNoRepl(Ljava/lang/String;Ljava/nio/charset/Charset;)[B
    .registers 5
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1052
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/String;->getBytesNoRepl1(Ljava/lang/String;Ljava/nio/charset/Charset;)[B

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 1053
    :catch_5
    move-exception v0

    .line 1055
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 1056
    .local v1, "cause":Ljava/lang/Throwable;
    instance-of v2, v1, Ljava/nio/charset/UnmappableCharacterException;

    if-eqz v2, :cond_12

    .line 1057
    move-object v2, v1

    check-cast v2, Ljava/nio/charset/UnmappableCharacterException;

    throw v2

    .line 1059
    :cond_12
    move-object v2, v1

    check-cast v2, Ljava/nio/charset/CharacterCodingException;

    throw v2
.end method

.method private static blacklist getBytesNoRepl1(Ljava/lang/String;Ljava/nio/charset/Charset;)[B
    .registers 3
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "cs"    # Ljava/nio/charset/Charset;

    .line 1092
    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Ljava/lang/String;->encodeWithEncoder(Ljava/nio/charset/Charset;Ljava/lang/String;Z)[B

    move-result-object v0

    return-object v0
.end method

.method private static greylist-max-o indexOf(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 14
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "fromIndex"    # I

    .line 2593
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 2594
    .local v1, "sourceLength":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 2595
    .local v2, "targetLength":I
    if-lt p2, v1, :cond_f

    .line 2596
    if-nez v2, :cond_e

    move v0, v1

    :cond_e
    return v0

    .line 2598
    :cond_f
    if-gez p2, :cond_12

    .line 2599
    const/4 p2, 0x0

    .line 2601
    :cond_12
    if-nez v2, :cond_15

    .line 2602
    return p2

    .line 2605
    :cond_15
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 2606
    .local v3, "first":C
    sub-int v4, v1, v2

    .line 2608
    .local v4, "max":I
    move v5, p2

    .local v5, "i":I
    :goto_1d
    if-gt v5, v4, :cond_53

    .line 2610
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    nop

    if-eq v6, v3, :cond_31

    .line 2611
    :goto_26
    add-int/lit8 v5, v5, 0x1

    if-gt v5, v4, :cond_31

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v6, v3, :cond_31

    goto :goto_26

    .line 2615
    :cond_31
    if-gt v5, v4, :cond_50

    .line 2616
    add-int/lit8 v6, v5, 0x1

    .line 2617
    .local v6, "j":I
    add-int v7, v6, v2

    add-int/lit8 v7, v7, -0x1

    .line 2618
    .local v7, "end":I
    const/4 v8, 0x1

    .local v8, "k":I
    :goto_3a
    nop

    nop

    if-ge v6, v7, :cond_4d

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 2619
    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v9, v10, :cond_4d

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    .line 2621
    .end local v8    # "k":I
    :cond_4d
    if-ne v6, v7, :cond_50

    .line 2623
    return v5

    .line 2608
    .end local v6    # "j":I
    .end local v7    # "end":I
    :cond_50
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_53
    nop

    .line 2627
    .end local v5    # "i":I
    return v0
.end method

.method static blacklist indexOf([BBILjava/lang/String;I)I
    .registers 8
    .param p0, "src"    # [B
    .param p1, "srcCoder"    # B
    .param p2, "srcCount"    # I
    .param p3, "tgtStr"    # Ljava/lang/String;
    .param p4, "fromIndex"    # I

    .line 2645
    const/4 v0, -0x1

    invoke-virtual {p3}, Ljava/lang/String;->coder()B

    move-result v1

    .line 2646
    .local v1, "tgtCoder":B
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    .line 2648
    .local v2, "tgtCount":I
    if-lt p4, p2, :cond_f

    .line 2649
    if-nez v2, :cond_e

    move v0, p2

    :cond_e
    return v0

    .line 2651
    :cond_f
    if-gez p4, :cond_12

    .line 2652
    const/4 p4, 0x0

    .line 2654
    :cond_12
    if-nez v2, :cond_15

    .line 2655
    return p4

    .line 2657
    :cond_15
    if-le v2, p2, :cond_18

    .line 2658
    return v0

    .line 2660
    :cond_18
    if-ne p1, v1, :cond_26

    .line 2661
    if-nez p1, :cond_21

    .line 2665
    invoke-static {p0, p2, p3, v2, p4}, Ljava/lang/StringLatin1;->indexOf([BILjava/lang/String;II)I

    move-result v0

    goto :goto_25

    .line 2666
    :cond_21
    invoke-static {p0, p2, p3, v2, p4}, Ljava/lang/StringUTF16;->indexOf([BILjava/lang/String;II)I

    move-result v0

    .line 2661
    :goto_25
    return v0

    .line 2668
    :cond_26
    if-nez p1, :cond_2d

    .line 2671
    invoke-static {p0, p2, p3, v2, p4}, Ljava/lang/StringLatin1;->indexOfUTF16([BILjava/lang/String;II)I

    move-result v0

    return v0

    .line 2675
    :cond_2d
    invoke-static {p0, p2, p3, v2, p4}, Ljava/lang/StringUTF16;->indexOfLatin1([BILjava/lang/String;II)I

    move-result v0

    return v0
.end method

.method private blacklist indexOfNonWhitespace()I
    .registers 2

    .line 4016
    invoke-static {p0}, Ljava/lang/StringUTF16;->indexOfNonWhitespace(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private greylist-max-o indexOfSupplementary(II)I
    .registers 8
    .param p1, "ch"    # I
    .param p2, "fromIndex"    # I

    .line 2411
    invoke-static {p1}, Ljava/lang/Character;->isValidCodePoint(I)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 2412
    invoke-static {p1}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v0

    .line 2413
    .local v0, "hi":C
    invoke-static {p1}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v1

    .line 2414
    .local v1, "lo":C
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 2415
    .local v2, "max":I
    move v3, p2

    .local v3, "i":I
    :goto_15
    if-ge v3, v2, :cond_29

    .line 2416
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v0, :cond_26

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v1, :cond_26

    .line 2417
    return v3

    .line 2415
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 2421
    .end local v0    # "hi":C
    .end local v1    # "lo":C
    .end local v2    # "max":I
    .end local v3    # "i":I
    :cond_29
    const/4 v0, -0x1

    return v0
.end method

.method public static whitelist test-api join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    .registers 5
    .param p0, "delimiter"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 3560
    .local p1, "elements":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3561
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3562
    new-instance v0, Ljava/util/StringJoiner;

    invoke-direct {v0, p0}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 3563
    .local v0, "joiner":Ljava/util/StringJoiner;
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 3564
    .local v2, "cs":Ljava/lang/CharSequence;
    invoke-virtual {v0, v2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 3565
    .end local v2    # "cs":Ljava/lang/CharSequence;
    goto :goto_f

    .line 3566
    :cond_1f
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static varargs whitelist test-api join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 6
    .param p0, "delimiter"    # Ljava/lang/CharSequence;
    .param p1, "elements"    # [Ljava/lang/CharSequence;

    .line 3514
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3515
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3517
    new-instance v0, Ljava/util/StringJoiner;

    invoke-direct {v0, p0}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 3518
    .local v0, "joiner":Ljava/util/StringJoiner;
    array-length v1, p1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_17

    aget-object v3, p1, v2

    .line 3519
    .local v3, "cs":Ljava/lang/CharSequence;
    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 3518
    .end local v3    # "cs":Ljava/lang/CharSequence;
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 3521
    :cond_17
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static synthetic blacklist lambda$indent$0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "spaces"    # Ljava/lang/String;
    .param p1, "s"    # Ljava/lang/String;

    .line 4001
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$indent$1(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 4003
    invoke-static {p0}, Ljava/lang/String$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$indent$2(ILjava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "n"    # I
    .param p1, "s"    # Ljava/lang/String;

    .line 4005
    neg-int v0, p0

    invoke-direct {p1}, Ljava/lang/String;->indexOfNonWhitespace()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$stripIndent$3(ILjava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "outdent"    # I
    .param p1, "line"    # Ljava/lang/String;

    .line 4129
    invoke-direct {p1}, Ljava/lang/String;->indexOfNonWhitespace()I

    move-result v0

    .line 4130
    .local v0, "firstNonWhitespace":I
    invoke-direct {p1}, Ljava/lang/String;->lastIndexOfNonWhitespace()I

    move-result v1

    .line 4131
    .local v1, "lastNonWhitespace":I
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 4132
    .local v2, "incidentalWhitespace":I
    if-le v0, v1, :cond_11

    .line 4133
    const-string v3, ""

    goto :goto_15

    :cond_11
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 4132
    :goto_15
    return-object v3
.end method

.method private static greylist-max-o lastIndexOf(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 16
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "fromIndex"    # I

    .line 2737
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 2738
    .local v1, "sourceLength":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 2739
    .local v2, "targetLength":I
    sub-int v3, v1, v2

    .line 2740
    .local v3, "rightIndex":I
    if-gez p2, :cond_e

    .line 2741
    return v0

    .line 2743
    :cond_e
    if-le p2, v3, :cond_11

    .line 2744
    move p2, v3

    .line 2747
    :cond_11
    if-nez v2, :cond_14

    .line 2748
    return p2

    .line 2751
    :cond_14
    add-int/lit8 v4, v2, -0x1

    .line 2752
    .local v4, "strLastIndex":I
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 2753
    .local v5, "strLastChar":C
    add-int/lit8 v6, v2, -0x1

    .line 2754
    .local v6, "min":I
    add-int v7, v6, p2

    .line 2758
    .local v7, "i":I
    :goto_1e
    if-lt v7, v6, :cond_28

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v8, v5, :cond_28

    .line 2759
    add-int/2addr v7, v0

    goto :goto_1e

    .line 2761
    :cond_28
    if-ge v7, v6, :cond_2b

    .line 2762
    return v0

    .line 2764
    :cond_2b
    add-int/lit8 v8, v7, -0x1

    .line 2765
    .local v8, "j":I
    add-int/lit8 v9, v2, -0x1

    sub-int v9, v8, v9

    .line 2766
    .local v9, "start":I
    add-int/lit8 v10, v4, -0x1

    .line 2768
    .local v10, "k":I
    :goto_33
    if-le v8, v9, :cond_48

    .line 2769
    add-int/lit8 v11, v8, -0x1

    .end local v8    # "j":I
    .local v11, "j":I
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 v12, v10, -0x1

    .end local v10    # "k":I
    .local v12, "k":I
    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v8, v10, :cond_45

    .line 2770
    add-int/2addr v7, v0

    .line 2771
    goto :goto_1e

    .line 2769
    :cond_45
    move v8, v11

    move v10, v12

    goto :goto_33

    .line 2774
    .end local v11    # "j":I
    .end local v12    # "k":I
    .restart local v8    # "j":I
    .restart local v10    # "k":I
    :cond_48
    add-int/lit8 v0, v9, 0x1

    return v0
.end method

.method static blacklist lastIndexOf([BBILjava/lang/String;I)I
    .registers 9
    .param p0, "src"    # [B
    .param p1, "srcCoder"    # B
    .param p2, "srcCount"    # I
    .param p3, "tgtStr"    # Ljava/lang/String;
    .param p4, "fromIndex"    # I

    .line 2793
    invoke-virtual {p3}, Ljava/lang/String;->coder()B

    move-result v0

    .line 2794
    .local v0, "tgtCoder":B
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    .line 2799
    .local v1, "tgtCount":I
    sub-int v2, p2, v1

    .line 2800
    .local v2, "rightIndex":I
    if-le p4, v2, :cond_d

    .line 2801
    move p4, v2

    .line 2803
    :cond_d
    if-gez p4, :cond_11

    .line 2804
    const/4 v3, -0x1

    return v3

    .line 2807
    :cond_11
    if-nez v1, :cond_14

    .line 2808
    return p4

    .line 2810
    :cond_14
    if-ne p1, v0, :cond_22

    .line 2811
    if-nez p1, :cond_1d

    .line 2815
    invoke-static {p0, p2, p3, v1, p4}, Ljava/lang/StringLatin1;->lastIndexOf([BILjava/lang/String;II)I

    move-result v3

    goto :goto_21

    .line 2816
    :cond_1d
    invoke-static {p0, p2, p3, v1, p4}, Ljava/lang/StringUTF16;->lastIndexOf([BILjava/lang/String;II)I

    move-result v3

    .line 2811
    :goto_21
    return v3

    .line 2818
    :cond_22
    if-nez p1, :cond_29

    .line 2821
    invoke-static {p0, p2, p3, v1, p4}, Ljava/lang/StringLatin1;->lastIndexOfUTF16([BILjava/lang/String;II)I

    move-result v3

    return v3

    .line 2825
    :cond_29
    invoke-static {p0, p2, p3, v1, p4}, Ljava/lang/StringUTF16;->lastIndexOfLatin1([BILjava/lang/String;II)I

    move-result v3

    return v3
.end method

.method static greylist-max-r lastIndexOf([CII[CIII)I
    .registers 19
    .param p0, "source"    # [C
    .param p1, "sourceOffset"    # I
    .param p2, "sourceCount"    # I
    .param p3, "target"    # [C
    .param p4, "targetOffset"    # I
    .param p5, "targetCount"    # I
    .param p6, "fromIndex"    # I

    .line 2848
    move/from16 v0, p6

    const/4 v1, -0x1

    sub-int v2, p2, p5

    .line 2849
    .local v2, "rightIndex":I
    if-gez v0, :cond_8

    .line 2850
    return v1

    .line 2852
    :cond_8
    if-le v0, v2, :cond_b

    .line 2853
    move v0, v2

    .line 2856
    .end local p6    # "fromIndex":I
    .local v0, "fromIndex":I
    :cond_b
    if-nez p5, :cond_e

    .line 2857
    return v0

    .line 2860
    :cond_e
    add-int v3, p4, p5

    add-int/lit8 v3, v3, -0x1

    .line 2861
    .local v3, "strLastIndex":I
    aget-char v4, p3, v3

    .line 2862
    .local v4, "strLastChar":C
    add-int v5, p1, p5

    add-int/lit8 v5, v5, -0x1

    .line 2863
    .local v5, "min":I
    add-int v6, v5, v0

    .line 2867
    .local v6, "i":I
    :goto_1a
    if-lt v6, v5, :cond_22

    aget-char v7, p0, v6

    if-eq v7, v4, :cond_22

    .line 2868
    add-int/2addr v6, v1

    goto :goto_1a

    .line 2870
    :cond_22
    if-ge v6, v5, :cond_25

    .line 2871
    return v1

    .line 2873
    :cond_25
    add-int/lit8 v7, v6, -0x1

    .line 2874
    .local v7, "j":I
    add-int/lit8 v8, p5, -0x1

    sub-int v8, v7, v8

    .line 2875
    .local v8, "start":I
    add-int/lit8 v9, v3, -0x1

    .line 2877
    .local v9, "k":I
    :goto_2d
    if-le v7, v8, :cond_3e

    .line 2878
    add-int/lit8 v10, v7, -0x1

    .end local v7    # "j":I
    .local v10, "j":I
    aget-char v7, p0, v7

    add-int/lit8 v11, v9, -0x1

    .end local v9    # "k":I
    .local v11, "k":I
    aget-char v9, p3, v9

    if-eq v7, v9, :cond_3b

    .line 2879
    add-int/2addr v6, v1

    .line 2880
    goto :goto_1a

    .line 2878
    :cond_3b
    move v7, v10

    move v9, v11

    goto :goto_2d

    .line 2883
    .end local v10    # "j":I
    .end local v11    # "k":I
    .restart local v7    # "j":I
    .restart local v9    # "k":I
    :cond_3e
    sub-int v1, v8, p1

    add-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private blacklist lastIndexOfNonWhitespace()I
    .registers 2

    .line 4026
    invoke-static {p0}, Ljava/lang/StringUTF16;->lastIndexOfNonWhitespace(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private greylist-max-o lastIndexOfSupplementary(II)I
    .registers 8
    .param p1, "ch"    # I
    .param p2, "fromIndex"    # I

    .line 2511
    const/4 v0, -0x1

    invoke-static {p1}, Ljava/lang/Character;->isValidCodePoint(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 2512
    invoke-static {p1}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v1

    .line 2513
    .local v1, "hi":C
    invoke-static {p1}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v2

    .line 2514
    .local v2, "lo":C
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2515
    .local v3, "i":I
    :goto_19
    if-ltz v3, :cond_2c

    .line 2516
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v1, :cond_2a

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_2a

    .line 2517
    return v3

    .line 2515
    :cond_2a
    add-int/2addr v3, v0

    goto :goto_19

    .line 2521
    .end local v1    # "hi":C
    .end local v2    # "lo":C
    .end local v3    # "i":I
    :cond_2c
    return v0
.end method

.method static blacklist newStringNoRepl([BLjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 5
    .param p0, "src"    # [B
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 954
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/String;->newStringNoRepl1([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 955
    :catch_5
    move-exception v0

    .line 957
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 958
    .local v1, "cause":Ljava/lang/Throwable;
    instance-of v2, v1, Ljava/nio/charset/MalformedInputException;

    if-eqz v2, :cond_12

    move-object v2, v1

    check-cast v2, Ljava/nio/charset/MalformedInputException;

    .line 959
    .local v2, "mie":Ljava/nio/charset/MalformedInputException;
    throw v2

    .line 961
    .end local v2    # "mie":Ljava/nio/charset/MalformedInputException;
    :cond_12
    move-object v2, v1

    check-cast v2, Ljava/nio/charset/CharacterCodingException;

    throw v2
.end method

.method private static blacklist newStringNoRepl1([BLjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 9
    .param p0, "src"    # [B
    .param p1, "cs"    # Ljava/nio/charset/Charset;

    .line 967
    const/4 v0, 0x0

    array-length v1, p0

    .line 968
    .local v1, "len":I
    if-nez v1, :cond_7

    .line 969
    const-string v0, ""

    return-object v0

    .line 993
    :cond_7
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v2

    .line 1005
    .local v2, "cd":Ljava/nio/charset/CharsetDecoder;
    invoke-virtual {v2}, Ljava/nio/charset/CharsetDecoder;->maxCharsPerByte()F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/String;->scale(IF)I

    move-result v3

    .line 1006
    .local v3, "en":I
    new-array v4, v3, [C

    .line 1016
    .local v4, "ca":[C
    :try_start_15
    array-length v5, p0

    invoke-static {v2, v4, p0, v0, v5}, Ljava/lang/String;->decodeWithDecoder(Ljava/nio/charset/CharsetDecoder;[C[BII)I

    move-result v5
    :try_end_1a
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_15 .. :try_end_1a} :catch_21

    .line 1020
    .local v5, "caLen":I
    nop

    .line 1031
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v0, v5}, Ljava/lang/String;-><init>([CII)V

    return-object v6

    .line 1017
    .end local v5    # "caLen":I
    :catch_21
    move-exception v0

    .line 1019
    .local v0, "x":Ljava/nio/charset/CharacterCodingException;
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v5
.end method

.method private greylist-max-o nonSyncContentEquals(Ljava/lang/AbstractStringBuilder;)Z
    .registers 8
    .param p1, "sb"    # Ljava/lang/AbstractStringBuilder;

    .line 1732
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 1733
    .local v2, "len":I
    invoke-virtual {p1}, Ljava/lang/AbstractStringBuilder;->length()I

    move-result v3

    if-eq v2, v3, :cond_d

    .line 1734
    return v1

    .line 1754
    :cond_d
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_e
    if-ge v3, v2, :cond_1d

    .line 1755
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {p1, v3}, Ljava/lang/AbstractStringBuilder;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_1b

    .line 1756
    return v1

    .line 1754
    :cond_1b
    add-int/2addr v3, v0

    goto :goto_e

    :cond_1d
    nop

    .line 1760
    .end local v3    # "i":I
    return v0
.end method

.method private static blacklist outdent(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 4141
    .local p0, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const v0, 0x7fffffff

    .line 4142
    .local v0, "outdent":I
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 4143
    .local v2, "line":Ljava/lang/String;
    invoke-direct {v2}, Ljava/lang/String;->indexOfNonWhitespace()I

    move-result v3

    .line 4144
    .local v3, "leadingWhitespace":I
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v3, v4, :cond_21

    .line 4145
    invoke-static {v0, v3}, Ljava/lang/Integer;->min(II)I

    move-result v0

    .line 4147
    .end local v2    # "line":Ljava/lang/String;
    .end local v3    # "leadingWhitespace":I
    :cond_21
    goto :goto_7

    .line 4148
    :cond_22
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 4149
    .local v1, "lastLine":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/String$$ExternalSyntheticBackport1;->m(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 4150
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Integer;->min(II)I

    move-result v0

    .line 4152
    :cond_3c
    return v0
.end method

.method private static blacklist safeTrim([BIZ)[B
    .registers 4
    .param p0, "ba"    # [B
    .param p1, "len"    # I
    .param p2, "isTrusted"    # Z

    .line 1192
    array-length v0, p0

    if-ne p1, v0, :cond_c

    if-nez p2, :cond_b

    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-nez v0, :cond_c

    .line 1193
    :cond_b
    return-object p0

    .line 1195
    :cond_c
    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist scale(IF)I
    .registers 6
    .param p0, "len"    # I
    .param p1, "expansionFactor"    # F

    .line 1098
    int-to-double v0, p0

    float-to-double v2, p1

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public static whitelist test-api valueOf(C)Ljava/lang/String;
    .registers 5
    .param p0, "c"    # C

    .line 4621
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/4 v3, 0x0

    aput-char p0, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/StringFactory;->newStringFromChars(II[C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api valueOf(D)Ljava/lang/String;
    .registers 3
    .param p0, "d"    # D

    .line 4678
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api valueOf(F)Ljava/lang/String;
    .registers 2
    .param p0, "f"    # F

    .line 4664
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api valueOf(I)Ljava/lang/String;
    .registers 2
    .param p0, "i"    # I

    .line 4636
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api valueOf(J)Ljava/lang/String;
    .registers 3
    .param p0, "l"    # J

    .line 4650
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api valueOf(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "obj"    # Ljava/lang/Object;

    .line 4523
    if-nez p0, :cond_5

    const-string v0, "null"

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method public static whitelist test-api valueOf(Z)Ljava/lang/String;
    .registers 2
    .param p0, "b"    # Z

    .line 4601
    if-eqz p0, :cond_5

    const-string v0, "true"

    goto :goto_7

    :cond_5
    const-string v0, "false"

    :goto_7
    return-object v0
.end method

.method public static whitelist test-api valueOf([C)Ljava/lang/String;
    .registers 2
    .param p0, "data"    # [C

    .line 4537
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static whitelist test-api valueOf([CII)Ljava/lang/String;
    .registers 4
    .param p0, "data"    # [C
    .param p1, "offset"    # I
    .param p2, "count"    # I

    .line 4561
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, p1, p2}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method static blacklist valueOfCodePoint(I)Ljava/lang/String;
    .registers 4
    .param p0, "codePoint"    # I

    .line 4908
    const/4 v0, 0x1

    invoke-static {p0}, Ljava/lang/StringLatin1;->canEncode(I)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 4909
    new-instance v0, Ljava/lang/String;

    int-to-char v1, p0

    invoke-static {v1}, Ljava/lang/StringLatin1;->toBytes(C)[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BB)V

    return-object v0

    .line 4910
    :cond_13
    invoke-static {p0}, Ljava/lang/Character;->isBmpCodePoint(I)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 4911
    new-instance v1, Ljava/lang/String;

    int-to-char v2, p0

    invoke-static {v2}, Ljava/lang/StringUTF16;->toBytes(C)[B

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/String;-><init>([BB)V

    return-object v1

    .line 4912
    :cond_24
    invoke-static {p0}, Ljava/lang/Character;->isSupplementaryCodePoint(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 4913
    new-instance v1, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/StringUTF16;->toBytesSupplementary(I)[B

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/String;-><init>([BB)V

    return-object v1

    .line 4916
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not a valid Unicode code point: 0x%X"

    .line 4917
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public native whitelist test-api charAt(I)C
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api chars()Ljava/util/stream/IntStream;
    .registers 3

    .line 4355
    new-instance v0, Ljava/lang/StringUTF16$CharsSpliteratorForString;

    const/16 v1, 0x400

    invoke-direct {v0, p0, v1}, Ljava/lang/StringUTF16$CharsSpliteratorForString;-><init>(Ljava/lang/String;I)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/stream/StreamSupport;->intStream(Ljava/util/Spliterator$OfInt;Z)Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api codePointAt(I)I
    .registers 3
    .param p1, "index"    # I

    .line 1308
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/String;->checkIndex(II)V

    .line 1309
    invoke-static {p0, p1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    return v0
.end method

.method public whitelist test-api codePointBefore(I)I
    .registers 4
    .param p1, "index"    # I

    .line 1335
    add-int/lit8 v0, p1, -0x1

    .line 1336
    .local v0, "i":I
    if-ltz v0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_f

    .line 1346
    invoke-static {p0, p1}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v1

    return v1

    .line 1337
    :cond_f
    new-instance v1, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {v1, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw v1
.end method

.method public whitelist test-api codePointCount(II)I
    .registers 4
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 1371
    if-ltz p1, :cond_f

    if-gt p1, p2, :cond_f

    .line 1372
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_f

    .line 1382
    invoke-static {p0, p1, p2}, Ljava/lang/Character;->codePointCount(Ljava/lang/CharSequence;II)I

    move-result v0

    return v0

    .line 1373
    :cond_f
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public whitelist test-api codePoints()Ljava/util/stream/IntStream;
    .registers 3

    .line 4380
    new-instance v0, Ljava/lang/StringUTF16$CodePointsSpliteratorForString;

    const/16 v1, 0x400

    invoke-direct {v0, p0, v1}, Ljava/lang/StringUTF16$CodePointsSpliteratorForString;-><init>(Ljava/lang/String;I)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/stream/StreamSupport;->intStream(Ljava/util/Spliterator$OfInt;Z)Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method blacklist coder()B
    .registers 2

    .line 4856
    iget v0, p0, Ljava/lang/String;->count:I

    and-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    return v0
.end method

.method public bridge synthetic whitelist test-api compareTo(Ljava/lang/Object;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation

    .line 143
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public native whitelist test-api compareTo(Ljava/lang/String;)I
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api compareToIgnoreCase(Ljava/lang/String;)I
    .registers 3
    .param p1, "str"    # Ljava/lang/String;

    .line 1998
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-interface {v0, p0, p1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public native whitelist test-api concat(Ljava/lang/String;)Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api contains(Ljava/lang/CharSequence;)Z
    .registers 3
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 3143
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public whitelist test-api contentEquals(Ljava/lang/CharSequence;)Z
    .registers 8
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .line 1784
    const/4 v0, 0x1

    const/4 v1, 0x0

    instance-of v2, p1, Ljava/lang/AbstractStringBuilder;

    if-eqz v2, :cond_1f

    .line 1785
    instance-of v0, p1, Ljava/lang/StringBuffer;

    if-eqz v0, :cond_17

    .line 1786
    monitor-enter p1

    .line 1787
    :try_start_b
    move-object v0, p1

    check-cast v0, Ljava/lang/AbstractStringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/String;->nonSyncContentEquals(Ljava/lang/AbstractStringBuilder;)Z

    move-result v0

    monitor-exit p1

    return v0

    .line 1788
    :catchall_14
    move-exception v0

    monitor-exit p1
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_14

    throw v0

    .line 1790
    :cond_17
    move-object v0, p1

    check-cast v0, Ljava/lang/AbstractStringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/String;->nonSyncContentEquals(Ljava/lang/AbstractStringBuilder;)Z

    move-result v0

    return v0

    .line 1794
    :cond_1f
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_28

    .line 1795
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 1798
    :cond_28
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 1799
    .local v2, "n":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v2, v3, :cond_33

    .line 1800
    return v1

    .line 1814
    :cond_33
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_34
    if-ge v3, v2, :cond_43

    .line 1815
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_41

    .line 1817
    return v1

    .line 1814
    :cond_41
    add-int/2addr v3, v0

    goto :goto_34

    :cond_43
    nop

    .line 1820
    .end local v3    # "i":I
    return v0
.end method

.method public whitelist test-api contentEquals(Ljava/lang/StringBuffer;)Z
    .registers 3
    .param p1, "sb"    # Ljava/lang/StringBuffer;

    .line 1728
    invoke-virtual {p0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public blacklist describeConstable()Ljava/util/Optional;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4945
    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api endsWith(Ljava/lang/String;)Z
    .registers 4
    .param p1, "suffix"    # Ljava/lang/String;

    .line 2277
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "anObject"    # Ljava/lang/Object;

    .line 1681
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p0, p1, :cond_5

    .line 1682
    return v1

    .line 1684
    :cond_5
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_2a

    .line 1693
    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    .line 1694
    .local v2, "anotherString":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 1695
    .local v3, "n":I
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v3, v4, :cond_2a

    .line 1696
    const/4 v4, 0x0

    .line 1697
    .local v4, "i":I
    :goto_17
    add-int/lit8 v5, v3, -0x1

    .end local v3    # "n":I
    .local v5, "n":I
    if-eqz v3, :cond_29

    .line 1698
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v3, v6, :cond_26

    .line 1699
    return v0

    .line 1700
    :cond_26
    add-int/2addr v4, v1

    move v3, v5

    goto :goto_17

    .line 1702
    :cond_29
    return v1

    .line 1706
    .end local v2    # "anotherString":Ljava/lang/String;
    .end local v4    # "i":I
    .end local v5    # "n":I
    :cond_2a
    return v0
.end method

.method public whitelist test-api equalsIgnoreCase(Ljava/lang/String;)Z
    .registers 9
    .param p1, "anotherString"    # Ljava/lang/String;

    .line 1853
    const/4 v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    .line 1854
    .local v6, "len":I
    if-ne p0, p1, :cond_9

    move-object v4, p1

    goto :goto_21

    .line 1857
    :cond_9
    if-eqz p1, :cond_1f

    .line 1856
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v6, :cond_1d

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 1857
    move-object v1, p0

    move-object v4, p1

    .end local p1    # "anotherString":Ljava/lang/String;
    .local v4, "anotherString":Ljava/lang/String;
    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p1

    if-eqz p1, :cond_20

    goto :goto_21

    .line 1856
    .end local v4    # "anotherString":Ljava/lang/String;
    .restart local p1    # "anotherString":Ljava/lang/String;
    :cond_1d
    move-object v4, p1

    .end local p1    # "anotherString":Ljava/lang/String;
    .restart local v4    # "anotherString":Ljava/lang/String;
    goto :goto_20

    .line 1857
    .end local v4    # "anotherString":Ljava/lang/String;
    .restart local p1    # "anotherString":Ljava/lang/String;
    :cond_1f
    move-object v4, p1

    .end local p1    # "anotherString":Ljava/lang/String;
    .restart local v4    # "anotherString":Ljava/lang/String;
    :cond_20
    :goto_20
    const/4 v0, 0x0

    .line 1854
    :goto_21
    return v0
.end method

.method blacklist fillBytes([BIB)V
    .registers 7
    .param p1, "dst"    # [B
    .param p2, "dstBegin"    # I
    .param p3, "coder"    # B

    .line 4805
    const/4 v0, 0x1

    if-ne p3, v0, :cond_13

    .line 4806
    shl-int/lit8 v1, p2, 0x1

    .line 4807
    .local v1, "fromIndex":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    shl-int/lit8 v0, v2, 0x1

    array-length v2, p1

    invoke-static {v1, v0, v2}, Ljava/lang/String;->checkBoundsOffCount(III)V

    .line 4808
    invoke-direct {p0, p1, v1}, Ljava/lang/String;->fillBytesUTF16([BI)V

    .line 4809
    .end local v1    # "fromIndex":I
    goto :goto_1e

    .line 4810
    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    array-length v1, p1

    invoke-static {p2, v0, v1}, Ljava/lang/String;->checkBoundsOffCount(III)V

    .line 4811
    invoke-direct {p0, p1, p2}, Ljava/lang/String;->fillBytesLatin1([BI)V

    .line 4813
    :goto_1e
    return-void
.end method

.method public varargs whitelist test-api formatted([Ljava/lang/Object;)Ljava/lang/String;
    .registers 3
    .param p1, "args"    # [Ljava/lang/Object;

    .line 4510
    new-instance v0, Ljava/util/Formatter;

    invoke-direct {v0}, Ljava/util/Formatter;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getBytes(II[BI)V
    .registers 10
    .param p1, "srcBegin"    # I
    .param p2, "srcEnd"    # I
    .param p3, "dst"    # [B
    .param p4, "dstBegin"    # I
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.1"
    .end annotation

    .line 1545
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, p2, v0}, Ljava/lang/String;->checkBoundsBeginEnd(III)V

    .line 1546
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1547
    sub-int v0, p2, p1

    array-length v1, p3

    invoke-static {p4, v0, v1}, Ljava/lang/String;->checkBoundsOffCount(III)V

    .line 1556
    move v0, p4

    .line 1557
    .local v0, "j":I
    move v1, p2

    .line 1558
    .local v1, "n":I
    move v2, p1

    .line 1560
    .local v2, "i":I
    :goto_13
    if-ge v2, v1, :cond_23

    .line 1561
    add-int/lit8 v3, v0, 0x1

    .end local v0    # "j":I
    .local v3, "j":I
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .local v4, "i":I
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, p3, v0

    move v0, v3

    move v2, v4

    goto :goto_13

    .line 1564
    .end local v3    # "j":I
    .end local v4    # "i":I
    .restart local v0    # "j":I
    .restart local v2    # "i":I
    :cond_23
    return-void
.end method

.method public whitelist test-api getBytes()[B
    .registers 2

    .line 1658
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getBytes(Ljava/lang/String;)[B
    .registers 3
    .param p1, "charsetName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 1588
    if-eqz p1, :cond_b

    .line 1593
    invoke-static {p1}, Ljava/nio/charset/Charset;->forNameUEE(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0

    .line 1588
    :cond_b
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api getBytes(Ljava/nio/charset/Charset;)[B
    .registers 6
    .param p1, "charset"    # Ljava/nio/charset/Charset;

    .line 1616
    const/4 v0, 0x0

    if-eqz p1, :cond_4d

    .line 1621
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 1622
    .local v1, "len":I
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    .line 1623
    .local v2, "name":Ljava/lang/String;
    const-string v3, "UTF-8"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 1624
    invoke-static {p0, v0, v1}, Llibcore/util/CharsetUtils;->toUtf8Bytes(Ljava/lang/String;II)[B

    move-result-object v0

    return-object v0

    .line 1625
    :cond_18
    const-string v3, "ISO-8859-1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 1626
    invoke-static {p0, v0, v1}, Llibcore/util/CharsetUtils;->toIsoLatin1Bytes(Ljava/lang/String;II)[B

    move-result-object v0

    return-object v0

    .line 1627
    :cond_25
    const-string v3, "US-ASCII"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 1628
    invoke-static {p0, v0, v1}, Llibcore/util/CharsetUtils;->toAsciiBytes(Ljava/lang/String;II)[B

    move-result-object v0

    return-object v0

    .line 1629
    :cond_32
    const-string v3, "UTF-16BE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 1630
    invoke-static {p0, v0, v1}, Llibcore/util/CharsetUtils;->toBigEndianUtf16Bytes(Ljava/lang/String;II)[B

    move-result-object v0

    return-object v0

    .line 1633
    :cond_3f
    invoke-virtual {p1, p0}, Ljava/nio/charset/Charset;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1634
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    new-array v3, v3, [B

    .line 1635
    .local v3, "bytes":[B
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1636
    return-object v3

    .line 1616
    .end local v0    # "buffer":Ljava/nio/ByteBuffer;
    .end local v1    # "len":I
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "bytes":[B
    :cond_4d
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api getChars(II[CI)V
    .registers 10
    .param p1, "srcBegin"    # I
    .param p2, "srcEnd"    # I
    .param p3, "dst"    # [C
    .param p4, "dstBegin"    # I

    .line 1455
    const-string v0, ", dst.length="

    if-eqz p3, :cond_75

    .line 1459
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p1, p2, v1}, Ljava/lang/String;->checkBoundsBeginEnd(III)V

    .line 1469
    if-ltz p4, :cond_5e

    .line 1474
    array-length v1, p3

    if-gt p4, v1, :cond_40

    .line 1479
    sub-int v1, p2, p1

    .line 1480
    .local v1, "n":I
    array-length v2, p3

    sub-int/2addr v2, p4

    if-gt v1, v2, :cond_1a

    .line 1486
    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/lang/String;->getCharsNoCheck(II[CI)V

    .line 1488
    return-void

    .line 1481
    :cond_1a
    new-instance v2, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "n > dst.length - dstBegin. n="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "dstBegin="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1475
    .end local v1    # "n":I
    :cond_40
    new-instance v1, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dstBegin > dst.length. dstBegin="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, p3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1470
    :cond_5e
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dstBegin < 0. dstBegin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1456
    :cond_75
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "dst == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o getChars([CI)V
    .registers 5
    .param p1, "dst"    # [C
    .param p2, "dstBegin"    # I

    .line 1420
    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v0, v1, p1, p2}, Ljava/lang/String;->getCharsNoCheck(II[CI)V

    .line 1421
    return-void
.end method

.method native greylist-max-r getCharsNoCheck(II[CI)V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 2294
    iget v0, p0, Ljava/lang/String;->hash:I

    .line 2301
    .local v0, "h":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 2302
    .local v1, "len":I
    if-nez v0, :cond_1b

    if-lez v1, :cond_1b

    .line 2303
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_b
    if-ge v2, v1, :cond_18

    .line 2304
    mul-int/lit8 v3, v0, 0x1f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int v0, v3, v4

    .line 2303
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_18
    nop

    .line 2306
    .end local v2    # "i":I
    iput v0, p0, Ljava/lang/String;->hash:I

    .line 2309
    :cond_1b
    return v0
.end method

.method public whitelist test-api indent(I)Ljava/lang/String;
    .registers 7
    .param p1, "n"    # I

    .line 3995
    const-string v0, "\n"

    const-string v1, ""

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 3996
    return-object v1

    .line 3998
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->lines()Ljava/util/stream/Stream;

    move-result-object v2

    .line 3999
    .local v2, "stream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/String;>;"
    if-lez p1, :cond_21

    .line 4000
    const-string v3, " "

    invoke-static {v3, p1}, Ljava/lang/Class$$ExternalSyntheticBackport0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 4001
    .local v3, "spaces":Ljava/lang/String;
    new-instance v4, Ljava/lang/String$$ExternalSyntheticLambda2;

    invoke-direct {v4, v3}, Ljava/lang/String$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 4002
    .end local v3    # "spaces":Ljava/lang/String;
    goto :goto_3a

    :cond_21
    const/high16 v3, -0x80000000

    if-ne p1, v3, :cond_2f

    .line 4003
    new-instance v3, Ljava/lang/String$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Ljava/lang/String$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    goto :goto_3a

    .line 4004
    :cond_2f
    if-gez p1, :cond_3a

    .line 4005
    new-instance v3, Ljava/lang/String$$ExternalSyntheticLambda4;

    invoke-direct {v3, p1}, Ljava/lang/String$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 4007
    :cond_3a
    :goto_3a
    invoke-static {v0, v1, v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api indexOf(I)I
    .registers 3
    .param p1, "ch"    # I

    .line 2337
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    return v0
.end method

.method public whitelist test-api indexOf(II)I
    .registers 7
    .param p1, "ch"    # I
    .param p2, "fromIndex"    # I

    .line 2385
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 2386
    .local v1, "max":I
    if-gez p2, :cond_9

    .line 2387
    const/4 p2, 0x0

    goto :goto_c

    .line 2388
    :cond_9
    if-lt p2, v1, :cond_c

    .line 2390
    return v0

    .line 2393
    :cond_c
    :goto_c
    const/high16 v2, 0x10000

    if-ge p1, v2, :cond_1f

    .line 2396
    move v2, p2

    .local v2, "i":I
    :goto_11
    if-ge v2, v1, :cond_1d

    .line 2397
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, p1, :cond_1a

    .line 2398
    return v2

    .line 2396
    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1d
    nop

    .line 2401
    .end local v2    # "i":I
    return v0

    .line 2403
    :cond_1f
    invoke-direct {p0, p1, p2}, Ljava/lang/String;->indexOfSupplementary(II)I

    move-result v0

    return v0
.end method

.method public whitelist test-api indexOf(Ljava/lang/String;)I
    .registers 3
    .param p1, "str"    # Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/NeverInline;
    .end annotation

    .line 2552
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public whitelist test-api indexOf(Ljava/lang/String;I)I
    .registers 4
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "fromIndex"    # I
    .annotation build Ldalvik/annotation/optimization/NeverInline;
    .end annotation

    .line 2579
    invoke-static {p0, p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public native whitelist test-api intern()Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api isBlank()Z
    .registers 3

    .line 3915
    invoke-direct {p0}, Ljava/lang/String;->indexOfNonWhitespace()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public whitelist test-api isEmpty()Z
    .registers 2

    .line 1239
    iget v0, p0, Ljava/lang/String;->count:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public whitelist test-api lastIndexOf(I)I
    .registers 3
    .param p1, "ch"    # I

    .line 2449
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    return v0
.end method

.method public whitelist test-api lastIndexOf(II)I
    .registers 6
    .param p1, "ch"    # I
    .param p2, "fromIndex"    # I

    .line 2492
    const/4 v0, -0x1

    const/high16 v1, 0x10000

    if-ge p1, v1, :cond_1b

    .line 2495
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2496
    .local v1, "i":I
    :goto_f
    if-ltz v1, :cond_1a

    .line 2497
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, p1, :cond_18

    .line 2498
    return v1

    .line 2496
    :cond_18
    add-int/2addr v1, v0

    goto :goto_f

    .line 2501
    :cond_1a
    return v0

    .line 2503
    .end local v1    # "i":I
    :cond_1b
    invoke-direct {p0, p1, p2}, Ljava/lang/String;->lastIndexOfSupplementary(II)I

    move-result v0

    return v0
.end method

.method public whitelist test-api lastIndexOf(Ljava/lang/String;)I
    .registers 3
    .param p1, "str"    # Ljava/lang/String;

    .line 2694
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public whitelist test-api lastIndexOf(Ljava/lang/String;I)I
    .registers 4
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "fromIndex"    # I

    .line 2719
    invoke-static {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public whitelist test-api length()I
    .registers 3

    .line 1213
    const/4 v0, 0x1

    .line 1217
    .local v0, "STRING_COMPRESSION_ENABLED":Z
    iget v1, p0, Ljava/lang/String;->count:I

    ushr-int/lit8 v1, v1, 0x1

    return v1
.end method

.method public whitelist test-api lines()Ljava/util/stream/Stream;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3954
    invoke-static {p0}, Ljava/lang/StringUTF16;->lines(Ljava/lang/String;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api matches(Ljava/lang/String;)Z
    .registers 3
    .param p1, "regex"    # Ljava/lang/String;

    .line 3131
    invoke-static {p1, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api offsetByCodePoints(II)I
    .registers 4
    .param p1, "index"    # I
    .param p2, "codePointOffset"    # I

    .line 1407
    if-ltz p1, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p1, v0, :cond_d

    .line 1410
    invoke-static {p0, p1, p2}, Ljava/lang/Character;->offsetByCodePoints(Ljava/lang/CharSequence;II)I

    move-result v0

    return v0

    .line 1408
    :cond_d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public whitelist test-api regionMatches(ILjava/lang/String;II)Z
    .registers 13
    .param p1, "toffset"    # I
    .param p2, "other"    # Ljava/lang/String;
    .param p3, "ooffset"    # I
    .param p4, "len"    # I

    .line 2043
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p3, :cond_38

    if-ltz p1, :cond_38

    int-to-long v2, p1

    .line 2044
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p4

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    nop

    if-gtz v2, :cond_38

    int-to-long v2, p3

    .line 2045
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p4

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-lez v2, :cond_20

    goto :goto_38

    .line 2077
    :cond_20
    :goto_20
    add-int/lit8 v2, p4, -0x1

    .end local p4    # "len":I
    .local v2, "len":I
    if-lez p4, :cond_37

    .line 2078
    add-int/lit8 p4, p1, 0x1

    .end local p1    # "toffset":I
    .local p4, "toffset":I
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 v3, p3, 0x1

    .end local p3    # "ooffset":I
    .local v3, "ooffset":I
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p3

    if-eq p1, p3, :cond_33

    .line 2079
    return v0

    .line 2078
    :cond_33
    move p1, p4

    move p4, v2

    move p3, v3

    goto :goto_20

    .line 2083
    .end local v3    # "ooffset":I
    .end local p4    # "toffset":I
    .restart local p1    # "toffset":I
    .restart local p3    # "ooffset":I
    :cond_37
    return v1

    .line 2046
    .end local v2    # "len":I
    .local p4, "len":I
    :cond_38
    :goto_38
    return v0
.end method

.method public whitelist test-api regionMatches(ZILjava/lang/String;II)Z
    .registers 14
    .param p1, "ignoreCase"    # Z
    .param p2, "toffset"    # I
    .param p3, "other"    # Ljava/lang/String;
    .param p4, "ooffset"    # I
    .param p5, "len"    # I

    .line 2138
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_9

    .line 2139
    invoke-virtual {p0, p2, p3, p4, p5}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    return v0

    .line 2142
    :cond_9
    if-ltz p4, :cond_58

    if-ltz p2, :cond_58

    int-to-long v2, p2

    .line 2143
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p5

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    nop

    if-gtz v2, :cond_58

    int-to-long v2, p4

    .line 2144
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p5

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-lez v2, :cond_27

    goto :goto_58

    .line 2160
    :cond_27
    :goto_27
    add-int/lit8 v2, p5, -0x1

    .end local p5    # "len":I
    .local v2, "len":I
    if-lez p5, :cond_57

    .line 2161
    add-int/lit8 p5, p2, 0x1

    .end local p2    # "toffset":I
    .local p5, "toffset":I
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    .line 2162
    .local p2, "c1":C
    add-int/lit8 v3, p4, 0x1

    .end local p4    # "ooffset":I
    .local v3, "ooffset":I
    invoke-virtual {p3, p4}, Ljava/lang/String;->charAt(I)C

    move-result p4

    .line 2163
    .local p4, "c2":C
    if-ne p2, p4, :cond_3a

    .line 2164
    goto :goto_52

    .line 2166
    :cond_3a
    if-eqz p1, :cond_56

    .line 2171
    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    .line 2172
    .local v4, "u1":C
    invoke-static {p4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    .line 2173
    .local v5, "u2":C
    if-ne v4, v5, :cond_47

    .line 2174
    goto :goto_52

    .line 2180
    :cond_47
    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v7

    if-ne v6, v7, :cond_56

    .line 2181
    nop

    .line 2160
    .end local v4    # "u1":C
    .end local v5    # "u2":C
    .end local p2    # "c1":C
    .end local p4    # "c2":C
    :goto_52
    move p2, p5

    move p5, v2

    move p4, v3

    goto :goto_27

    .line 2184
    .restart local p2    # "c1":C
    .restart local p4    # "c2":C
    :cond_56
    return v0

    .line 2186
    .end local v3    # "ooffset":I
    .end local p5    # "toffset":I
    .local p2, "toffset":I
    .local p4, "ooffset":I
    :cond_57
    return v1

    .line 2145
    .end local v2    # "len":I
    .local p5, "len":I
    :cond_58
    :goto_58
    return v0
.end method

.method public whitelist test-api repeat(I)Ljava/lang/String;
    .registers 6
    .param p1, "count"    # I

    .line 4728
    if-ltz p1, :cond_41

    .line 4731
    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    .line 4732
    return-object p0

    .line 4736
    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 4737
    .local v0, "len":I
    if-eqz v0, :cond_e

    if-nez p1, :cond_f

    :cond_e
    goto :goto_3e

    .line 4749
    :cond_f
    const v1, 0x7fffffff

    div-int/2addr v1, p1

    if-lt v1, v0, :cond_1a

    .line 4766
    invoke-direct {p0, p1}, Ljava/lang/String;->doRepeat(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 4750
    :cond_1a
    new-instance v1, Ljava/lang/OutOfMemoryError;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Repeating "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " bytes String "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " times will produce a String exceeding maximum size."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4738
    :goto_3e
    const-string v1, ""

    return-object v1

    .line 4729
    .end local v0    # "len":I
    :cond_41
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "count is negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api replace(CC)Ljava/lang/String;
    .registers 6
    .param p1, "oldChar"    # C
    .param p2, "newChar"    # C

    .line 3078
    if-eq p1, p2, :cond_17

    .line 3086
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 3087
    .local v0, "len":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_17

    .line 3088
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, p1, :cond_14

    .line 3089
    invoke-direct {p0, p1, p2}, Ljava/lang/String;->doReplace(CC)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 3087
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 3094
    .end local v0    # "len":I
    .end local v1    # "i":I
    :cond_17
    return-object p0
.end method

.method public whitelist test-api replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 13
    .param p1, "target"    # Ljava/lang/CharSequence;
    .param p2, "replacement"    # Ljava/lang/CharSequence;

    .line 3250
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3251
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3254
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3255
    .local v0, "tgtStr":Ljava/lang/String;
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3256
    .local v1, "replStr":Ljava/lang/String;
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 3257
    .local v2, "j":I
    if-gez v2, :cond_15

    .line 3258
    return-object p0

    .line 3260
    :cond_15
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 3261
    .local v3, "tgtLen":I
    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 3262
    .local v4, "tgtLen1":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    .line 3264
    .local v5, "thisLen":I
    sub-int v6, v5, v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    .line 3265
    .local v6, "newLenHint":I
    if-ltz v6, :cond_4c

    .line 3268
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 3269
    .local v7, "sb":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .line 3271
    .local v8, "i":I
    :cond_31
    invoke-virtual {v7, p0, v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3272
    add-int v8, v2, v3

    .line 3273
    if-ge v2, v5, :cond_44

    add-int v9, v2, v4

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v9

    move v2, v9

    if-gtz v9, :cond_31

    .line 3274
    :cond_44
    invoke-virtual {v7, p0, v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    return-object v9

    .line 3266
    .end local v7    # "sb":Ljava/lang/StringBuilder;
    .end local v8    # "i":I
    :cond_4c
    new-instance v7, Ljava/lang/OutOfMemoryError;

    invoke-direct {v7}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw v7
.end method

.method public whitelist test-api replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "regex"    # Ljava/lang/String;
    .param p2, "replacement"    # Ljava/lang/String;

    .line 3233
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "regex"    # Ljava/lang/String;
    .param p2, "replacement"    # Ljava/lang/String;

    .line 3188
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 143
    invoke-virtual {p0, p1}, Ljava/lang/String;->resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public blacklist resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/String;
    .registers 2
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;

    .line 4959
    return-object p0
.end method

.method public whitelist test-api split(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3
    .param p1, "regex"    # Ljava/lang/String;

    .line 3485
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api split(Ljava/lang/String;I)[Ljava/lang/String;
    .registers 5
    .param p1, "regex"    # Ljava/lang/String;
    .param p2, "limit"    # I

    .line 3433
    invoke-static {p1, p0, p2}, Ljava/util/regex/Pattern;->fastSplit(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 3434
    .local v0, "fast":[Ljava/lang/String;
    if-eqz v0, :cond_7

    .line 3435
    return-object v0

    .line 3438
    :cond_7
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0, p2}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api startsWith(Ljava/lang/String;)Z
    .registers 3
    .param p1, "prefix"    # Ljava/lang/String;

    .line 2262
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api startsWith(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "toffset"    # I

    .line 2209
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 2211
    .local v2, "pc":I
    if-ltz p2, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    if-le p2, v3, :cond_10

    :cond_f
    goto :goto_28

    .line 2238
    :cond_10
    const/4 v3, 0x0

    .line 2239
    .local v3, "po":I
    :goto_11
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_27

    .line 2240
    add-int/lit8 v4, p2, 0x1

    .end local p2    # "toffset":I
    .local v4, "toffset":I
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    add-int/lit8 v5, v3, 0x1

    .end local v3    # "po":I
    .local v5, "po":I
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq p2, v3, :cond_24

    .line 2241
    return v0

    .line 2240
    :cond_24
    move p2, v4

    move v3, v5

    goto :goto_11

    .line 2245
    .end local v4    # "toffset":I
    .end local v5    # "po":I
    .restart local v3    # "po":I
    .restart local p2    # "toffset":I
    :cond_27
    return v1

    .line 2212
    .end local v3    # "po":I
    :goto_28
    return v0
.end method

.method public whitelist test-api strip()Ljava/lang/String;
    .registers 3

    .line 3826
    invoke-static {p0}, Ljava/lang/StringUTF16;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3828
    .local v0, "ret":Ljava/lang/String;
    if-nez v0, :cond_8

    move-object v1, p0

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    return-object v1
.end method

.method public whitelist test-api stripIndent()Ljava/lang/String;
    .registers 10

    .line 4119
    const-string v0, "\n"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, ""

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .line 4120
    .local v4, "length":I
    if-nez v4, :cond_d

    .line 4121
    return-object v3

    .line 4123
    :cond_d
    add-int/lit8 v5, v4, -0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 4124
    .local v5, "lastChar":C
    const/16 v6, 0xa

    if-eq v5, v6, :cond_1b

    const/16 v6, 0xd

    if-ne v5, v6, :cond_1c

    :cond_1b
    goto :goto_1d

    :cond_1c
    move v2, v1

    .line 4125
    .local v2, "optOut":Z
    :goto_1d
    invoke-virtual {p0}, Ljava/lang/String;->lines()Ljava/util/stream/Stream;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v6

    .line 4126
    .local v6, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_28

    goto :goto_2c

    :cond_28
    invoke-static {v6}, Ljava/lang/String;->outdent(Ljava/util/List;)I

    move-result v1

    .line 4127
    .local v1, "outdent":I
    :goto_2c
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v8, Ljava/lang/String$$ExternalSyntheticLambda5;

    invoke-direct {v8, v1}, Ljava/lang/String$$ExternalSyntheticLambda5;-><init>(I)V

    .line 4128
    invoke-interface {v7, v8}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v7

    .line 4135
    if-eqz v2, :cond_3d

    move-object v8, v0

    goto :goto_3e

    :cond_3d
    move-object v8, v3

    :goto_3e
    invoke-static {v0, v3, v8}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4127
    return-object v0
.end method

.method public whitelist test-api stripLeading()Ljava/lang/String;
    .registers 3

    .line 3861
    invoke-static {p0}, Ljava/lang/StringUTF16;->stripLeading(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3863
    .local v0, "ret":Ljava/lang/String;
    if-nez v0, :cond_8

    move-object v1, p0

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    return-object v1
.end method

.method public whitelist test-api stripTrailing()Ljava/lang/String;
    .registers 3

    .line 3896
    invoke-static {p0}, Ljava/lang/StringUTF16;->stripTrailing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3898
    .local v0, "ret":Ljava/lang/String;
    if-nez v0, :cond_8

    move-object v1, p0

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    return-object v1
.end method

.method public whitelist test-api subSequence(II)Ljava/lang/CharSequence;
    .registers 4
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 2998
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api substring(I)Ljava/lang/String;
    .registers 4
    .param p1, "beginIndex"    # I

    .line 2905
    if-ltz p1, :cond_17

    .line 2908
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    .line 2909
    .local v0, "subLen":I
    if-ltz v0, :cond_11

    .line 2912
    if-nez p1, :cond_c

    .line 2913
    return-object p0

    .line 2920
    :cond_c
    invoke-direct {p0, p1, v0}, Ljava/lang/String;->fastSubstring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2910
    :cond_11
    new-instance v1, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {v1, p0, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 2906
    .end local v0    # "subLen":I
    :cond_17
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {v0, p0, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public whitelist test-api substring(II)Ljava/lang/String;
    .registers 6
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 2947
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 2948
    .local v0, "length":I
    invoke-static {p1, p2, v0}, Ljava/lang/String;->checkBoundsBeginEnd(III)V

    .line 2949
    sub-int v1, p2, p1

    .line 2950
    .local v1, "subLen":I
    if-nez p1, :cond_e

    if-ne p2, v0, :cond_e

    .line 2951
    return-object p0

    .line 2959
    :cond_e
    invoke-direct {p0, p1, v1}, Ljava/lang/String;->fastSubstring(II)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public native whitelist test-api toCharArray()[C
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api toLowerCase()Ljava/lang/String;
    .registers 2

    .line 3653
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    .registers 3
    .param p1, "locale"    # Ljava/util/Locale;

    .line 3629
    invoke-static {p1, p0}, Ljava/lang/CaseMapper;->toLowerCase(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 1

    .line 4341
    return-object p0
.end method

.method public whitelist test-api toUpperCase()Ljava/lang/String;
    .registers 2

    .line 3739
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    .registers 3
    .param p1, "locale"    # Ljava/util/Locale;

    .line 3715
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, p0, v0}, Ljava/lang/CaseMapper;->toUpperCase(Ljava/util/Locale;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api transform(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "-",
            "Ljava/lang/String;",
            "+TR;>;)TR;"
        }
    .end annotation

    .line 4332
    .local p1, "f":Ljava/util/function/Function;, "Ljava/util/function/Function<-Ljava/lang/String;+TR;>;"
    invoke-interface {p1, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api translateEscapes()Ljava/lang/String;
    .registers 14

    .line 4242
    const/4 v0, 0x0

    const/16 v1, 0x30

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 4243
    const-string v0, ""

    return-object v0

    .line 4245
    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    .line 4246
    .local v3, "chars":[C
    array-length v4, v3

    .line 4247
    .local v4, "length":I
    const/4 v5, 0x0

    .line 4248
    .local v5, "from":I
    const/4 v6, 0x0

    .line 4249
    .local v6, "to":I
    :goto_14
    if-ge v5, v4, :cond_92

    .line 4250
    add-int/lit8 v7, v5, 0x1

    .end local v5    # "from":I
    .local v7, "from":I
    aget-char v5, v3, v5

    .line 4251
    .local v5, "ch":C
    const/16 v8, 0x5c

    if-ne v5, v8, :cond_8b

    .line 4252
    if-ge v7, v4, :cond_28

    add-int/lit8 v8, v7, 0x1

    .end local v7    # "from":I
    .local v8, "from":I
    aget-char v7, v3, v7

    move v12, v8

    move v8, v7

    move v7, v12

    goto :goto_29

    .end local v8    # "from":I
    .restart local v7    # "from":I
    :cond_28
    move v8, v0

    :goto_29
    move v5, v8

    .line 4253
    sparse-switch v5, :sswitch_data_98

    .line 4299
    const-string v0, "Invalid escape sequence: \\%c \\\\u%04X"

    .line 4301
    invoke-static {v5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 4299
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 4302
    .local v0, "msg":Ljava/lang/String;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4270
    .end local v0    # "msg":Ljava/lang/String;
    :sswitch_45
    const/16 v5, 0x9

    .line 4271
    goto :goto_8b

    .line 4267
    :sswitch_48
    const/16 v5, 0x20

    .line 4268
    goto :goto_8b

    .line 4264
    :sswitch_4b
    const/16 v5, 0xd

    .line 4265
    goto :goto_8b

    .line 4261
    :sswitch_4e
    const/16 v5, 0xa

    .line 4262
    goto :goto_8b

    .line 4258
    :sswitch_51
    const/16 v5, 0xc

    .line 4259
    goto :goto_8b

    .line 4255
    :sswitch_54
    const/16 v5, 0x8

    .line 4256
    goto :goto_8b

    .line 4279
    :sswitch_57
    const/16 v8, 0x33

    if-gt v5, v8, :cond_5d

    const/4 v8, 0x2

    goto :goto_5e

    :cond_5d
    move v8, v2

    :goto_5e
    add-int/2addr v8, v7

    invoke-static {v8, v4}, Ljava/lang/Integer;->min(II)I

    move-result v8

    .line 4280
    .local v8, "limit":I
    add-int/lit8 v9, v5, -0x30

    .line 4281
    .local v9, "code":I
    :goto_65
    if-ge v7, v8, :cond_7a

    .line 4282
    aget-char v5, v3, v7

    .line 4283
    nop

    nop

    if-lt v5, v1, :cond_7a

    const/16 v10, 0x37

    if-ge v10, v5, :cond_72

    .line 4284
    goto :goto_7a

    .line 4286
    :cond_72
    add-int/2addr v7, v2

    .line 4287
    shl-int/lit8 v10, v9, 0x3

    add-int/lit8 v11, v5, -0x30

    or-int v9, v10, v11

    goto :goto_65

    .line 4289
    :cond_7a
    :goto_7a
    int-to-char v5, v9

    .line 4290
    goto :goto_8b

    .line 4276
    .end local v8    # "limit":I
    .end local v9    # "code":I
    :sswitch_7c
    goto :goto_8b

    .line 4294
    :sswitch_7d
    if-ge v7, v4, :cond_89

    aget-char v8, v3, v7

    const/16 v9, 0xa

    if-ne v8, v9, :cond_89

    .line 4295
    add-int/2addr v7, v2

    move v5, v7

    goto :goto_14

    .line 4292
    :sswitch_88
    nop

    .line 4249
    .end local v5    # "ch":C
    :cond_89
    move v5, v7

    goto :goto_14

    .line 4307
    .restart local v5    # "ch":C
    :cond_8b
    :goto_8b
    add-int/lit8 v8, v6, 0x1

    .end local v6    # "to":I
    .local v8, "to":I
    aput-char v5, v3, v6

    .line 4308
    .end local v5    # "ch":C
    move v5, v7

    move v6, v8

    goto :goto_14

    .line 4310
    .end local v7    # "from":I
    .end local v8    # "to":I
    .local v5, "from":I
    .restart local v6    # "to":I
    :cond_92
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v3, v0, v6}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    :sswitch_data_98
    .sparse-switch
        0xa -> :sswitch_88
        0xd -> :sswitch_7d
        0x22 -> :sswitch_7c
        0x27 -> :sswitch_7c
        0x30 -> :sswitch_57
        0x31 -> :sswitch_57
        0x32 -> :sswitch_57
        0x33 -> :sswitch_57
        0x34 -> :sswitch_57
        0x35 -> :sswitch_57
        0x36 -> :sswitch_57
        0x37 -> :sswitch_57
        0x5c -> :sswitch_7c
        0x62 -> :sswitch_54
        0x66 -> :sswitch_51
        0x6e -> :sswitch_4e
        0x72 -> :sswitch_4b
        0x73 -> :sswitch_48
        0x74 -> :sswitch_45
    .end sparse-switch
.end method

.method public whitelist test-api trim()Ljava/lang/String;
    .registers 5

    .line 3781
    const/16 v0, 0x20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 3782
    .local v1, "len":I
    const/4 v2, 0x0

    .line 3784
    .local v2, "st":I
    :goto_7
    if-ge v2, v1, :cond_12

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v0, :cond_12

    .line 3785
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 3787
    :cond_12
    :goto_12
    if-ge v2, v1, :cond_1f

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v0, :cond_1f

    .line 3788
    add-int/lit8 v1, v1, -0x1

    goto :goto_12

    .line 3790
    :cond_1f
    if-gtz v2, :cond_27

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v1, v0, :cond_28

    :cond_27
    goto :goto_2a

    :cond_28
    move-object v0, p0

    goto :goto_2e

    :goto_2a
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_2e
    return-object v0
.end method
