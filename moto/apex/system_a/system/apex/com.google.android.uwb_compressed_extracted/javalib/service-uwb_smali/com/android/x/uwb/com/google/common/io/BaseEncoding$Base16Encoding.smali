.class final Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;
.super Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;
.source "BaseEncoding.java"


# instance fields
.field final encoding:[C


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;)V
    .registers 6

    const/4 v0, 0x0

    .line 959
    invoke-direct {p0, p1, v0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;-><init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V

    const/16 v0, 0x200

    .line 952
    new-array v0, v0, [C

    iput-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;->encoding:[C

    .line 960
    # getter for: Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->access$000(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;)[C

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x10

    const/4 v2, 0x0

    if-ne v0, v1, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    move v0, v2

    :goto_17
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    :goto_1a
    const/16 v0, 0x100

    if-ge v2, v0, :cond_37

    .line 962
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;->encoding:[C

    ushr-int/lit8 v1, v2, 0x4

    invoke-virtual {p1, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->encode(I)C

    move-result v1

    aput-char v1, v0, v2

    .line 963
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;->encoding:[C

    or-int/lit16 v1, v2, 0x100

    and-int/lit8 v3, v2, 0xf

    invoke-virtual {p1, v3}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->encode(I)C

    move-result v3

    aput-char v3, v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_37
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 955
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;-><init>(Ljava/lang/String;[C)V

    invoke-direct {p0, v0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base16Encoding;-><init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;)V

    return-void
.end method


# virtual methods
.method decodeTo([BLjava/lang/CharSequence;)I
    .registers 8

    .line 980
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 981
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_37

    const/4 v0, 0x0

    move v1, v0

    .line 985
    :goto_e
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v0, v2, :cond_36

    .line 986
    iget-object v2, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-interface {p2, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v2

    shl-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v4, v0, 0x1

    invoke-interface {p2, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x1

    int-to-byte v2, v2

    .line 987
    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x2

    move v1, v3

    goto :goto_e

    :cond_36
    return v1

    .line 982
    :cond_37
    new-instance p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid input length "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
