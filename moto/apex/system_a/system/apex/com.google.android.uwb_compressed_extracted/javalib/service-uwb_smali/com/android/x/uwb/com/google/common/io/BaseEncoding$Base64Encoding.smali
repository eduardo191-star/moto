.class final Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;
.super Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;
.source "BaseEncoding.java"


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V
    .registers 3

    .line 1004
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;-><init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V

    .line 1005
    # getter for: Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->access$000(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;)[C

    move-result-object p0

    array-length p0, p0

    const/16 p1, 0x40

    if-ne p0, p1, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V
    .registers 5

    .line 1000
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;-><init>(Ljava/lang/String;[C)V

    invoke-direct {p0, v0, p3}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Base64Encoding;-><init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V

    return-void
.end method


# virtual methods
.method decodeTo([BLjava/lang/CharSequence;)I
    .registers 10

    .line 1027
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    invoke-virtual {p0, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->trimTrailingPadding(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    .line 1029
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->isValidPaddingStartPosition(I)Z

    move-result v0

    if-eqz v0, :cond_7f

    const/4 v0, 0x0

    move v1, v0

    .line 1033
    :goto_15
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v0, v2, :cond_7e

    .line 1034
    iget-object v2, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v3, v0, 0x1

    invoke-interface {p2, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v2

    shl-int/lit8 v2, v2, 0x12

    .line 1035
    iget-object v4, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v5, v0, 0x2

    invoke-interface {p2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v4, v3}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v3

    shl-int/lit8 v3, v3, 0xc

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x1

    ushr-int/lit8 v4, v2, 0x10

    int-to-byte v4, v4

    .line 1036
    aput-byte v4, p1, v1

    .line 1037
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v5, v4, :cond_7b

    .line 1038
    iget-object v4, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v6, v0, 0x3

    invoke-interface {p2, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v4

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v2, v4

    add-int/lit8 v4, v1, 0x2

    ushr-int/lit8 v5, v2, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    .line 1039
    aput-byte v5, p1, v3

    .line 1040
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v6, v3, :cond_78

    .line 1041
    iget-object v3, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v0, v0, 0x4

    invoke-interface {p2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x3

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 1042
    aput-byte v2, p1, v4

    goto :goto_15

    :cond_78
    move v1, v4

    move v0, v6

    goto :goto_15

    :cond_7b
    move v1, v3

    move v0, v5

    goto :goto_15

    :cond_7e
    return v1

    .line 1030
    :cond_7f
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
