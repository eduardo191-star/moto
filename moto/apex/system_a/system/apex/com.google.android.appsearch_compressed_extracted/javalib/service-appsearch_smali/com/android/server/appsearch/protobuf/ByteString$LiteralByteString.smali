.class Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;
.super Lcom/android/server/appsearch/protobuf/ByteString$LeafByteString;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/appsearch/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LiteralByteString"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final bytes:[B


# direct methods
.method public constructor <init>([B)V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/ByteString$LeafByteString;-><init>(I)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public byteAt(I)B
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 2
    .line 3
    aget-byte p0, p0, p1

    .line 4
    .line 5
    return p0
.end method

.method public copyToInternal([BI)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 3
    .line 4
    invoke-static {p0, v0, p1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    .line 1
    if-ne p1, p0, :cond_3

    .line 2
    .line 3
    goto :goto_62

    .line 4
    :cond_3
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 5
    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    goto :goto_5b

    .line 9
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    move-object v1, p1

    .line 14
    check-cast v1, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 15
    .line 16
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eq v0, v1, :cond_16

    .line 21
    .line 22
    goto :goto_5b

    .line 23
    :cond_16
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_1d

    .line 28
    .line 29
    goto :goto_62

    .line 30
    :cond_1d
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 31
    .line 32
    if-eqz v0, :cond_9f

    .line 33
    .line 34
    check-cast p1, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->peekCachedHashCode()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/ByteString;->peekCachedHashCode()I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v0, :cond_32

    .line 45
    .line 46
    if-eqz v1, :cond_32

    .line 47
    .line 48
    if-eq v0, v1, :cond_32

    .line 49
    .line 50
    goto :goto_5b

    .line 51
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    if-gt v0, v1, :cond_84

    .line 60
    .line 61
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-gt v0, v1, :cond_64

    .line 66
    .line 67
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 68
    .line 69
    iget-object v2, p1, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 70
    .line 71
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    add-int/2addr v3, v0

    .line 76
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    :goto_53
    if-ge p0, v3, :cond_62

    .line 85
    .line 86
    aget-byte v0, v1, p0

    .line 87
    .line 88
    aget-byte v4, v2, p1

    .line 89
    .line 90
    if-eq v0, v4, :cond_5d

    .line 91
    .line 92
    :goto_5b
    const/4 p0, 0x0

    .line 93
    return p0

    .line 94
    :cond_5d
    add-int/lit8 p0, p0, 0x1

    .line 95
    .line 96
    add-int/lit8 p1, p1, 0x1

    .line 97
    .line 98
    goto :goto_53

    .line 99
    :cond_62
    :goto_62
    const/4 p0, 0x1

    .line 100
    return p0

    .line 101
    :cond_64
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 102
    .line 103
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 104
    .line 105
    .line 106
    move-result p1

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    const-string v2, "Ran off end of other: 0, "

    .line 110
    .line 111
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    const-string v0, ", "

    .line 118
    .line 119
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw p0

    .line 133
    :cond_84
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 134
    .line 135
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 136
    .line 137
    .line 138
    move-result p0

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    .line 140
    .line 141
    const-string v2, "Length too large: "

    .line 142
    .line 143
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    throw p1

    .line 160
    :cond_9f
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 161
    .line 162
    .line 163
    move-result p0

    .line 164
    return p0
.end method

.method public getOffsetIntoBytes()I
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public internalByteAt(I)B
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 2
    .line 3
    aget-byte p0, p0, p1

    .line 4
    .line 5
    return p0
.end method

.method public size()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 2
    .line 3
    array-length p0, p0

    .line 4
    return p0
.end method
