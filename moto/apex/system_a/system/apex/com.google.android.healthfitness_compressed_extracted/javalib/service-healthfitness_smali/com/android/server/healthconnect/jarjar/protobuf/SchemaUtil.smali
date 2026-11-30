.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

.field public static final UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

.field public static final UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    :try_start_3
    const-string v1, "com.android.server.healthconnect.jarjar.protobuf.GeneratedMessage"

    .line 5
    .line 6
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    .line 10
    goto :goto_b

    .line 11
    :catchall_a
    move-object v1, v0

    .line 12
    :goto_b
    sput-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 13
    .line 14
    :try_start_d
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_28

    .line 15
    .line 16
    :try_start_f
    const-string v1, "com.android.server.healthconnect.jarjar.protobuf.UnknownFieldSetSchema"

    .line 17
    .line 18
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    move-result-object v1
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_16

    .line 22
    goto :goto_17

    .line 23
    :catchall_16
    move-object v1, v0

    .line 24
    :goto_17
    if-nez v1, :cond_1a

    .line 25
    .line 26
    goto :goto_28

    .line 27
    :cond_1a
    const/4 v2, 0x0

    .line 28
    :try_start_1b
    new-array v2, v2, [Ljava/lang/Class;

    .line 29
    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_28

    .line 39
    .line 40
    move-object v0, v1

    .line 41
    :catchall_28
    :goto_28
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 42
    .line 43
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 49
    .line 50
    return-void
.end method

.method public static computeSizeEnumListNoTag(Ljava/util/List;)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1f

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1e

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    int-to-long v3, v3

    .line 23
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    add-int/2addr v2, v3

    .line 28
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_f

    .line 31
    :cond_1e
    return v2

    .line 32
    :cond_1f
    move v2, v1

    .line 33
    :goto_20
    if-ge v1, v0, :cond_35

    .line 34
    .line 35
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    check-cast v3, Ljava/lang/Integer;

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    int-to-long v3, v3

    .line 46
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    add-int/2addr v2, v3

    .line 51
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    goto :goto_20

    .line 54
    :cond_35
    return v2
.end method

.method public static computeSizeFixed32List(ILjava/util/List;)I
    .registers 2

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-nez p1, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_8
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    add-int/lit8 p0, p0, 0x4

    .line 14
    .line 15
    mul-int/2addr p0, p1

    .line 16
    return p0
.end method

.method public static computeSizeFixed64List(ILjava/util/List;)I
    .registers 2

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-nez p1, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_8
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    add-int/lit8 p0, p0, 0x8

    .line 14
    .line 15
    mul-int/2addr p0, p1

    .line 16
    return p0
.end method

.method public static computeSizeInt32ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1f

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1e

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    int-to-long v3, v3

    .line 23
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    add-int/2addr v2, v3

    .line 28
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_f

    .line 31
    :cond_1e
    return v2

    .line 32
    :cond_1f
    move v2, v1

    .line 33
    :goto_20
    if-ge v1, v0, :cond_35

    .line 34
    .line 35
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    check-cast v3, Ljava/lang/Integer;

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    int-to-long v3, v3

    .line 46
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    add-int/2addr v2, v3

    .line 51
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    goto :goto_20

    .line 54
    :cond_35
    return v2
.end method

.method public static computeSizeInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v2, v3

    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v2

    .line 31
    :cond_1e
    move v2, v1

    .line 32
    :goto_1f
    if-ge v1, v0, :cond_33

    .line 33
    .line 34
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Long;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 41
    .line 42
    .line 43
    move-result-wide v3

    .line 44
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    add-int/2addr v2, v3

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_1f

    .line 52
    :cond_33
    return v2
.end method

.method public static computeSizeSInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v2, v3

    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v2

    .line 31
    :cond_1e
    move v2, v1

    .line 32
    :goto_1f
    if-ge v1, v0, :cond_33

    .line 33
    .line 34
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Integer;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    add-int/2addr v2, v3

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_1f

    .line 52
    :cond_33
    return v2
.end method

.method public static computeSizeSInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v2, v3

    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v2

    .line 31
    :cond_1e
    move v2, v1

    .line 32
    :goto_1f
    if-ge v1, v0, :cond_33

    .line 33
    .line 34
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Long;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 41
    .line 42
    .line 43
    move-result-wide v3

    .line 44
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    add-int/2addr v2, v3

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_1f

    .line 52
    :cond_33
    return v2
.end method

.method public static computeSizeUInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v2, v3

    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v2

    .line 31
    :cond_1e
    move v2, v1

    .line 32
    :goto_1f
    if-ge v1, v0, :cond_33

    .line 33
    .line 34
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Integer;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    add-int/2addr v2, v3

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_1f

    .line 52
    :cond_33
    return v2
.end method

.method public static computeSizeUInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    instance-of v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v2, v3

    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v2

    .line 31
    :cond_1e
    move v2, v1

    .line 32
    :goto_1f
    if-ge v1, v0, :cond_33

    .line 33
    .line 34
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Long;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 41
    .line 42
    .line 43
    move-result-wide v3

    .line 44
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    add-int/2addr v2, v3

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_1f

    .line 52
    :cond_33
    return v2
.end method

.method public static filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 5

    .line 1
    return-object p3
.end method

.method public static mergeUnknownFields(Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 1
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 7
    .line 8
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 9
    .line 10
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 13
    .line 14
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 15
    .line 16
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_16

    .line 21
    .line 22
    goto :goto_75

    .line 23
    :cond_16
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    const/4 v2, 0x0

    .line 28
    if-eqz v1, :cond_47

    .line 29
    .line 30
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 31
    .line 32
    iget v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 33
    .line 34
    add-int/2addr v0, v1

    .line 35
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->tags:[I

    .line 36
    .line 37
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    iget-object v3, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->tags:[I

    .line 42
    .line 43
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 44
    .line 45
    iget v5, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 46
    .line 47
    invoke-static {v3, v2, v1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    .line 49
    .line 50
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 51
    .line 52
    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    iget-object v4, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 57
    .line 58
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 59
    .line 60
    iget p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 61
    .line 62
    invoke-static {v4, v2, v3, p0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    .line 64
    .line 65
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 66
    .line 67
    const/4 p2, 0x1

    .line 68
    invoke-direct {p0, v0, v1, v3, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    .line 69
    .line 70
    .line 71
    goto :goto_75

    .line 72
    :cond_47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_51

    .line 80
    .line 81
    goto :goto_75

    .line 82
    :cond_51
    iget-boolean v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 83
    .line 84
    if-eqz v0, :cond_78

    .line 85
    .line 86
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 87
    .line 88
    iget v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 89
    .line 90
    add-int/2addr v0, v1

    .line 91
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 92
    .line 93
    .line 94
    iget-object v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->tags:[I

    .line 95
    .line 96
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->tags:[I

    .line 97
    .line 98
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 99
    .line 100
    iget v5, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 101
    .line 102
    invoke-static {v1, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    .line 104
    .line 105
    iget-object v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 106
    .line 107
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 108
    .line 109
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 110
    .line 111
    iget p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 112
    .line 113
    invoke-static {v1, v2, v3, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    .line 115
    .line 116
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 117
    .line 118
    :goto_75
    iput-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 119
    .line 120
    return-void

    .line 121
    :cond_78
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 122
    .line 123
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 124
    .line 125
    .line 126
    throw p0
.end method

.method public static safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 1
    if-eq p0, p1, :cond_d

    .line 2
    .line 3
    if-eqz p0, :cond_b

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_b

    .line 10
    .line 11
    goto :goto_d

    .line 12
    :cond_b
    const/4 p0, 0x0

    .line 13
    return p0

    .line 14
    :cond_d
    :goto_d
    const/4 p0, 0x1

    .line 15
    return p0
.end method

.method public static writeBoolList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_a2

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a2

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    const/4 v2, 0x2

    .line 15
    if-eqz v0, :cond_50

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3c

    .line 20
    .line 21
    invoke-virtual {p2, p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v1

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_29

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->array:[Z

    .line 32
    .line 33
    aget-boolean v0, v0, p0

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 36
    .line 37
    add-int/lit8 p3, p3, 0x1

    .line 38
    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    if-gez v1, :cond_a2

    .line 46
    .line 47
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->array:[Z

    .line 51
    .line 52
    aget-boolean p0, p0, v1

    .line 53
    .line 54
    int-to-byte p0, p0

    .line 55
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 56
    .line 57
    .line 58
    add-int/lit8 v1, v1, 0x1

    .line 59
    .line 60
    goto :goto_2c

    .line 61
    :cond_3c
    move p3, v1

    .line 62
    :goto_3d
    if-gez p3, :cond_a2

    .line 63
    .line 64
    invoke-virtual {p1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 65
    .line 66
    .line 67
    iget-object v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->array:[Z

    .line 68
    .line 69
    aget-boolean v0, v0, p3

    .line 70
    .line 71
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 72
    .line 73
    .line 74
    int-to-byte v0, v0

    .line 75
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 76
    .line 77
    .line 78
    add-int/lit8 p3, p3, 0x1

    .line 79
    .line 80
    goto :goto_3d

    .line 81
    :cond_50
    if-eqz p3, :cond_87

    .line 82
    .line 83
    invoke-virtual {p2, p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 84
    .line 85
    .line 86
    move p0, v1

    .line 87
    move p3, p0

    .line 88
    :goto_57
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 89
    .line 90
    .line 91
    move-result v0

    .line 92
    if-ge p0, v0, :cond_6d

    .line 93
    .line 94
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    check-cast v0, Ljava/lang/Boolean;

    .line 99
    .line 100
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 104
    .line 105
    add-int/lit8 p3, p3, 0x1

    .line 106
    .line 107
    add-int/lit8 p0, p0, 0x1

    .line 108
    .line 109
    goto :goto_57

    .line 110
    :cond_6d
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 111
    .line 112
    .line 113
    :goto_70
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 114
    .line 115
    .line 116
    move-result p0

    .line 117
    if-ge v1, p0, :cond_a2

    .line 118
    .line 119
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    check-cast p0, Ljava/lang/Boolean;

    .line 124
    .line 125
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 126
    .line 127
    .line 128
    move-result p0

    .line 129
    int-to-byte p0, p0

    .line 130
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 131
    .line 132
    .line 133
    add-int/lit8 v1, v1, 0x1

    .line 134
    .line 135
    goto :goto_70

    .line 136
    :cond_87
    move p3, v1

    .line 137
    :goto_88
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    if-ge p3, v0, :cond_a2

    .line 142
    .line 143
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    check-cast v0, Ljava/lang/Boolean;

    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 150
    .line 151
    .line 152
    move-result v0

    .line 153
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 154
    .line 155
    .line 156
    int-to-byte v0, v0

    .line 157
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 158
    .line 159
    .line 160
    add-int/lit8 p3, p3, 0x1

    .line 161
    .line 162
    goto :goto_88

    .line 163
    :cond_a2
    return-void
.end method

.method public static writeDoubleList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_a6

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a6

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_52

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3f

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_29

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    .line 32
    .line 33
    aget-wide v0, v0, p0

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 36
    .line 37
    add-int/lit8 p3, p3, 0x8

    .line 38
    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    if-gez v2, :cond_a6

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    .line 51
    .line 52
    aget-wide v0, p0, v2

    .line 53
    .line 54
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 55
    .line 56
    .line 57
    move-result-wide v0

    .line 58
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    goto :goto_2c

    .line 64
    :cond_3f
    :goto_3f
    if-gez v2, :cond_a6

    .line 65
    .line 66
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 67
    .line 68
    .line 69
    iget-object p3, p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    .line 70
    .line 71
    aget-wide v0, p3, v2

    .line 72
    .line 73
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 74
    .line 75
    .line 76
    move-result-wide v0

    .line 77
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 78
    .line 79
    .line 80
    add-int/lit8 v2, v2, 0x1

    .line 81
    .line 82
    goto :goto_3f

    .line 83
    :cond_52
    if-eqz p3, :cond_8c

    .line 84
    .line 85
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 86
    .line 87
    .line 88
    move p0, v2

    .line 89
    move p3, p0

    .line 90
    :goto_59
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-ge p0, v0, :cond_6f

    .line 95
    .line 96
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Ljava/lang/Double;

    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 106
    .line 107
    add-int/lit8 p3, p3, 0x8

    .line 108
    .line 109
    add-int/lit8 p0, p0, 0x1

    .line 110
    .line 111
    goto :goto_59

    .line 112
    :cond_6f
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 113
    .line 114
    .line 115
    :goto_72
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-ge v2, p0, :cond_a6

    .line 120
    .line 121
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    check-cast p0, Ljava/lang/Double;

    .line 126
    .line 127
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 128
    .line 129
    .line 130
    move-result-wide v0

    .line 131
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 132
    .line 133
    .line 134
    move-result-wide v0

    .line 135
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_72

    .line 141
    :cond_8c
    :goto_8c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 142
    .line 143
    .line 144
    move-result p3

    .line 145
    if-ge v2, p3, :cond_a6

    .line 146
    .line 147
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p3

    .line 151
    check-cast p3, Ljava/lang/Double;

    .line 152
    .line 153
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    .line 154
    .line 155
    .line 156
    move-result-wide v0

    .line 157
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 158
    .line 159
    .line 160
    move-result-wide v0

    .line 161
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 162
    .line 163
    .line 164
    add-int/lit8 v2, v2, 0x1

    .line 165
    .line 166
    goto :goto_8c

    .line 167
    :cond_a6
    return-void
.end method

.method public static writeEnumList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_92

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_92

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_43

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_37

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_28

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    int-to-long v0, v0

    .line 33
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    add-int/2addr p3, v0

    .line 38
    add-int/lit8 p0, p0, 0x1

    .line 39
    .line 40
    goto :goto_19

    .line 41
    :cond_28
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 42
    .line 43
    .line 44
    :goto_2b
    if-gez v2, :cond_92

    .line 45
    .line 46
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 51
    .line 52
    .line 53
    add-int/lit8 v2, v2, 0x1

    .line 54
    .line 55
    goto :goto_2b

    .line 56
    :cond_37
    :goto_37
    if-gez v2, :cond_92

    .line 57
    .line 58
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 59
    .line 60
    .line 61
    move-result p3

    .line 62
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 63
    .line 64
    .line 65
    add-int/lit8 v2, v2, 0x1

    .line 66
    .line 67
    goto :goto_37

    .line 68
    :cond_43
    if-eqz p3, :cond_7c

    .line 69
    .line 70
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 71
    .line 72
    .line 73
    move p0, v2

    .line 74
    move p3, p0

    .line 75
    :goto_4a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-ge p0, v0, :cond_63

    .line 80
    .line 81
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    check-cast v0, Ljava/lang/Integer;

    .line 86
    .line 87
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    int-to-long v0, v0

    .line 92
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    add-int/2addr p3, v0

    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4a

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 101
    .line 102
    .line 103
    :goto_66
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    if-ge v2, p0, :cond_92

    .line 108
    .line 109
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    check-cast p0, Ljava/lang/Integer;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 120
    .line 121
    .line 122
    add-int/lit8 v2, v2, 0x1

    .line 123
    .line 124
    goto :goto_66

    .line 125
    :cond_7c
    :goto_7c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 126
    .line 127
    .line 128
    move-result p3

    .line 129
    if-ge v2, p3, :cond_92

    .line 130
    .line 131
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p3

    .line 135
    check-cast p3, Ljava/lang/Integer;

    .line 136
    .line 137
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 138
    .line 139
    .line 140
    move-result p3

    .line 141
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 142
    .line 143
    .line 144
    add-int/lit8 v2, v2, 0x1

    .line 145
    .line 146
    goto :goto_7c

    .line 147
    :cond_92
    return-void
.end method

.method public static writeFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_8c

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_8c

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_40

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_34

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_25

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 32
    .line 33
    add-int/lit8 p3, p3, 0x4

    .line 34
    .line 35
    add-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    goto :goto_19

    .line 38
    :cond_25
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 39
    .line 40
    .line 41
    :goto_28
    if-gez v2, :cond_8c

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 48
    .line 49
    .line 50
    add-int/lit8 v2, v2, 0x1

    .line 51
    .line 52
    goto :goto_28

    .line 53
    :cond_34
    :goto_34
    if-gez v2, :cond_8c

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_34

    .line 65
    :cond_40
    if-eqz p3, :cond_76

    .line 66
    .line 67
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 68
    .line 69
    .line 70
    move p0, v2

    .line 71
    move p3, p0

    .line 72
    :goto_47
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-ge p0, v0, :cond_5d

    .line 77
    .line 78
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Ljava/lang/Integer;

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 88
    .line 89
    add-int/lit8 p3, p3, 0x4

    .line 90
    .line 91
    add-int/lit8 p0, p0, 0x1

    .line 92
    .line 93
    goto :goto_47

    .line 94
    :cond_5d
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 95
    .line 96
    .line 97
    :goto_60
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    if-ge v2, p0, :cond_8c

    .line 102
    .line 103
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    check-cast p0, Ljava/lang/Integer;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_60

    .line 119
    :cond_76
    :goto_76
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    if-ge v2, p3, :cond_8c

    .line 124
    .line 125
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    check-cast p3, Ljava/lang/Integer;

    .line 130
    .line 131
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_76

    .line 141
    :cond_8c
    return-void
.end method

.method public static writeFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_8c

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_8c

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_40

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_34

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_25

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 29
    .line 30
    .line 31
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 32
    .line 33
    add-int/lit8 p3, p3, 0x8

    .line 34
    .line 35
    add-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    goto :goto_19

    .line 38
    :cond_25
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 39
    .line 40
    .line 41
    :goto_28
    if-gez v2, :cond_8c

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 44
    .line 45
    .line 46
    move-result-wide v0

    .line 47
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 48
    .line 49
    .line 50
    add-int/lit8 v2, v2, 0x1

    .line 51
    .line 52
    goto :goto_28

    .line 53
    :cond_34
    :goto_34
    if-gez v2, :cond_8c

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 56
    .line 57
    .line 58
    move-result-wide v0

    .line 59
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_34

    .line 65
    :cond_40
    if-eqz p3, :cond_76

    .line 66
    .line 67
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 68
    .line 69
    .line 70
    move p0, v2

    .line 71
    move p3, p0

    .line 72
    :goto_47
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-ge p0, v0, :cond_5d

    .line 77
    .line 78
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Ljava/lang/Long;

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 88
    .line 89
    add-int/lit8 p3, p3, 0x8

    .line 90
    .line 91
    add-int/lit8 p0, p0, 0x1

    .line 92
    .line 93
    goto :goto_47

    .line 94
    :cond_5d
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 95
    .line 96
    .line 97
    :goto_60
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    if-ge v2, p0, :cond_8c

    .line 102
    .line 103
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    check-cast p0, Ljava/lang/Long;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 110
    .line 111
    .line 112
    move-result-wide v0

    .line 113
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_60

    .line 119
    :cond_76
    :goto_76
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    if-ge v2, p3, :cond_8c

    .line 124
    .line 125
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    check-cast p3, Ljava/lang/Long;

    .line 130
    .line 131
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 132
    .line 133
    .line 134
    move-result-wide v0

    .line 135
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_76

    .line 141
    :cond_8c
    return-void
.end method

.method public static writeFloatList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_a6

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a6

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_52

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3f

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_29

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    .line 32
    .line 33
    aget v0, v0, p0

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 36
    .line 37
    add-int/lit8 p3, p3, 0x4

    .line 38
    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    if-gez v2, :cond_a6

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    .line 51
    .line 52
    aget p0, p0, v2

    .line 53
    .line 54
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    goto :goto_2c

    .line 64
    :cond_3f
    :goto_3f
    if-gez v2, :cond_a6

    .line 65
    .line 66
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 67
    .line 68
    .line 69
    iget-object p3, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    .line 70
    .line 71
    aget p3, p3, v2

    .line 72
    .line 73
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 74
    .line 75
    .line 76
    move-result p3

    .line 77
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 78
    .line 79
    .line 80
    add-int/lit8 v2, v2, 0x1

    .line 81
    .line 82
    goto :goto_3f

    .line 83
    :cond_52
    if-eqz p3, :cond_8c

    .line 84
    .line 85
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 86
    .line 87
    .line 88
    move p0, v2

    .line 89
    move p3, p0

    .line 90
    :goto_59
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-ge p0, v0, :cond_6f

    .line 95
    .line 96
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Ljava/lang/Float;

    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 106
    .line 107
    add-int/lit8 p3, p3, 0x4

    .line 108
    .line 109
    add-int/lit8 p0, p0, 0x1

    .line 110
    .line 111
    goto :goto_59

    .line 112
    :cond_6f
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 113
    .line 114
    .line 115
    :goto_72
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-ge v2, p0, :cond_a6

    .line 120
    .line 121
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    check-cast p0, Ljava/lang/Float;

    .line 126
    .line 127
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    .line 128
    .line 129
    .line 130
    move-result p0

    .line 131
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 132
    .line 133
    .line 134
    move-result p0

    .line 135
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_72

    .line 141
    :cond_8c
    :goto_8c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 142
    .line 143
    .line 144
    move-result p3

    .line 145
    if-ge v2, p3, :cond_a6

    .line 146
    .line 147
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p3

    .line 151
    check-cast p3, Ljava/lang/Float;

    .line 152
    .line 153
    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    .line 154
    .line 155
    .line 156
    move-result p3

    .line 157
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 158
    .line 159
    .line 160
    move-result p3

    .line 161
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 162
    .line 163
    .line 164
    add-int/lit8 v2, v2, 0x1

    .line 165
    .line 166
    goto :goto_8c

    .line 167
    :cond_a6
    return-void
.end method

.method public static writeInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_92

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_92

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_43

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_37

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_28

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    int-to-long v0, v0

    .line 33
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    add-int/2addr p3, v0

    .line 38
    add-int/lit8 p0, p0, 0x1

    .line 39
    .line 40
    goto :goto_19

    .line 41
    :cond_28
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 42
    .line 43
    .line 44
    :goto_2b
    if-gez v2, :cond_92

    .line 45
    .line 46
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 51
    .line 52
    .line 53
    add-int/lit8 v2, v2, 0x1

    .line 54
    .line 55
    goto :goto_2b

    .line 56
    :cond_37
    :goto_37
    if-gez v2, :cond_92

    .line 57
    .line 58
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 59
    .line 60
    .line 61
    move-result p3

    .line 62
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 63
    .line 64
    .line 65
    add-int/lit8 v2, v2, 0x1

    .line 66
    .line 67
    goto :goto_37

    .line 68
    :cond_43
    if-eqz p3, :cond_7c

    .line 69
    .line 70
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 71
    .line 72
    .line 73
    move p0, v2

    .line 74
    move p3, p0

    .line 75
    :goto_4a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-ge p0, v0, :cond_63

    .line 80
    .line 81
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    check-cast v0, Ljava/lang/Integer;

    .line 86
    .line 87
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    int-to-long v0, v0

    .line 92
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    add-int/2addr p3, v0

    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4a

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 101
    .line 102
    .line 103
    :goto_66
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    if-ge v2, p0, :cond_92

    .line 108
    .line 109
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    check-cast p0, Ljava/lang/Integer;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 120
    .line 121
    .line 122
    add-int/lit8 v2, v2, 0x1

    .line 123
    .line 124
    goto :goto_66

    .line 125
    :cond_7c
    :goto_7c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 126
    .line 127
    .line 128
    move-result p3

    .line 129
    if-ge v2, p3, :cond_92

    .line 130
    .line 131
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p3

    .line 135
    check-cast p3, Ljava/lang/Integer;

    .line 136
    .line 137
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 138
    .line 139
    .line 140
    move-result p3

    .line 141
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 142
    .line 143
    .line 144
    add-int/lit8 v2, v2, 0x1

    .line 145
    .line 146
    goto :goto_7c

    .line 147
    :cond_92
    return-void
.end method

.method public static writeInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_90

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_90

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_42

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_36

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_27

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    add-int/2addr p3, v0

    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    if-gez v2, :cond_90

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 46
    .line 47
    .line 48
    move-result-wide v0

    .line 49
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 50
    .line 51
    .line 52
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_2a

    .line 55
    :cond_36
    :goto_36
    if-gez v2, :cond_90

    .line 56
    .line 57
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 58
    .line 59
    .line 60
    move-result-wide v0

    .line 61
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 62
    .line 63
    .line 64
    add-int/lit8 v2, v2, 0x1

    .line 65
    .line 66
    goto :goto_36

    .line 67
    :cond_42
    if-eqz p3, :cond_7a

    .line 68
    .line 69
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 70
    .line 71
    .line 72
    move p0, v2

    .line 73
    move p3, p0

    .line 74
    :goto_49
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-ge p0, v0, :cond_61

    .line 79
    .line 80
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Long;

    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 87
    .line 88
    .line 89
    move-result-wide v0

    .line 90
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    add-int/2addr p3, v0

    .line 95
    add-int/lit8 p0, p0, 0x1

    .line 96
    .line 97
    goto :goto_49

    .line 98
    :cond_61
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 99
    .line 100
    .line 101
    :goto_64
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 102
    .line 103
    .line 104
    move-result p0

    .line 105
    if-ge v2, p0, :cond_90

    .line 106
    .line 107
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    check-cast p0, Ljava/lang/Long;

    .line 112
    .line 113
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v0

    .line 117
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 118
    .line 119
    .line 120
    add-int/lit8 v2, v2, 0x1

    .line 121
    .line 122
    goto :goto_64

    .line 123
    :cond_7a
    :goto_7a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 124
    .line 125
    .line 126
    move-result p3

    .line 127
    if-ge v2, p3, :cond_90

    .line 128
    .line 129
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p3

    .line 133
    check-cast p3, Ljava/lang/Long;

    .line 134
    .line 135
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 136
    .line 137
    .line 138
    move-result-wide v0

    .line 139
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 140
    .line 141
    .line 142
    add-int/lit8 v2, v2, 0x1

    .line 143
    .line 144
    goto :goto_7a

    .line 145
    :cond_90
    return-void
.end method

.method public static writeSFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_8c

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_8c

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_40

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_34

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_25

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 32
    .line 33
    add-int/lit8 p3, p3, 0x4

    .line 34
    .line 35
    add-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    goto :goto_19

    .line 38
    :cond_25
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 39
    .line 40
    .line 41
    :goto_28
    if-gez v2, :cond_8c

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 48
    .line 49
    .line 50
    add-int/lit8 v2, v2, 0x1

    .line 51
    .line 52
    goto :goto_28

    .line 53
    :cond_34
    :goto_34
    if-gez v2, :cond_8c

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_34

    .line 65
    :cond_40
    if-eqz p3, :cond_76

    .line 66
    .line 67
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 68
    .line 69
    .line 70
    move p0, v2

    .line 71
    move p3, p0

    .line 72
    :goto_47
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-ge p0, v0, :cond_5d

    .line 77
    .line 78
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Ljava/lang/Integer;

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 88
    .line 89
    add-int/lit8 p3, p3, 0x4

    .line 90
    .line 91
    add-int/lit8 p0, p0, 0x1

    .line 92
    .line 93
    goto :goto_47

    .line 94
    :cond_5d
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 95
    .line 96
    .line 97
    :goto_60
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    if-ge v2, p0, :cond_8c

    .line 102
    .line 103
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    check-cast p0, Ljava/lang/Integer;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_60

    .line 119
    :cond_76
    :goto_76
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    if-ge v2, p3, :cond_8c

    .line 124
    .line 125
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    check-cast p3, Ljava/lang/Integer;

    .line 130
    .line 131
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_76

    .line 141
    :cond_8c
    return-void
.end method

.method public static writeSFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_8c

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_8c

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_40

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_34

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_25

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 29
    .line 30
    .line 31
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 32
    .line 33
    add-int/lit8 p3, p3, 0x8

    .line 34
    .line 35
    add-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    goto :goto_19

    .line 38
    :cond_25
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 39
    .line 40
    .line 41
    :goto_28
    if-gez v2, :cond_8c

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 44
    .line 45
    .line 46
    move-result-wide v0

    .line 47
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 48
    .line 49
    .line 50
    add-int/lit8 v2, v2, 0x1

    .line 51
    .line 52
    goto :goto_28

    .line 53
    :cond_34
    :goto_34
    if-gez v2, :cond_8c

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 56
    .line 57
    .line 58
    move-result-wide v0

    .line 59
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_34

    .line 65
    :cond_40
    if-eqz p3, :cond_76

    .line 66
    .line 67
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 68
    .line 69
    .line 70
    move p0, v2

    .line 71
    move p3, p0

    .line 72
    :goto_47
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-ge p0, v0, :cond_5d

    .line 77
    .line 78
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Ljava/lang/Long;

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 88
    .line 89
    add-int/lit8 p3, p3, 0x8

    .line 90
    .line 91
    add-int/lit8 p0, p0, 0x1

    .line 92
    .line 93
    goto :goto_47

    .line 94
    :cond_5d
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 95
    .line 96
    .line 97
    :goto_60
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    if-ge v2, p0, :cond_8c

    .line 102
    .line 103
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    check-cast p0, Ljava/lang/Long;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 110
    .line 111
    .line 112
    move-result-wide v0

    .line 113
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_60

    .line 119
    :cond_76
    :goto_76
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    if-ge v2, p3, :cond_8c

    .line 124
    .line 125
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    check-cast p3, Ljava/lang/Long;

    .line 130
    .line 131
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 132
    .line 133
    .line 134
    move-result-wide v0

    .line 135
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 136
    .line 137
    .line 138
    add-int/lit8 v2, v2, 0x1

    .line 139
    .line 140
    goto :goto_76

    .line 141
    :cond_8c
    return-void
.end method

.method public static writeSInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_a4

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a4

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_4c

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3b

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_27

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    add-int/2addr p3, v0

    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    if-gez v2, :cond_a4

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    shl-int/lit8 p3, p0, 0x1

    .line 50
    .line 51
    shr-int/lit8 p0, p0, 0x1f

    .line 52
    .line 53
    xor-int/2addr p0, p3

    .line 54
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 55
    .line 56
    .line 57
    add-int/lit8 v2, v2, 0x1

    .line 58
    .line 59
    goto :goto_2a

    .line 60
    :cond_3b
    :goto_3b
    if-gez v2, :cond_a4

    .line 61
    .line 62
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 63
    .line 64
    .line 65
    move-result p3

    .line 66
    shl-int/lit8 v0, p3, 0x1

    .line 67
    .line 68
    shr-int/lit8 p3, p3, 0x1f

    .line 69
    .line 70
    xor-int/2addr p3, v0

    .line 71
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 72
    .line 73
    .line 74
    add-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    goto :goto_3b

    .line 77
    :cond_4c
    if-eqz p3, :cond_89

    .line 78
    .line 79
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 80
    .line 81
    .line 82
    move p0, v2

    .line 83
    move p3, p0

    .line 84
    :goto_53
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    if-ge p0, v0, :cond_6b

    .line 89
    .line 90
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    check-cast v0, Ljava/lang/Integer;

    .line 95
    .line 96
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 101
    .line 102
    .line 103
    move-result v0

    .line 104
    add-int/2addr p3, v0

    .line 105
    add-int/lit8 p0, p0, 0x1

    .line 106
    .line 107
    goto :goto_53

    .line 108
    :cond_6b
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 109
    .line 110
    .line 111
    :goto_6e
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 112
    .line 113
    .line 114
    move-result p0

    .line 115
    if-ge v2, p0, :cond_a4

    .line 116
    .line 117
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    check-cast p0, Ljava/lang/Integer;

    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 124
    .line 125
    .line 126
    move-result p0

    .line 127
    shl-int/lit8 p3, p0, 0x1

    .line 128
    .line 129
    shr-int/lit8 p0, p0, 0x1f

    .line 130
    .line 131
    xor-int/2addr p0, p3

    .line 132
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 133
    .line 134
    .line 135
    add-int/lit8 v2, v2, 0x1

    .line 136
    .line 137
    goto :goto_6e

    .line 138
    :cond_89
    :goto_89
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 139
    .line 140
    .line 141
    move-result p3

    .line 142
    if-ge v2, p3, :cond_a4

    .line 143
    .line 144
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object p3

    .line 148
    check-cast p3, Ljava/lang/Integer;

    .line 149
    .line 150
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 151
    .line 152
    .line 153
    move-result p3

    .line 154
    shl-int/lit8 v0, p3, 0x1

    .line 155
    .line 156
    shr-int/lit8 p3, p3, 0x1f

    .line 157
    .line 158
    xor-int/2addr p3, v0

    .line 159
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 160
    .line 161
    .line 162
    add-int/lit8 v2, v2, 0x1

    .line 163
    .line 164
    goto :goto_89

    .line 165
    :cond_a4
    return-void
.end method

.method public static writeSInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 13

    .line 1
    if-eqz p1, :cond_a3

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a3

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 12
    .line 13
    const/16 v1, 0x3f

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    const/4 v3, 0x2

    .line 17
    const/4 v4, 0x0

    .line 18
    if-eqz v0, :cond_4d

    .line 19
    .line 20
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 21
    .line 22
    if-eqz p3, :cond_3d

    .line 23
    .line 24
    invoke-virtual {p2, p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 25
    .line 26
    .line 27
    move p0, v4

    .line 28
    move p3, p0

    .line 29
    :goto_1c
    if-gez p0, :cond_2a

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 32
    .line 33
    .line 34
    move-result-wide v5

    .line 35
    invoke-static {v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    add-int/2addr p3, v0

    .line 40
    add-int/lit8 p0, p0, 0x1

    .line 41
    .line 42
    goto :goto_1c

    .line 43
    :cond_2a
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 44
    .line 45
    .line 46
    :goto_2d
    if-gez v4, :cond_a3

    .line 47
    .line 48
    invoke-virtual {p1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 49
    .line 50
    .line 51
    move-result-wide v5

    .line 52
    shl-long v7, v5, v2

    .line 53
    .line 54
    shr-long/2addr v5, v1

    .line 55
    xor-long/2addr v5, v7

    .line 56
    invoke-virtual {p2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 57
    .line 58
    .line 59
    add-int/lit8 v4, v4, 0x1

    .line 60
    .line 61
    goto :goto_2d

    .line 62
    :cond_3d
    :goto_3d
    if-gez v4, :cond_a3

    .line 63
    .line 64
    invoke-virtual {p1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 65
    .line 66
    .line 67
    move-result-wide v5

    .line 68
    shl-long v7, v5, v2

    .line 69
    .line 70
    shr-long/2addr v5, v1

    .line 71
    xor-long/2addr v5, v7

    .line 72
    invoke-virtual {p2, p0, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 73
    .line 74
    .line 75
    add-int/lit8 v4, v4, 0x1

    .line 76
    .line 77
    goto :goto_3d

    .line 78
    :cond_4d
    if-eqz p3, :cond_89

    .line 79
    .line 80
    invoke-virtual {p2, p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 81
    .line 82
    .line 83
    move p0, v4

    .line 84
    move p3, p0

    .line 85
    :goto_54
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    if-ge p0, v0, :cond_6c

    .line 90
    .line 91
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    check-cast v0, Ljava/lang/Long;

    .line 96
    .line 97
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 98
    .line 99
    .line 100
    move-result-wide v5

    .line 101
    invoke-static {v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    add-int/2addr p3, v0

    .line 106
    add-int/lit8 p0, p0, 0x1

    .line 107
    .line 108
    goto :goto_54

    .line 109
    :cond_6c
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 110
    .line 111
    .line 112
    :goto_6f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 113
    .line 114
    .line 115
    move-result p0

    .line 116
    if-ge v4, p0, :cond_a3

    .line 117
    .line 118
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    check-cast p0, Ljava/lang/Long;

    .line 123
    .line 124
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 125
    .line 126
    .line 127
    move-result-wide v5

    .line 128
    shl-long v7, v5, v2

    .line 129
    .line 130
    shr-long/2addr v5, v1

    .line 131
    xor-long/2addr v5, v7

    .line 132
    invoke-virtual {p2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 133
    .line 134
    .line 135
    add-int/lit8 v4, v4, 0x1

    .line 136
    .line 137
    goto :goto_6f

    .line 138
    :cond_89
    :goto_89
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 139
    .line 140
    .line 141
    move-result p3

    .line 142
    if-ge v4, p3, :cond_a3

    .line 143
    .line 144
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object p3

    .line 148
    check-cast p3, Ljava/lang/Long;

    .line 149
    .line 150
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 151
    .line 152
    .line 153
    move-result-wide v5

    .line 154
    shl-long v7, v5, v2

    .line 155
    .line 156
    shr-long/2addr v5, v1

    .line 157
    xor-long/2addr v5, v7

    .line 158
    invoke-virtual {p2, p0, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 159
    .line 160
    .line 161
    add-int/lit8 v4, v4, 0x1

    .line 162
    .line 163
    goto :goto_89

    .line 164
    :cond_a3
    return-void
.end method

.method public static writeUInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_90

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_90

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_42

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_36

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_27

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    add-int/2addr p3, v0

    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    if-gez v2, :cond_90

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 50
    .line 51
    .line 52
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_2a

    .line 55
    :cond_36
    :goto_36
    if-gez v2, :cond_90

    .line 56
    .line 57
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->getInt(I)I

    .line 58
    .line 59
    .line 60
    move-result p3

    .line 61
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 62
    .line 63
    .line 64
    add-int/lit8 v2, v2, 0x1

    .line 65
    .line 66
    goto :goto_36

    .line 67
    :cond_42
    if-eqz p3, :cond_7a

    .line 68
    .line 69
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 70
    .line 71
    .line 72
    move p0, v2

    .line 73
    move p3, p0

    .line 74
    :goto_49
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-ge p0, v0, :cond_61

    .line 79
    .line 80
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Integer;

    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    add-int/2addr p3, v0

    .line 95
    add-int/lit8 p0, p0, 0x1

    .line 96
    .line 97
    goto :goto_49

    .line 98
    :cond_61
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 99
    .line 100
    .line 101
    :goto_64
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 102
    .line 103
    .line 104
    move-result p0

    .line 105
    if-ge v2, p0, :cond_90

    .line 106
    .line 107
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    check-cast p0, Ljava/lang/Integer;

    .line 112
    .line 113
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 114
    .line 115
    .line 116
    move-result p0

    .line 117
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 118
    .line 119
    .line 120
    add-int/lit8 v2, v2, 0x1

    .line 121
    .line 122
    goto :goto_64

    .line 123
    :cond_7a
    :goto_7a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 124
    .line 125
    .line 126
    move-result p3

    .line 127
    if-ge v2, p3, :cond_90

    .line 128
    .line 129
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p3

    .line 133
    check-cast p3, Ljava/lang/Integer;

    .line 134
    .line 135
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 136
    .line 137
    .line 138
    move-result p3

    .line 139
    invoke-virtual {p2, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 140
    .line 141
    .line 142
    add-int/lit8 v2, v2, 0x1

    .line 143
    .line 144
    goto :goto_7a

    .line 145
    :cond_90
    return-void
.end method

.method public static writeUInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_90

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_90

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_42

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_36

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    if-gez p0, :cond_27

    .line 27
    .line 28
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    add-int/2addr p3, v0

    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    if-gez v2, :cond_90

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 46
    .line 47
    .line 48
    move-result-wide v0

    .line 49
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 50
    .line 51
    .line 52
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_2a

    .line 55
    :cond_36
    :goto_36
    if-gez v2, :cond_90

    .line 56
    .line 57
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->getLong(I)J

    .line 58
    .line 59
    .line 60
    move-result-wide v0

    .line 61
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 62
    .line 63
    .line 64
    add-int/lit8 v2, v2, 0x1

    .line 65
    .line 66
    goto :goto_36

    .line 67
    :cond_42
    if-eqz p3, :cond_7a

    .line 68
    .line 69
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 70
    .line 71
    .line 72
    move p0, v2

    .line 73
    move p3, p0

    .line 74
    :goto_49
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-ge p0, v0, :cond_61

    .line 79
    .line 80
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Long;

    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 87
    .line 88
    .line 89
    move-result-wide v0

    .line 90
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    add-int/2addr p3, v0

    .line 95
    add-int/lit8 p0, p0, 0x1

    .line 96
    .line 97
    goto :goto_49

    .line 98
    :cond_61
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 99
    .line 100
    .line 101
    :goto_64
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 102
    .line 103
    .line 104
    move-result p0

    .line 105
    if-ge v2, p0, :cond_90

    .line 106
    .line 107
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    check-cast p0, Ljava/lang/Long;

    .line 112
    .line 113
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v0

    .line 117
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 118
    .line 119
    .line 120
    add-int/lit8 v2, v2, 0x1

    .line 121
    .line 122
    goto :goto_64

    .line 123
    :cond_7a
    :goto_7a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 124
    .line 125
    .line 126
    move-result p3

    .line 127
    if-ge v2, p3, :cond_90

    .line 128
    .line 129
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p3

    .line 133
    check-cast p3, Ljava/lang/Long;

    .line 134
    .line 135
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 136
    .line 137
    .line 138
    move-result-wide v0

    .line 139
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 140
    .line 141
    .line 142
    add-int/lit8 v2, v2, 0x1

    .line 143
    .line 144
    goto :goto_7a

    .line 145
    :cond_90
    return-void
.end method
