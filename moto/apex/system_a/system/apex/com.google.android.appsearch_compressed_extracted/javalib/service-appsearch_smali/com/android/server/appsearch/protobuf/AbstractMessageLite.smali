.class public abstract Lcom/android/server/appsearch/protobuf/AbstractMessageLite;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/MessageLite;


# instance fields
.field protected memoizedHashCode:I


# direct methods
.method public static addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 9

    .line 1
    sget-object v0, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    instance-of v0, p0, Lcom/android/server/appsearch/protobuf/PrimitiveNonBoxingCollection;

    .line 7
    .line 8
    if-eqz v0, :cond_f

    .line 9
    .line 10
    check-cast p0, Ljava/util/Collection;

    .line 11
    .line 12
    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    instance-of v0, p0, Ljava/util/Collection;

    .line 17
    .line 18
    if-eqz v0, :cond_5e

    .line 19
    .line 20
    move-object v0, p0

    .line 21
    check-cast v0, Ljava/util/Collection;

    .line 22
    .line 23
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    instance-of v1, p1, Ljava/util/ArrayList;

    .line 28
    .line 29
    if-eqz v1, :cond_2a

    .line 30
    .line 31
    move-object v1, p1

    .line 32
    check-cast v1, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    add-int/2addr v2, v0

    .line 39
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 40
    .line 41
    .line 42
    goto :goto_5e

    .line 43
    :cond_2a
    instance-of v1, p1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 44
    .line 45
    if-eqz v1, :cond_5e

    .line 46
    .line 47
    move-object v1, p1

    .line 48
    check-cast v1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 49
    .line 50
    move-object v2, p1

    .line 51
    check-cast v2, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 52
    .line 53
    iget v2, v2, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->size:I

    .line 54
    .line 55
    add-int/2addr v2, v0

    .line 56
    iget-object v0, v1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 57
    .line 58
    array-length v3, v0

    .line 59
    if-gt v2, v3, :cond_3d

    .line 60
    .line 61
    goto :goto_5e

    .line 62
    :cond_3d
    array-length v3, v0

    .line 63
    const/16 v4, 0xa

    .line 64
    .line 65
    if-nez v3, :cond_4b

    .line 66
    .line 67
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    new-array v0, v0, [Ljava/lang/Object;

    .line 72
    .line 73
    iput-object v0, v1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 74
    .line 75
    goto :goto_5e

    .line 76
    :cond_4b
    array-length v0, v0

    .line 77
    :goto_4c
    if-ge v0, v2, :cond_56

    .line 78
    .line 79
    const/4 v3, 0x3

    .line 80
    const/4 v5, 0x2

    .line 81
    const/4 v6, 0x1

    .line 82
    invoke-static {v0, v3, v5, v6, v4}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    goto :goto_4c

    .line 87
    :cond_56
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 88
    .line 89
    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iput-object v0, v1, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 94
    .line 95
    :cond_5e
    :goto_5e
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    instance-of v1, p0, Ljava/util/List;

    .line 100
    .line 101
    const/4 v2, 0x0

    .line 102
    if-eqz v1, :cond_84

    .line 103
    .line 104
    instance-of v1, p0, Ljava/util/RandomAccess;

    .line 105
    .line 106
    if-eqz v1, :cond_84

    .line 107
    .line 108
    check-cast p0, Ljava/util/List;

    .line 109
    .line 110
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    const/4 v3, 0x0

    .line 115
    :goto_72
    if-ge v3, v1, :cond_9c

    .line 116
    .line 117
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    if-eqz v4, :cond_80

    .line 122
    .line 123
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    add-int/lit8 v3, v3, 0x1

    .line 127
    .line 128
    goto :goto_72

    .line 129
    :cond_80
    invoke-static {v0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->resetListAndThrow(ILjava/util/List;)V

    .line 130
    .line 131
    .line 132
    throw v2

    .line 133
    :cond_84
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    :goto_88
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    if-eqz v1, :cond_9c

    .line 142
    .line 143
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    if-eqz v1, :cond_98

    .line 148
    .line 149
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    goto :goto_88

    .line 153
    :cond_98
    invoke-static {v0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->resetListAndThrow(ILjava/util/List;)V

    .line 154
    .line 155
    .line 156
    throw v2

    .line 157
    :cond_9c
    return-void
.end method


# virtual methods
.method public abstract getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I
.end method

.method public final toByteArray()[B
    .registers 5

    .line 1
    :try_start_0
    move-object v0, p0

    .line 2
    check-cast v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 3
    .line 4
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    new-array v1, v1, [B

    .line 9
    .line 10
    invoke-static {v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->newInstance([B)Lcom/android/server/appsearch/protobuf/CodedOutputStream$ArrayEncoder;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/appsearch/protobuf/CodedOutputStream;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_17

    .line 22
    .line 23
    return-object v1

    .line 24
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 25
    .line 26
    const-string v1, "Did not write as much data as expected."

    .line 27
    .line 28
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw v0
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1f} :catch_1f

    .line 32
    :catch_1f
    move-exception v0

    .line 33
    new-instance v1, Ljava/lang/RuntimeException;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    new-instance v2, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-string v3, "Serializing "

    .line 46
    .line 47
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p0, " to a byte array threw an IOException (should never happen)."

    .line 54
    .line 55
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    throw v1
.end method

.method public final writeTo(Ljava/io/OutputStream;)V
    .registers 5

    .line 1
    check-cast p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sget-object v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 8
    .line 9
    const/16 v1, 0x1000

    .line 10
    .line 11
    if-le v0, v1, :cond_d

    .line 12
    .line 13
    move v0, v1

    .line 14
    :cond_d
    new-instance v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    if-ltz v0, :cond_30

    .line 20
    .line 21
    const/16 v2, 0x14

    .line 22
    .line 23
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    new-array v2, v0, [B

    .line 28
    .line 29
    iput-object v2, v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 30
    .line 31
    iput v0, v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->limit:I

    .line 32
    .line 33
    iput-object p1, v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    .line 34
    .line 35
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/appsearch/protobuf/CodedOutputStream;)V

    .line 39
    .line 40
    .line 41
    iget p0, v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 42
    .line 43
    if-lez p0, :cond_2f

    .line 44
    .line 45
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 46
    .line 47
    .line 48
    :cond_2f
    return-void

    .line 49
    :cond_30
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 50
    .line 51
    const-string p1, "bufferSize must be >= 0"

    .line 52
    .line 53
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw p0
.end method
