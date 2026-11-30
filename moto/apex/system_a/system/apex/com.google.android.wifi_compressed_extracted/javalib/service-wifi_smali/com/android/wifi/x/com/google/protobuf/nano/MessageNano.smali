.class public abstract Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.super Ljava/lang/Object;
.source "MessageNano.java"


# instance fields
.field protected volatile cachedSize:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 42
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-void
.end method

.method public static final toByteArray(Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;[BII)V
    .registers 4

    .line 116
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->newInstance([BII)Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;

    move-result-object p1

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    .line 118
    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->checkNoSpaceLeft()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p0

    .line 120
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Serializing to a byte array threw an IOException (should never happen)."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final toByteArray(Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)[B
    .registers 4

    .line 100
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->getSerializedSize()I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 101
    invoke-static {p0, v1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->toByteArray(Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;[BII)V

    return-object v1
.end method


# virtual methods
.method public clone()Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
    .registers 1

    .line 196
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;

    return-object p0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 41
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->clone()Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;

    move-result-object p0

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getCachedSize()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    if-gez v0, :cond_7

    .line 54
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->getSerializedSize()I

    .line 56
    :cond_7
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return p0
.end method

.method public getSerializedSize()I
    .registers 2

    .line 65
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 66
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 188
    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNanoPrinter;->print(Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 2

    .line 0
    return-void
.end method
