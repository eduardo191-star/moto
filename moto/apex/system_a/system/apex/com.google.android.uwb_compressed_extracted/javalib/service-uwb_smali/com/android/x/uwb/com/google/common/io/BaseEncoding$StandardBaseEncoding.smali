.class Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;
.super Lcom/android/x/uwb/com/google/common/io/BaseEncoding;
.source "BaseEncoding.java"


# instance fields
.field final alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

.field final paddingChar:Ljava/lang/Character;


# direct methods
.method constructor <init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V
    .registers 4

    .line 623
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;-><init>()V

    .line 624
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iput-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    if-eqz p2, :cond_1a

    .line 626
    invoke-virtual {p2}, Ljava/lang/Character;->charValue()C

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->matches(C)Z

    move-result p1

    if-nez p1, :cond_18

    goto :goto_1a

    :cond_18
    const/4 p1, 0x0

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 p1, 0x1

    :goto_1b
    const-string v0, "Padding character %s was already in alphabet"

    .line 625
    invoke-static {p1, v0, p2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 629
    iput-object p2, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Character;)V
    .registers 5

    .line 620
    new-instance v0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;-><init>(Ljava/lang/String;[C)V

    invoke-direct {p0, v0, p3}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;-><init>(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;Ljava/lang/Character;)V

    return-void
.end method


# virtual methods
.method decodeTo([BLjava/lang/CharSequence;)I
    .registers 16

    .line 755
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 756
    invoke-virtual {p0, p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->trimTrailingPadding(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    .line 757
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->isValidPaddingStartPosition(I)Z

    move-result v0

    if-eqz v0, :cond_68

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 761
    :goto_16
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v1, v3, :cond_67

    const-wide/16 v3, 0x0

    move v5, v0

    move v6, v5

    .line 764
    :goto_20
    iget-object v7, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iget v8, v7, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->charsPerChunk:I

    if-ge v5, v8, :cond_44

    .line 765
    iget v7, v7, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I

    shl-long/2addr v3, v7

    add-int v7, v1, v5

    .line 766
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-ge v7, v8, :cond_41

    .line 767
    iget-object v7, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    add-int/lit8 v8, v6, 0x1

    add-int/2addr v6, v1

    invoke-interface {p2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-virtual {v7, v6}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decode(C)I

    move-result v6

    int-to-long v6, v6

    or-long/2addr v3, v6

    move v6, v8

    :cond_41
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 770
    :cond_44
    iget v5, v7, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bytesPerChunk:I

    mul-int/lit8 v8, v5, 0x8

    iget v7, v7, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I

    mul-int/2addr v6, v7

    sub-int/2addr v8, v6

    add-int/lit8 v5, v5, -0x1

    mul-int/lit8 v5, v5, 0x8

    :goto_50
    if-lt v5, v8, :cond_61

    add-int/lit8 v6, v2, 0x1

    ushr-long v9, v3, v5

    const-wide/16 v11, 0xff

    and-long/2addr v9, v11

    long-to-int v7, v9

    int-to-byte v7, v7

    .line 772
    aput-byte v7, p1, v2

    add-int/lit8 v5, v5, -0x8

    move v2, v6

    goto :goto_50

    .line 761
    :cond_61
    iget-object v3, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iget v3, v3, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->charsPerChunk:I

    add-int/2addr v1, v3

    goto :goto_16

    :cond_67
    return v2

    .line 758
    :cond_68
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

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 937
    instance-of v0, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 938
    check-cast p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;

    .line 939
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iget-object v2, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    iget-object p1, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    .line 940
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 947
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->hashCode()I

    move-result v0

    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method maxDecodedSize(I)I
    .registers 4

    .line 719
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iget p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I

    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    const-wide/16 p0, 0x7

    add-long/2addr v0, p0

    const-wide/16 p0, 0x8

    div-long/2addr v0, p0

    long-to-int p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 923
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BaseEncoding."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 924
    iget-object v1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 925
    iget-object v1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->alphabet:Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    iget v1, v1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I

    const/16 v2, 0x8

    rem-int/2addr v2, v1

    if-eqz v2, :cond_2e

    .line 926
    iget-object v1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    if-nez v1, :cond_1f

    .line 927
    const-string p0, ".omitPadding()"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e

    .line 929
    :cond_1f
    const-string v1, ".withPadChar(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\')"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 932
    :cond_2e
    :goto_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method trimTrailingPadding(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 4

    .line 724
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$StandardBaseEncoding;->paddingChar:Ljava/lang/Character;

    if-nez p0, :cond_8

    return-object p1

    .line 728
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result p0

    .line 730
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_12
    if-ltz v0, :cond_1e

    .line 731
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-eq v1, p0, :cond_1b

    goto :goto_1e

    :cond_1b
    add-int/lit8 v0, v0, -0x1

    goto :goto_12

    :cond_1e
    :goto_1e
    const/4 p0, 0x0

    add-int/lit8 v0, v0, 0x1

    .line 735
    invoke-interface {p1, p0, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
