.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
.super Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;
.source "AliroProtocolVersion.java"


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;-><init>(II)V

    return-void
.end method

.method public static bytesUsed()I
    .registers 1

    .line 0
    const/4 v0, 0x2

    return v0
.end method

.method public static fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
    .registers 3

    .line 48
    aget-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    .line 49
    aget-byte p0, p0, p1

    .line 50
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    invoke-direct {p1, v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;-><init>(II)V

    return-object p1
.end method

.method public static fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
    .registers 4

    .line 32
    const-string v0, "\\."

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 33
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    .line 37
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;-><init>(II)V

    return-object p0

    .line 34
    :cond_1f
    const-string v0, "Invalid protocol version: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public toBytes()[B
    .registers 3

    .line 41
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;->bytesUsed()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 42
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 43
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result p0

    int-to-byte p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method
