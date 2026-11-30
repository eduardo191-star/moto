.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;


# instance fields
.field protected memoizedHashCode:I


# direct methods
.method public static addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 9

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    instance-of v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/PrimitiveNonBoxingCollection;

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
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 44
    .line 45
    if-eqz v1, :cond_5e

    .line 46
    .line 47
    move-object v1, p1

    .line 48
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 49
    .line 50
    move-object v2, p1

    .line 51
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 52
    .line 53
    iget v2, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 54
    .line 55
    add-int/2addr v2, v0

    .line 56
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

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
    iput-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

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
    invoke-static {v0, v3, v5, v6, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    goto :goto_4c

    .line 87
    :cond_56
    iget-object v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 88
    .line 89
    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iput-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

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
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->resetListAndThrow(ILjava/util/List;)V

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
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->resetListAndThrow(ILjava/util/List;)V

    .line 154
    .line 155
    .line 156
    throw v2

    .line 157
    :cond_9c
    return-void
.end method


# virtual methods
.method public abstract getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I
.end method

.method public final toByteArray()[B
    .registers 5

    .line 1
    :try_start_0
    move-object v0, p0

    .line 2
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    new-array v0, v0, [B

    .line 10
    .line 11
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->newInstance([B)Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    move-object v2, p0

    .line 16
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 17
    .line 18
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;)V

    .line 19
    .line 20
    .line 21
    iget v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 22
    .line 23
    iget v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 24
    .line 25
    sub-int/2addr v2, v1

    .line 26
    if-nez v2, :cond_1c

    .line 27
    .line 28
    return-object v0

    .line 29
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 30
    .line 31
    const-string v1, "Did not write as much data as expected."

    .line 32
    .line 33
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw v0
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_24} :catch_24

    .line 37
    :catch_24
    move-exception v0

    .line 38
    new-instance v1, Ljava/lang/RuntimeException;

    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    const-string v3, "Serializing "

    .line 51
    .line 52
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    const-string p0, " to a byte array threw an IOException (should never happen)."

    .line 59
    .line 60
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 68
    .line 69
    .line 70
    throw v1
.end method
