.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public groupDepth:I

.field public messageDepth:I

.field public wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;


# direct methods
.method public static decodeZigZag32(I)I
    .registers 2

    .line 1
    ushr-int/lit8 v0, p0, 0x1

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x1

    .line 4
    .line 5
    neg-int p0, p0

    .line 6
    xor-int/2addr p0, v0

    .line 7
    return p0
.end method

.method public static decodeZigZag64(J)J
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    ushr-long v0, p0, v0

    .line 3
    .line 4
    const-wide/16 v2, 0x1

    .line 5
    .line 6
    and-long/2addr p0, v2

    .line 7
    neg-long p0, p0

    .line 8
    xor-long/2addr p0, v0

    .line 9
    return-wide p0
.end method


# virtual methods
.method public abstract checkLastTagWas(I)V
.end method

.method public abstract getTotalBytesRead()I
.end method

.method public abstract isAtEnd()Z
.end method

.method public abstract popLimit(I)V
.end method

.method public abstract pushLimit(I)I
.end method

.method public abstract readBool()Z
.end method

.method public abstract readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;
.end method

.method public abstract readDouble()D
.end method

.method public abstract readEnum()I
.end method

.method public abstract readFixed32()I
.end method

.method public abstract readFixed64()J
.end method

.method public abstract readFloat()F
.end method

.method public abstract readInt32()I
.end method

.method public abstract readInt64()J
.end method

.method public abstract readSFixed32()I
.end method

.method public abstract readSFixed64()J
.end method

.method public abstract readSInt32()I
.end method

.method public abstract readSInt64()J
.end method

.method public abstract readString()Ljava/lang/String;
.end method

.method public abstract readStringRequireUtf8()Ljava/lang/String;
.end method

.method public abstract readTag()I
.end method

.method public abstract readUInt32()I
.end method

.method public abstract readUInt64()J
.end method

.method public abstract skipField(I)Z
.end method

.method public final skipMessage()V
    .registers 5

    .line 1
    :cond_0
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_20

    .line 8
    :cond_7
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 9
    .line 10
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 11
    .line 12
    add-int/2addr v1, v2

    .line 13
    const/16 v3, 0x64

    .line 14
    .line 15
    if-ge v1, v3, :cond_21

    .line 16
    .line 17
    add-int/lit8 v2, v2, 0x1

    .line 18
    .line 19
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->skipField(I)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 26
    .line 27
    add-int/lit8 v1, v1, -0x1

    .line 28
    .line 29
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 30
    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    :goto_20
    return-void

    .line 34
    :cond_21
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 35
    .line 36
    const-string v0, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 37
    .line 38
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    throw p0
.end method
