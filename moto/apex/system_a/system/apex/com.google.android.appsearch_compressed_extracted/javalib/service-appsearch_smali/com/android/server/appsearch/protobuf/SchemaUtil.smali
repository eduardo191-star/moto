.class public abstract Lcom/android/server/appsearch/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

.field public static final UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

.field public static final UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    :try_start_3
    const-string v1, "com.android.server.appsearch.protobuf.GeneratedMessage"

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
    sput-object v1, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 13
    .line 14
    :try_start_d
    sget-object v1, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_28

    .line 15
    .line 16
    :try_start_f
    const-string v1, "com.android.server.appsearch.protobuf.UnknownFieldSetSchema"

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
    check-cast v1, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_28

    .line 39
    .line 40
    move-object v0, v1

    .line 41
    :catchall_28
    :goto_28
    sput-object v0, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 42
    .line 43
    new-instance v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    sput-object v0, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1f

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1e

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    int-to-long v3, v3

    .line 23
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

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
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1f

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1e

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    int-to-long v3, v3

    .line 23
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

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
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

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
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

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
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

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
    instance-of v2, p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 10
    .line 11
    if-eqz v2, :cond_1e

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 14
    .line 15
    move v2, v1

    .line 16
    :goto_f
    if-ge v1, v0, :cond_1d

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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

.method public static filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 12

    .line 1
    if-nez p3, :cond_3

    .line 2
    .line 3
    return-object p4

    .line 4
    :cond_3
    if-eqz p2, :cond_36

    .line 5
    .line 6
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, 0x0

    .line 11
    move v2, v1

    .line 12
    :goto_b
    if-ge v1, v0, :cond_2c

    .line 13
    .line 14
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, Ljava/lang/Integer;

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    invoke-interface {p3, v4}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    if-eqz v5, :cond_25

    .line 29
    .line 30
    if-eq v1, v2, :cond_22

    .line 31
    .line 32
    invoke-interface {p2, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    :cond_22
    add-int/lit8 v2, v2, 0x1

    .line 36
    .line 37
    goto :goto_29

    .line 38
    :cond_25
    invoke-static {p0, p1, v4, p4, p5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p4

    .line 42
    :goto_29
    add-int/lit8 v1, v1, 0x1

    .line 43
    .line 44
    goto :goto_b

    .line 45
    :cond_2c
    if-eq v2, v0, :cond_35

    .line 46
    .line 47
    invoke-interface {p2, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 52
    .line 53
    .line 54
    :cond_35
    return-object p4

    .line 55
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    :cond_3a
    :goto_3a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_58

    .line 64
    .line 65
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Ljava/lang/Integer;

    .line 70
    .line 71
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    invoke-interface {p3, v0}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    .line 76
    .line 77
    .line 78
    move-result v1

    .line 79
    if-nez v1, :cond_3a

    .line 80
    .line 81
    invoke-static {p0, p1, v0, p4, p5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p4

    .line 85
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    .line 86
    .line 87
    .line 88
    goto :goto_3a

    .line 89
    :cond_58
    return-object p4
.end method

.method public static mergeUnknownFields(Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 1
    check-cast p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    check-cast p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 7
    .line 8
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 9
    .line 10
    check-cast p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 13
    .line 14
    sget-object v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 15
    .line 16
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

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
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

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
    iget v0, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 31
    .line 32
    iget v1, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 33
    .line 34
    add-int/2addr v0, v1

    .line 35
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->tags:[I

    .line 36
    .line 37
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    iget-object v3, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->tags:[I

    .line 42
    .line 43
    iget v4, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 44
    .line 45
    iget v5, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 46
    .line 47
    invoke-static {v3, v2, v1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    .line 49
    .line 50
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 51
    .line 52
    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    iget-object v4, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 57
    .line 58
    iget p0, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 59
    .line 60
    iget p2, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 61
    .line 62
    invoke-static {v4, v2, v3, p0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    .line 64
    .line 65
    new-instance p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 66
    .line 67
    const/4 p2, 0x1

    .line 68
    invoke-direct {p0, v0, v1, v3, p2}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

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
    invoke-virtual {p2, v0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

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
    iget-boolean v0, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 83
    .line 84
    if-eqz v0, :cond_78

    .line 85
    .line 86
    iget v0, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 87
    .line 88
    iget v1, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 89
    .line 90
    add-int/2addr v0, v1

    .line 91
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 92
    .line 93
    .line 94
    iget-object v1, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->tags:[I

    .line 95
    .line 96
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->tags:[I

    .line 97
    .line 98
    iget v4, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 99
    .line 100
    iget v5, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 101
    .line 102
    invoke-static {v1, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    .line 104
    .line 105
    iget-object v1, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 106
    .line 107
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 108
    .line 109
    iget v4, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 110
    .line 111
    iget p2, p2, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 112
    .line 113
    invoke-static {v1, v2, v3, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    .line 115
    .line 116
    iput v0, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->count:I

    .line 117
    .line 118
    :goto_75
    iput-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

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

.method public static storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 7

    .line 1
    if-nez p3, :cond_6

    .line 2
    .line 3
    invoke-virtual {p4, p0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 4
    .line 5
    .line 6
    move-result-object p3

    .line 7
    :cond_6
    int-to-long v0, p2

    .line 8
    check-cast p4, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 9
    .line 10
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    move-object p0, p3

    .line 14
    check-cast p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 15
    .line 16
    shl-int/lit8 p1, p1, 0x3

    .line 17
    .line 18
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-object p3
.end method

.method public static writeBoolList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_9e

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_9e

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_51

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_40

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_2b

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 31
    .line 32
    .line 33
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->array:[Z

    .line 34
    .line 35
    aget-boolean v0, v0, p0

    .line 36
    .line 37
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 38
    .line 39
    add-int/lit8 p3, p3, 0x1

    .line 40
    .line 41
    add-int/lit8 p0, p0, 0x1

    .line 42
    .line 43
    goto :goto_19

    .line 44
    :cond_2b
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 45
    .line 46
    .line 47
    :goto_2e
    iget p0, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->size:I

    .line 48
    .line 49
    if-ge v2, p0, :cond_9e

    .line 50
    .line 51
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->array:[Z

    .line 55
    .line 56
    aget-boolean p0, p0, v2

    .line 57
    .line 58
    int-to-byte p0, p0

    .line 59
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->write(B)V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_2e

    .line 65
    :cond_40
    :goto_40
    iget p3, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->size:I

    .line 66
    .line 67
    if-ge v2, p3, :cond_9e

    .line 68
    .line 69
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 70
    .line 71
    .line 72
    iget-object p3, p1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->array:[Z

    .line 73
    .line 74
    aget-boolean p3, p3, v2

    .line 75
    .line 76
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 77
    .line 78
    .line 79
    add-int/lit8 v2, v2, 0x1

    .line 80
    .line 81
    goto :goto_40

    .line 82
    :cond_51
    if-eqz p3, :cond_88

    .line 83
    .line 84
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 85
    .line 86
    .line 87
    move p0, v2

    .line 88
    move p3, p0

    .line 89
    :goto_58
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-ge p0, v0, :cond_6e

    .line 94
    .line 95
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    check-cast v0, Ljava/lang/Boolean;

    .line 100
    .line 101
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 105
    .line 106
    add-int/lit8 p3, p3, 0x1

    .line 107
    .line 108
    add-int/lit8 p0, p0, 0x1

    .line 109
    .line 110
    goto :goto_58

    .line 111
    :cond_6e
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 112
    .line 113
    .line 114
    :goto_71
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 115
    .line 116
    .line 117
    move-result p0

    .line 118
    if-ge v2, p0, :cond_9e

    .line 119
    .line 120
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Ljava/lang/Boolean;

    .line 125
    .line 126
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    int-to-byte p0, p0

    .line 131
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->write(B)V

    .line 132
    .line 133
    .line 134
    add-int/lit8 v2, v2, 0x1

    .line 135
    .line 136
    goto :goto_71

    .line 137
    :cond_88
    :goto_88
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 138
    .line 139
    .line 140
    move-result p3

    .line 141
    if-ge v2, p3, :cond_9e

    .line 142
    .line 143
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object p3

    .line 147
    check-cast p3, Ljava/lang/Boolean;

    .line 148
    .line 149
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 150
    .line 151
    .line 152
    move-result p3

    .line 153
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 154
    .line 155
    .line 156
    add-int/lit8 v2, v2, 0x1

    .line 157
    .line 158
    goto :goto_88

    .line 159
    :cond_9e
    return-void
.end method

.method public static writeDoubleList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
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
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_4e

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3c

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_27

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->getDouble(I)D

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 34
    .line 35
    add-int/lit8 p3, p3, 0x8

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    iget p0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 44
    .line 45
    if-ge v2, p0, :cond_a2

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->getDouble(I)D

    .line 48
    .line 49
    .line 50
    move-result-wide v0

    .line 51
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 52
    .line 53
    .line 54
    move-result-wide v0

    .line 55
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 56
    .line 57
    .line 58
    add-int/lit8 v2, v2, 0x1

    .line 59
    .line 60
    goto :goto_2a

    .line 61
    :cond_3c
    :goto_3c
    iget p3, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 62
    .line 63
    if-ge v2, p3, :cond_a2

    .line 64
    .line 65
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->getDouble(I)D

    .line 66
    .line 67
    .line 68
    move-result-wide v0

    .line 69
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 70
    .line 71
    .line 72
    move-result-wide v0

    .line 73
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 74
    .line 75
    .line 76
    add-int/lit8 v2, v2, 0x1

    .line 77
    .line 78
    goto :goto_3c

    .line 79
    :cond_4e
    if-eqz p3, :cond_88

    .line 80
    .line 81
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 82
    .line 83
    .line 84
    move p0, v2

    .line 85
    move p3, p0

    .line 86
    :goto_55
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    if-ge p0, v0, :cond_6b

    .line 91
    .line 92
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Ljava/lang/Double;

    .line 97
    .line 98
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 102
    .line 103
    add-int/lit8 p3, p3, 0x8

    .line 104
    .line 105
    add-int/lit8 p0, p0, 0x1

    .line 106
    .line 107
    goto :goto_55

    .line 108
    :cond_6b
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    if-ge v2, p0, :cond_a2

    .line 116
    .line 117
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    check-cast p0, Ljava/lang/Double;

    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 124
    .line 125
    .line 126
    move-result-wide v0

    .line 127
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 128
    .line 129
    .line 130
    move-result-wide v0

    .line 131
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 132
    .line 133
    .line 134
    add-int/lit8 v2, v2, 0x1

    .line 135
    .line 136
    goto :goto_6e

    .line 137
    :cond_88
    :goto_88
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 138
    .line 139
    .line 140
    move-result p3

    .line 141
    if-ge v2, p3, :cond_a2

    .line 142
    .line 143
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object p3

    .line 147
    check-cast p3, Ljava/lang/Double;

    .line 148
    .line 149
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    .line 150
    .line 151
    .line 152
    move-result-wide v0

    .line 153
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 154
    .line 155
    .line 156
    move-result-wide v0

    .line 157
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 158
    .line 159
    .line 160
    add-int/lit8 v2, v2, 0x1

    .line 161
    .line 162
    goto :goto_88

    .line 163
    :cond_a2
    return-void
.end method

.method public static writeEnumList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_98

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_98

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_49

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3b

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_2a

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    int-to-long v0, v0

    .line 35
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    goto :goto_19

    .line 43
    :cond_2a
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 44
    .line 45
    .line 46
    :goto_2d
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 47
    .line 48
    if-ge v2, p0, :cond_98

    .line 49
    .line 50
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 55
    .line 56
    .line 57
    add-int/lit8 v2, v2, 0x1

    .line 58
    .line 59
    goto :goto_2d

    .line 60
    :cond_3b
    :goto_3b
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 61
    .line 62
    if-ge v2, p3, :cond_98

    .line 63
    .line 64
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 65
    .line 66
    .line 67
    move-result p3

    .line 68
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 69
    .line 70
    .line 71
    add-int/lit8 v2, v2, 0x1

    .line 72
    .line 73
    goto :goto_3b

    .line 74
    :cond_49
    if-eqz p3, :cond_82

    .line 75
    .line 76
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 77
    .line 78
    .line 79
    move p0, v2

    .line 80
    move p3, p0

    .line 81
    :goto_50
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-ge p0, v0, :cond_69

    .line 86
    .line 87
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Ljava/lang/Integer;

    .line 92
    .line 93
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    int-to-long v0, v0

    .line 98
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    add-int/2addr p3, v0

    .line 103
    add-int/lit8 p0, p0, 0x1

    .line 104
    .line 105
    goto :goto_50

    .line 106
    :cond_69
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 107
    .line 108
    .line 109
    :goto_6c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    if-ge v2, p0, :cond_98

    .line 114
    .line 115
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    check-cast p0, Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result p0

    .line 125
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 126
    .line 127
    .line 128
    add-int/lit8 v2, v2, 0x1

    .line 129
    .line 130
    goto :goto_6c

    .line 131
    :cond_82
    :goto_82
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    if-ge v2, p3, :cond_98

    .line 136
    .line 137
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p3

    .line 141
    check-cast p3, Ljava/lang/Integer;

    .line 142
    .line 143
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 144
    .line 145
    .line 146
    move-result p3

    .line 147
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 148
    .line 149
    .line 150
    add-int/lit8 v2, v2, 0x1

    .line 151
    .line 152
    goto :goto_82

    .line 153
    :cond_98
    return-void
.end method

.method public static writeFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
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
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_46

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_38

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_27

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 34
    .line 35
    add-int/lit8 p3, p3, 0x4

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 44
    .line 45
    if-ge v2, p0, :cond_92

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 52
    .line 53
    .line 54
    add-int/lit8 v2, v2, 0x1

    .line 55
    .line 56
    goto :goto_2a

    .line 57
    :cond_38
    :goto_38
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 58
    .line 59
    if-ge v2, p3, :cond_92

    .line 60
    .line 61
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 62
    .line 63
    .line 64
    move-result p3

    .line 65
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 66
    .line 67
    .line 68
    add-int/lit8 v2, v2, 0x1

    .line 69
    .line 70
    goto :goto_38

    .line 71
    :cond_46
    if-eqz p3, :cond_7c

    .line 72
    .line 73
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 74
    .line 75
    .line 76
    move p0, v2

    .line 77
    move p3, p0

    .line 78
    :goto_4d
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-ge p0, v0, :cond_63

    .line 83
    .line 84
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/Integer;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 94
    .line 95
    add-int/lit8 p3, p3, 0x4

    .line 96
    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4d

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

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
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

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

.method public static writeFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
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
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_46

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_38

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_27

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 34
    .line 35
    add-int/lit8 p3, p3, 0x8

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    iget p0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 44
    .line 45
    if-ge v2, p0, :cond_92

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 48
    .line 49
    .line 50
    move-result-wide v0

    .line 51
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 52
    .line 53
    .line 54
    add-int/lit8 v2, v2, 0x1

    .line 55
    .line 56
    goto :goto_2a

    .line 57
    :cond_38
    :goto_38
    iget p3, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 58
    .line 59
    if-ge v2, p3, :cond_92

    .line 60
    .line 61
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 62
    .line 63
    .line 64
    move-result-wide v0

    .line 65
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 66
    .line 67
    .line 68
    add-int/lit8 v2, v2, 0x1

    .line 69
    .line 70
    goto :goto_38

    .line 71
    :cond_46
    if-eqz p3, :cond_7c

    .line 72
    .line 73
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 74
    .line 75
    .line 76
    move p0, v2

    .line 77
    move p3, p0

    .line 78
    :goto_4d
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-ge p0, v0, :cond_63

    .line 83
    .line 84
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/Long;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 94
    .line 95
    add-int/lit8 p3, p3, 0x8

    .line 96
    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4d

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    check-cast p0, Ljava/lang/Long;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 116
    .line 117
    .line 118
    move-result-wide v0

    .line 119
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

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
    check-cast p3, Ljava/lang/Long;

    .line 136
    .line 137
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 138
    .line 139
    .line 140
    move-result-wide v0

    .line 141
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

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

.method public static writeFloatList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_ac

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_ac

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_58

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_43

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_2b

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 31
    .line 32
    .line 33
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    .line 34
    .line 35
    aget v0, v0, p0

    .line 36
    .line 37
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 38
    .line 39
    add-int/lit8 p3, p3, 0x4

    .line 40
    .line 41
    add-int/lit8 p0, p0, 0x1

    .line 42
    .line 43
    goto :goto_19

    .line 44
    :cond_2b
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 45
    .line 46
    .line 47
    :goto_2e
    iget p0, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size:I

    .line 48
    .line 49
    if-ge v2, p0, :cond_ac

    .line 50
    .line 51
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    .line 55
    .line 56
    aget p0, p0, v2

    .line 57
    .line 58
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 59
    .line 60
    .line 61
    move-result p0

    .line 62
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 63
    .line 64
    .line 65
    add-int/lit8 v2, v2, 0x1

    .line 66
    .line 67
    goto :goto_2e

    .line 68
    :cond_43
    :goto_43
    iget p3, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size:I

    .line 69
    .line 70
    if-ge v2, p3, :cond_ac

    .line 71
    .line 72
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 73
    .line 74
    .line 75
    iget-object p3, p1, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    .line 76
    .line 77
    aget p3, p3, v2

    .line 78
    .line 79
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 80
    .line 81
    .line 82
    move-result p3

    .line 83
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 84
    .line 85
    .line 86
    add-int/lit8 v2, v2, 0x1

    .line 87
    .line 88
    goto :goto_43

    .line 89
    :cond_58
    if-eqz p3, :cond_92

    .line 90
    .line 91
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 92
    .line 93
    .line 94
    move p0, v2

    .line 95
    move p3, p0

    .line 96
    :goto_5f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-ge p0, v0, :cond_75

    .line 101
    .line 102
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    check-cast v0, Ljava/lang/Float;

    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 109
    .line 110
    .line 111
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 112
    .line 113
    add-int/lit8 p3, p3, 0x4

    .line 114
    .line 115
    add-int/lit8 p0, p0, 0x1

    .line 116
    .line 117
    goto :goto_5f

    .line 118
    :cond_75
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 119
    .line 120
    .line 121
    :goto_78
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 122
    .line 123
    .line 124
    move-result p0

    .line 125
    if-ge v2, p0, :cond_ac

    .line 126
    .line 127
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Ljava/lang/Float;

    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 138
    .line 139
    .line 140
    move-result p0

    .line 141
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 142
    .line 143
    .line 144
    add-int/lit8 v2, v2, 0x1

    .line 145
    .line 146
    goto :goto_78

    .line 147
    :cond_92
    :goto_92
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 148
    .line 149
    .line 150
    move-result p3

    .line 151
    if-ge v2, p3, :cond_ac

    .line 152
    .line 153
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object p3

    .line 157
    check-cast p3, Ljava/lang/Float;

    .line 158
    .line 159
    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    .line 160
    .line 161
    .line 162
    move-result p3

    .line 163
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 164
    .line 165
    .line 166
    move-result p3

    .line 167
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 168
    .line 169
    .line 170
    add-int/lit8 v2, v2, 0x1

    .line 171
    .line 172
    goto :goto_92

    .line 173
    :cond_ac
    return-void
.end method

.method public static writeInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_98

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_98

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_49

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3b

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_2a

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    int-to-long v0, v0

    .line 35
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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
    goto :goto_19

    .line 43
    :cond_2a
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 44
    .line 45
    .line 46
    :goto_2d
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 47
    .line 48
    if-ge v2, p0, :cond_98

    .line 49
    .line 50
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 55
    .line 56
    .line 57
    add-int/lit8 v2, v2, 0x1

    .line 58
    .line 59
    goto :goto_2d

    .line 60
    :cond_3b
    :goto_3b
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 61
    .line 62
    if-ge v2, p3, :cond_98

    .line 63
    .line 64
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 65
    .line 66
    .line 67
    move-result p3

    .line 68
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 69
    .line 70
    .line 71
    add-int/lit8 v2, v2, 0x1

    .line 72
    .line 73
    goto :goto_3b

    .line 74
    :cond_49
    if-eqz p3, :cond_82

    .line 75
    .line 76
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 77
    .line 78
    .line 79
    move p0, v2

    .line 80
    move p3, p0

    .line 81
    :goto_50
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-ge p0, v0, :cond_69

    .line 86
    .line 87
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Ljava/lang/Integer;

    .line 92
    .line 93
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    int-to-long v0, v0

    .line 98
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    add-int/2addr p3, v0

    .line 103
    add-int/lit8 p0, p0, 0x1

    .line 104
    .line 105
    goto :goto_50

    .line 106
    :cond_69
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 107
    .line 108
    .line 109
    :goto_6c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    if-ge v2, p0, :cond_98

    .line 114
    .line 115
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    check-cast p0, Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result p0

    .line 125
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 126
    .line 127
    .line 128
    add-int/lit8 v2, v2, 0x1

    .line 129
    .line 130
    goto :goto_6c

    .line 131
    :cond_82
    :goto_82
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    if-ge v2, p3, :cond_98

    .line 136
    .line 137
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p3

    .line 141
    check-cast p3, Ljava/lang/Integer;

    .line 142
    .line 143
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 144
    .line 145
    .line 146
    move-result p3

    .line 147
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 148
    .line 149
    .line 150
    add-int/lit8 v2, v2, 0x1

    .line 151
    .line 152
    goto :goto_82

    .line 153
    :cond_98
    return-void
.end method

.method public static writeInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_96

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_96

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_48

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3a

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_29

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 31
    .line 32
    .line 33
    move-result-wide v0

    .line 34
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/2addr p3, v0

    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    iget p0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 46
    .line 47
    if-ge v2, p0, :cond_96

    .line 48
    .line 49
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 50
    .line 51
    .line 52
    move-result-wide v0

    .line 53
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 54
    .line 55
    .line 56
    add-int/lit8 v2, v2, 0x1

    .line 57
    .line 58
    goto :goto_2c

    .line 59
    :cond_3a
    :goto_3a
    iget p3, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 60
    .line 61
    if-ge v2, p3, :cond_96

    .line 62
    .line 63
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 64
    .line 65
    .line 66
    move-result-wide v0

    .line 67
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 68
    .line 69
    .line 70
    add-int/lit8 v2, v2, 0x1

    .line 71
    .line 72
    goto :goto_3a

    .line 73
    :cond_48
    if-eqz p3, :cond_80

    .line 74
    .line 75
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 76
    .line 77
    .line 78
    move p0, v2

    .line 79
    move p3, p0

    .line 80
    :goto_4f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-ge p0, v0, :cond_67

    .line 85
    .line 86
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    check-cast v0, Ljava/lang/Long;

    .line 91
    .line 92
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 93
    .line 94
    .line 95
    move-result-wide v0

    .line 96
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    add-int/2addr p3, v0

    .line 101
    add-int/lit8 p0, p0, 0x1

    .line 102
    .line 103
    goto :goto_4f

    .line 104
    :cond_67
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 105
    .line 106
    .line 107
    :goto_6a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-ge v2, p0, :cond_96

    .line 112
    .line 113
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    check-cast p0, Ljava/lang/Long;

    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 120
    .line 121
    .line 122
    move-result-wide v0

    .line 123
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 124
    .line 125
    .line 126
    add-int/lit8 v2, v2, 0x1

    .line 127
    .line 128
    goto :goto_6a

    .line 129
    :cond_80
    :goto_80
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 130
    .line 131
    .line 132
    move-result p3

    .line 133
    if-ge v2, p3, :cond_96

    .line 134
    .line 135
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p3

    .line 139
    check-cast p3, Ljava/lang/Long;

    .line 140
    .line 141
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 142
    .line 143
    .line 144
    move-result-wide v0

    .line 145
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 146
    .line 147
    .line 148
    add-int/lit8 v2, v2, 0x1

    .line 149
    .line 150
    goto :goto_80

    .line 151
    :cond_96
    return-void
.end method

.method public static writeSFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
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
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_46

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_38

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_27

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 34
    .line 35
    add-int/lit8 p3, p3, 0x4

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 44
    .line 45
    if-ge v2, p0, :cond_92

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 52
    .line 53
    .line 54
    add-int/lit8 v2, v2, 0x1

    .line 55
    .line 56
    goto :goto_2a

    .line 57
    :cond_38
    :goto_38
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 58
    .line 59
    if-ge v2, p3, :cond_92

    .line 60
    .line 61
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 62
    .line 63
    .line 64
    move-result p3

    .line 65
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 66
    .line 67
    .line 68
    add-int/lit8 v2, v2, 0x1

    .line 69
    .line 70
    goto :goto_38

    .line 71
    :cond_46
    if-eqz p3, :cond_7c

    .line 72
    .line 73
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 74
    .line 75
    .line 76
    move p0, v2

    .line 77
    move p3, p0

    .line 78
    :goto_4d
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-ge p0, v0, :cond_63

    .line 83
    .line 84
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/Integer;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 94
    .line 95
    add-int/lit8 p3, p3, 0x4

    .line 96
    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4d

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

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
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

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

.method public static writeSFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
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
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_46

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_38

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_27

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 34
    .line 35
    add-int/lit8 p3, p3, 0x8

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_19

    .line 40
    :cond_27
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    iget p0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 44
    .line 45
    if-ge v2, p0, :cond_92

    .line 46
    .line 47
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 48
    .line 49
    .line 50
    move-result-wide v0

    .line 51
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 52
    .line 53
    .line 54
    add-int/lit8 v2, v2, 0x1

    .line 55
    .line 56
    goto :goto_2a

    .line 57
    :cond_38
    :goto_38
    iget p3, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 58
    .line 59
    if-ge v2, p3, :cond_92

    .line 60
    .line 61
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 62
    .line 63
    .line 64
    move-result-wide v0

    .line 65
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 66
    .line 67
    .line 68
    add-int/lit8 v2, v2, 0x1

    .line 69
    .line 70
    goto :goto_38

    .line 71
    :cond_46
    if-eqz p3, :cond_7c

    .line 72
    .line 73
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 74
    .line 75
    .line 76
    move p0, v2

    .line 77
    move p3, p0

    .line 78
    :goto_4d
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-ge p0, v0, :cond_63

    .line 83
    .line 84
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/Long;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    sget-object v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 94
    .line 95
    add-int/lit8 p3, p3, 0x8

    .line 96
    .line 97
    add-int/lit8 p0, p0, 0x1

    .line 98
    .line 99
    goto :goto_4d

    .line 100
    :cond_63
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    check-cast p0, Ljava/lang/Long;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 116
    .line 117
    .line 118
    move-result-wide v0

    .line 119
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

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
    check-cast p3, Ljava/lang/Long;

    .line 136
    .line 137
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 138
    .line 139
    .line 140
    move-result-wide v0

    .line 141
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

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

.method public static writeSInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_aa

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_aa

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_52

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3f

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_29

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/2addr p3, v0

    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 46
    .line 47
    if-ge v2, p0, :cond_aa

    .line 48
    .line 49
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    shl-int/lit8 p3, p0, 0x1

    .line 54
    .line 55
    shr-int/lit8 p0, p0, 0x1f

    .line 56
    .line 57
    xor-int/2addr p0, p3

    .line 58
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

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
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 65
    .line 66
    if-ge v2, p3, :cond_aa

    .line 67
    .line 68
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 69
    .line 70
    .line 71
    move-result p3

    .line 72
    shl-int/lit8 v0, p3, 0x1

    .line 73
    .line 74
    shr-int/lit8 p3, p3, 0x1f

    .line 75
    .line 76
    xor-int/2addr p3, v0

    .line 77
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 78
    .line 79
    .line 80
    add-int/lit8 v2, v2, 0x1

    .line 81
    .line 82
    goto :goto_3f

    .line 83
    :cond_52
    if-eqz p3, :cond_8f

    .line 84
    .line 85
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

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
    if-ge p0, v0, :cond_71

    .line 95
    .line 96
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Ljava/lang/Integer;

    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    add-int/2addr p3, v0

    .line 111
    add-int/lit8 p0, p0, 0x1

    .line 112
    .line 113
    goto :goto_59

    .line 114
    :cond_71
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 115
    .line 116
    .line 117
    :goto_74
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 118
    .line 119
    .line 120
    move-result p0

    .line 121
    if-ge v2, p0, :cond_aa

    .line 122
    .line 123
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    check-cast p0, Ljava/lang/Integer;

    .line 128
    .line 129
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 130
    .line 131
    .line 132
    move-result p0

    .line 133
    shl-int/lit8 p3, p0, 0x1

    .line 134
    .line 135
    shr-int/lit8 p0, p0, 0x1f

    .line 136
    .line 137
    xor-int/2addr p0, p3

    .line 138
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 139
    .line 140
    .line 141
    add-int/lit8 v2, v2, 0x1

    .line 142
    .line 143
    goto :goto_74

    .line 144
    :cond_8f
    :goto_8f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 145
    .line 146
    .line 147
    move-result p3

    .line 148
    if-ge v2, p3, :cond_aa

    .line 149
    .line 150
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object p3

    .line 154
    check-cast p3, Ljava/lang/Integer;

    .line 155
    .line 156
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 157
    .line 158
    .line 159
    move-result p3

    .line 160
    shl-int/lit8 v0, p3, 0x1

    .line 161
    .line 162
    shr-int/lit8 p3, p3, 0x1f

    .line 163
    .line 164
    xor-int/2addr p3, v0

    .line 165
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 166
    .line 167
    .line 168
    add-int/lit8 v2, v2, 0x1

    .line 169
    .line 170
    goto :goto_8f

    .line 171
    :cond_aa
    return-void
.end method

.method public static writeSInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 13

    .line 1
    if-eqz p1, :cond_a9

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_a9

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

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
    if-eqz v0, :cond_53

    .line 19
    .line 20
    check-cast p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 21
    .line 22
    if-eqz p3, :cond_41

    .line 23
    .line 24
    invoke-virtual {p2, p0, v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 25
    .line 26
    .line 27
    move p0, v4

    .line 28
    move p3, p0

    .line 29
    :goto_1c
    iget v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 30
    .line 31
    if-ge p0, v0, :cond_2c

    .line 32
    .line 33
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 34
    .line 35
    .line 36
    move-result-wide v5

    .line 37
    invoke-static {v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    add-int/2addr p3, v0

    .line 42
    add-int/lit8 p0, p0, 0x1

    .line 43
    .line 44
    goto :goto_1c

    .line 45
    :cond_2c
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 46
    .line 47
    .line 48
    :goto_2f
    iget p0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 49
    .line 50
    if-ge v4, p0, :cond_a9

    .line 51
    .line 52
    invoke-virtual {p1, v4}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 53
    .line 54
    .line 55
    move-result-wide v5

    .line 56
    shl-long v7, v5, v2

    .line 57
    .line 58
    shr-long/2addr v5, v1

    .line 59
    xor-long/2addr v5, v7

    .line 60
    invoke-virtual {p2, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 61
    .line 62
    .line 63
    add-int/lit8 v4, v4, 0x1

    .line 64
    .line 65
    goto :goto_2f

    .line 66
    :cond_41
    :goto_41
    iget p3, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 67
    .line 68
    if-ge v4, p3, :cond_a9

    .line 69
    .line 70
    invoke-virtual {p1, v4}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 71
    .line 72
    .line 73
    move-result-wide v5

    .line 74
    shl-long v7, v5, v2

    .line 75
    .line 76
    shr-long/2addr v5, v1

    .line 77
    xor-long/2addr v5, v7

    .line 78
    invoke-virtual {p2, p0, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 79
    .line 80
    .line 81
    add-int/lit8 v4, v4, 0x1

    .line 82
    .line 83
    goto :goto_41

    .line 84
    :cond_53
    if-eqz p3, :cond_8f

    .line 85
    .line 86
    invoke-virtual {p2, p0, v3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 87
    .line 88
    .line 89
    move p0, v4

    .line 90
    move p3, p0

    .line 91
    :goto_5a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-ge p0, v0, :cond_72

    .line 96
    .line 97
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    check-cast v0, Ljava/lang/Long;

    .line 102
    .line 103
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 104
    .line 105
    .line 106
    move-result-wide v5

    .line 107
    invoke-static {v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    add-int/2addr p3, v0

    .line 112
    add-int/lit8 p0, p0, 0x1

    .line 113
    .line 114
    goto :goto_5a

    .line 115
    :cond_72
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 116
    .line 117
    .line 118
    :goto_75
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 119
    .line 120
    .line 121
    move-result p0

    .line 122
    if-ge v4, p0, :cond_a9

    .line 123
    .line 124
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    check-cast p0, Ljava/lang/Long;

    .line 129
    .line 130
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 131
    .line 132
    .line 133
    move-result-wide v5

    .line 134
    shl-long v7, v5, v2

    .line 135
    .line 136
    shr-long/2addr v5, v1

    .line 137
    xor-long/2addr v5, v7

    .line 138
    invoke-virtual {p2, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 139
    .line 140
    .line 141
    add-int/lit8 v4, v4, 0x1

    .line 142
    .line 143
    goto :goto_75

    .line 144
    :cond_8f
    :goto_8f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 145
    .line 146
    .line 147
    move-result p3

    .line 148
    if-ge v4, p3, :cond_a9

    .line 149
    .line 150
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object p3

    .line 154
    check-cast p3, Ljava/lang/Long;

    .line 155
    .line 156
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 157
    .line 158
    .line 159
    move-result-wide v5

    .line 160
    shl-long v7, v5, v2

    .line 161
    .line 162
    shr-long/2addr v5, v1

    .line 163
    xor-long/2addr v5, v7

    .line 164
    invoke-virtual {p2, p0, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 165
    .line 166
    .line 167
    add-int/lit8 v4, v4, 0x1

    .line 168
    .line 169
    goto :goto_8f

    .line 170
    :cond_a9
    return-void
.end method

.method public static writeUInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_96

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_96

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_48

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3a

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_29

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/2addr p3, v0

    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    iget p0, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 46
    .line 47
    if-ge v2, p0, :cond_96

    .line 48
    .line 49
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 54
    .line 55
    .line 56
    add-int/lit8 v2, v2, 0x1

    .line 57
    .line 58
    goto :goto_2c

    .line 59
    :cond_3a
    :goto_3a
    iget p3, p1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 60
    .line 61
    if-ge v2, p3, :cond_96

    .line 62
    .line 63
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 64
    .line 65
    .line 66
    move-result p3

    .line 67
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 68
    .line 69
    .line 70
    add-int/lit8 v2, v2, 0x1

    .line 71
    .line 72
    goto :goto_3a

    .line 73
    :cond_48
    if-eqz p3, :cond_80

    .line 74
    .line 75
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 76
    .line 77
    .line 78
    move p0, v2

    .line 79
    move p3, p0

    .line 80
    :goto_4f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-ge p0, v0, :cond_67

    .line 85
    .line 86
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    check-cast v0, Ljava/lang/Integer;

    .line 91
    .line 92
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    add-int/2addr p3, v0

    .line 101
    add-int/lit8 p0, p0, 0x1

    .line 102
    .line 103
    goto :goto_4f

    .line 104
    :cond_67
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 105
    .line 106
    .line 107
    :goto_6a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-ge v2, p0, :cond_96

    .line 112
    .line 113
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    check-cast p0, Ljava/lang/Integer;

    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 120
    .line 121
    .line 122
    move-result p0

    .line 123
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 124
    .line 125
    .line 126
    add-int/lit8 v2, v2, 0x1

    .line 127
    .line 128
    goto :goto_6a

    .line 129
    :cond_80
    :goto_80
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 130
    .line 131
    .line 132
    move-result p3

    .line 133
    if-ge v2, p3, :cond_96

    .line 134
    .line 135
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p3

    .line 139
    check-cast p3, Ljava/lang/Integer;

    .line 140
    .line 141
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 142
    .line 143
    .line 144
    move-result p3

    .line 145
    invoke-virtual {p2, p0, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 146
    .line 147
    .line 148
    add-int/lit8 v2, v2, 0x1

    .line 149
    .line 150
    goto :goto_80

    .line 151
    :cond_96
    return-void
.end method

.method public static writeUInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V
    .registers 7

    .line 1
    if-eqz p1, :cond_96

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_96

    .line 8
    .line 9
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v0, :cond_48

    .line 16
    .line 17
    check-cast p1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 18
    .line 19
    if-eqz p3, :cond_3a

    .line 20
    .line 21
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 22
    .line 23
    .line 24
    move p0, v2

    .line 25
    move p3, p0

    .line 26
    :goto_19
    iget v0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 27
    .line 28
    if-ge p0, v0, :cond_29

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 31
    .line 32
    .line 33
    move-result-wide v0

    .line 34
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/2addr p3, v0

    .line 39
    add-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    goto :goto_19

    .line 42
    :cond_29
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    iget p0, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 46
    .line 47
    if-ge v2, p0, :cond_96

    .line 48
    .line 49
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 50
    .line 51
    .line 52
    move-result-wide v0

    .line 53
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 54
    .line 55
    .line 56
    add-int/lit8 v2, v2, 0x1

    .line 57
    .line 58
    goto :goto_2c

    .line 59
    :cond_3a
    :goto_3a
    iget p3, p1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 60
    .line 61
    if-ge v2, p3, :cond_96

    .line 62
    .line 63
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 64
    .line 65
    .line 66
    move-result-wide v0

    .line 67
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 68
    .line 69
    .line 70
    add-int/lit8 v2, v2, 0x1

    .line 71
    .line 72
    goto :goto_3a

    .line 73
    :cond_48
    if-eqz p3, :cond_80

    .line 74
    .line 75
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 76
    .line 77
    .line 78
    move p0, v2

    .line 79
    move p3, p0

    .line 80
    :goto_4f
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-ge p0, v0, :cond_67

    .line 85
    .line 86
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    check-cast v0, Ljava/lang/Long;

    .line 91
    .line 92
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 93
    .line 94
    .line 95
    move-result-wide v0

    .line 96
    invoke-static {v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    add-int/2addr p3, v0

    .line 101
    add-int/lit8 p0, p0, 0x1

    .line 102
    .line 103
    goto :goto_4f

    .line 104
    :cond_67
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 105
    .line 106
    .line 107
    :goto_6a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-ge v2, p0, :cond_96

    .line 112
    .line 113
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    check-cast p0, Ljava/lang/Long;

    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 120
    .line 121
    .line 122
    move-result-wide v0

    .line 123
    invoke-virtual {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 124
    .line 125
    .line 126
    add-int/lit8 v2, v2, 0x1

    .line 127
    .line 128
    goto :goto_6a

    .line 129
    :cond_80
    :goto_80
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 130
    .line 131
    .line 132
    move-result p3

    .line 133
    if-ge v2, p3, :cond_96

    .line 134
    .line 135
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p3

    .line 139
    check-cast p3, Ljava/lang/Long;

    .line 140
    .line 141
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 142
    .line 143
    .line 144
    move-result-wide v0

    .line 145
    invoke-virtual {p2, p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 146
    .line 147
    .line 148
    add-int/lit8 v2, v2, 0x1

    .line 149
    .line 150
    goto :goto_80

    .line 151
    :cond_96
    return-void
.end method
