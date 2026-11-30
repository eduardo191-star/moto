.class public final Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;
.super Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/RandomAccess;


# static fields
.field public static final EMPTY_ARRAY:[Ljava/lang/Object;

.field public static final EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;


# instance fields
.field public array:[Ljava/lang/Object;

.field public size:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [Ljava/lang/Object;

    .line 3
    .line 4
    sput-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_ARRAY:[Ljava/lang/Object;

    .line 5
    .line 6
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 7
    .line 8
    invoke-direct {v2, v1, v0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;-><init>([Ljava/lang/Object;IZ)V

    .line 9
    .line 10
    .line 11
    sput-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;IZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 5
    .line 6
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 7
    .line 8
    iput p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .registers 8

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    if-ltz p1, :cond_42

    .line 5
    .line 6
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 7
    .line 8
    if-gt p1, v0, :cond_42

    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 11
    .line 12
    array-length v2, v1

    .line 13
    const/4 v3, 0x1

    .line 14
    if-ge v0, v2, :cond_16

    .line 15
    .line 16
    add-int/lit8 v2, p1, 0x1

    .line 17
    .line 18
    sub-int/2addr v0, p1

    .line 19
    invoke-static {v1, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    .line 21
    .line 22
    goto :goto_33

    .line 23
    :cond_16
    array-length v0, v1

    .line 24
    const/4 v1, 0x2

    .line 25
    const/16 v2, 0xa

    .line 26
    .line 27
    const/4 v4, 0x3

    .line 28
    invoke-static {v0, v4, v1, v3, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    new-array v0, v0, [Ljava/lang/Object;

    .line 33
    .line 34
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    invoke-static {v1, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 41
    .line 42
    add-int/lit8 v2, p1, 0x1

    .line 43
    .line 44
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 45
    .line 46
    sub-int/2addr v4, p1

    .line 47
    invoke-static {v1, p1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    .line 49
    .line 50
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 51
    .line 52
    :goto_33
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 53
    .line 54
    aput-object p2, v0, p1

    .line 55
    .line 56
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 57
    .line 58
    add-int/2addr p1, v3

    .line 59
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 60
    .line 61
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 62
    .line 63
    add-int/2addr p1, v3

    .line 64
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 65
    .line 66
    return-void

    .line 67
    :cond_42
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    .line 68
    .line 69
    const-string v0, "Index:"

    .line 70
    .line 71
    const-string v1, ", Size:"

    .line 72
    .line 73
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 78
    .line 79
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    throw p2
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 7

    .line 90
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 91
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    array-length v2, v1

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1c

    .line 92
    array-length v0, v1

    const/4 v1, 0x2

    const/16 v2, 0xa

    const/4 v4, 0x3

    .line 93
    invoke-static {v0, v4, v1, v3, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v0

    .line 94
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    .line 95
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 96
    :cond_1c
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    aput-object p1, v0, v1

    .line 97
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/2addr p1, v3

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return v3
.end method

.method public final ensureIndexInRange$5(I)V
    .registers 5

    .line 1
    if-ltz p1, :cond_7

    .line 2
    .line 3
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 4
    .line 5
    if-ge p1, v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 9
    .line 10
    const-string v1, "Index:"

    .line 11
    .line 12
    const-string v2, ", Size:"

    .line 13
    .line 14
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 19
    .line 20
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw v0
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->ensureIndexInRange$5(I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 5
    .line 6
    aget-object p0, p0, p1

    .line 7
    .line 8
    return-object p0
.end method

.method public final mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 2
    .line 3
    if-lt p1, v0, :cond_18

    .line 4
    .line 5
    if-nez p1, :cond_9

    .line 6
    .line 7
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_ARRAY:[Ljava/lang/Object;

    .line 8
    .line 9
    goto :goto_f

    .line 10
    :cond_9
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 11
    .line 12
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :goto_f
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 17
    .line 18
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-direct {v0, p1, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;-><init>([Ljava/lang/Object;IZ)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 26
    .line 27
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 28
    .line 29
    .line 30
    throw p0
.end method

.method public final remove(I)Ljava/lang/Object;
    .registers 6

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->ensureIndexInRange$5(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 8
    .line 9
    aget-object v1, v0, p1

    .line 10
    .line 11
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 12
    .line 13
    add-int/lit8 v3, v2, -0x1

    .line 14
    .line 15
    if-ge p1, v3, :cond_18

    .line 16
    .line 17
    add-int/lit8 v3, p1, 0x1

    .line 18
    .line 19
    sub-int/2addr v2, p1

    .line 20
    add-int/lit8 v2, v2, -0x1

    .line 21
    .line 22
    invoke-static {v0, v3, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 23
    .line 24
    .line 25
    :cond_18
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 26
    .line 27
    add-int/lit8 p1, p1, -0x1

    .line 28
    .line 29
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 30
    .line 31
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 32
    .line 33
    add-int/lit8 p1, p1, 0x1

    .line 34
    .line 35
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 36
    .line 37
    return-object v1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->ensureIndexInRange$5(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->array:[Ljava/lang/Object;

    .line 8
    .line 9
    aget-object v1, v0, p1

    .line 10
    .line 11
    aput-object p2, v0, p1

    .line 12
    .line 13
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 14
    .line 15
    add-int/lit8 p1, p1, 0x1

    .line 16
    .line 17
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 18
    .line 19
    return-object v1
.end method

.method public final size()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->size:I

    .line 2
    .line 3
    return p0
.end method
