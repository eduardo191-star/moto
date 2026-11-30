.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroPulseShapeCombo.java"


# instance fields
.field private final mInitiatorTx:I

.field private final mResponderTx:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 41
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 42
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    .line 43
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    return-void
.end method

.method public static bytesUsed()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    .registers 3

    .line 51
    aget-byte p0, p0, p1

    shr-int/lit8 p1, p0, 0x4

    and-int/lit8 p1, p1, 0xf

    int-to-byte p1, p1

    and-int/lit8 p0, p0, 0xf

    int-to-byte p0, p0

    .line 53
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-direct {v0, p1, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;-><init>(II)V

    return-object v0
.end method

.method public static fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    .registers 3

    .line 77
    const-string v0, "\\."

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 78
    array-length v1, v0

    if-eqz v1, :cond_20

    const/4 v1, 0x0

    .line 83
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_19

    .line 87
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->parseBundleVersion1(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object p0

    return-object p0

    .line 90
    :cond_19
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_1e
    const/4 p0, 0x0

    return-object p0

    .line 79
    :cond_20
    const-string v0, "Invalid pulse shape combo: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1e
.end method

.method private static parseBundleVersion1(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    .registers 4

    .line 95
    const-string v0, "\\."

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 96
    array-length v1, v0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2f

    const/4 p0, 0x1

    .line 101
    aget-object p0, v0, p0

    .line 103
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    const/4 p0, 0x2

    .line 107
    aget-object p0, v0, p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x3

    .line 108
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 110
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-direct {v1, p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;-><init>(II)V

    return-object v1

    .line 104
    :cond_28
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_2d
    const/4 p0, 0x0

    return-object p0

    .line 97
    :cond_2f
    const-string v0, "Invalid version 1 pulse shape combo: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_2d
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 125
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 126
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    .line 127
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    if-ne v0, v2, :cond_15

    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    if-ne p1, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v1
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 135
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    filled-new-array {v0, p0}, [I

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method

.method public toBytes()[B
    .registers 2

    .line 57
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    shl-int/lit8 v0, v0, 0x4

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    or-int/2addr p0, v0

    int-to-byte p0, p0

    .line 58
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->bytesUsed()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->getBundleVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->getProtocolName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mInitiatorTx:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->mResponderTx:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
