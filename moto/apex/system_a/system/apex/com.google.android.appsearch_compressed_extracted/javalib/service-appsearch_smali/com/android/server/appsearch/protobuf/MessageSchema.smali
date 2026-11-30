.class public final Lcom/android/server/appsearch/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Schema;


# static fields
.field public static final EMPTY_INT_ARRAY:[I

.field public static final UNSAFE:Lsun/misc/Unsafe;


# instance fields
.field public buffer:[I

.field public checkInitializedCount:I

.field public defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

.field public intArray:[I

.field public listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

.field public lite:Z

.field public mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

.field public maxFieldNumber:I

.field public minFieldNumber:I

.field public newInstanceSchema:Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;

.field public objects:[Ljava/lang/Object;

.field public repeatedFieldOffsetStart:I

.field public unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [I

    .line 3
    .line 4
    sput-object v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 5
    .line 6
    :try_start_5
    new-instance v0, Lcom/android/server/appsearch/protobuf/UnsafeUtil$1;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lsun/misc/Unsafe;
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_11

    .line 16
    .line 17
    goto :goto_12

    .line 18
    :catchall_11
    const/4 v0, 0x0

    .line 19
    :goto_12
    sput-object v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 20
    .line 21
    return-void
.end method

.method public static checkMutable(Ljava/lang/Object;)V
    .registers 4

    .line 1
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 9
    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v2, "Mutating immutable message: "

    .line 13
    .line 14
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw v0
.end method

.method public static isMutable(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    if-nez p0, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 6
    .line 7
    if-eqz v0, :cond_f

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_f
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static newSchema(Lcom/android/server/appsearch/protobuf/RawMessageInfo;Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;)Lcom/android/server/appsearch/protobuf/MessageSchema;
    .registers 39

    move-object/from16 v0, p0

    .line 1
    instance-of v1, v0, Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    if-eqz v1, :cond_40d

    .line 2
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 3
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->info:Ljava/lang/String;

    .line 4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    .line 5
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v7, 0xd800

    if-lt v5, v7, :cond_23

    const/4 v5, 0x1

    :goto_19
    add-int/lit8 v8, v5, 0x1

    .line 6
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_24

    move v5, v8

    goto :goto_19

    :cond_23
    const/4 v8, 0x1

    :cond_24
    add-int/lit8 v5, v8, 0x1

    .line 7
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_43

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_30
    add-int/lit8 v11, v5, 0x1

    .line 8
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_40

    and-int/lit16 v5, v5, 0x1fff

    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    add-int/lit8 v10, v10, 0xd

    move v5, v11

    goto :goto_30

    :cond_40
    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    move v5, v11

    :cond_43
    if-nez v8, :cond_51

    .line 9
    sget-object v8, Lcom/android/server/appsearch/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move v10, v4

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    :goto_4d
    const/16 v16, 0x1

    goto/16 :goto_163

    :cond_51
    add-int/lit8 v8, v5, 0x1

    .line 10
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_70

    and-int/lit16 v5, v5, 0x1fff

    const/16 v10, 0xd

    :goto_5d
    add-int/lit8 v11, v8, 0x1

    .line 11
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_6d

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    add-int/lit8 v10, v10, 0xd

    move v8, v11

    goto :goto_5d

    :cond_6d
    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    move v8, v11

    :cond_70
    add-int/lit8 v10, v8, 0x1

    .line 12
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_8f

    and-int/lit16 v8, v8, 0x1fff

    const/16 v11, 0xd

    :goto_7c
    add-int/lit8 v12, v10, 0x1

    .line 13
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v7, :cond_8c

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_7c

    :cond_8c
    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    move v10, v12

    :cond_8f
    add-int/lit8 v11, v10, 0x1

    .line 14
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v7, :cond_ae

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_9b
    add-int/lit8 v13, v11, 0x1

    .line 15
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v7, :cond_ab

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_9b

    :cond_ab
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_ae
    add-int/lit8 v12, v11, 0x1

    .line 16
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v7, :cond_cd

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_ba
    add-int/lit8 v14, v12, 0x1

    .line 17
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v7, :cond_ca

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_ba

    :cond_ca
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_cd
    add-int/lit8 v13, v12, 0x1

    .line 18
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v7, :cond_ec

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_d9
    add-int/lit8 v15, v13, 0x1

    .line 19
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v7, :cond_e9

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_d9

    :cond_e9
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_ec
    add-int/lit8 v14, v13, 0x1

    .line 20
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v7, :cond_10d

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_f8
    add-int/lit8 v16, v14, 0x1

    .line 21
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v7, :cond_109

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_f8

    :cond_109
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_10d
    add-int/lit8 v15, v14, 0x1

    .line 22
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v7, :cond_130

    and-int/lit16 v14, v14, 0x1fff

    const/16 v16, 0xd

    :goto_119
    add-int/lit8 v17, v15, 0x1

    .line 23
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v7, :cond_12b

    and-int/lit16 v15, v15, 0x1fff

    shl-int v15, v15, v16

    or-int/2addr v14, v15

    add-int/lit8 v16, v16, 0xd

    move/from16 v15, v17

    goto :goto_119

    :cond_12b
    shl-int v15, v15, v16

    or-int/2addr v14, v15

    move/from16 v15, v17

    :cond_130
    add-int/lit8 v16, v15, 0x1

    .line 24
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v7, :cond_155

    and-int/lit16 v15, v15, 0x1fff

    move/from16 v4, v16

    const/16 v16, 0xd

    :goto_13e
    add-int/lit8 v17, v4, 0x1

    .line 25
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v7, :cond_150

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v16

    or-int/2addr v15, v4

    add-int/lit8 v16, v16, 0xd

    move/from16 v4, v17

    goto :goto_13e

    :cond_150
    shl-int v4, v4, v16

    or-int/2addr v15, v4

    move/from16 v16, v17

    :cond_155
    add-int v4, v15, v13

    add-int/2addr v4, v14

    .line 26
    new-array v4, v4, [I

    mul-int/lit8 v14, v5, 0x2

    add-int/2addr v14, v8

    move-object v8, v4

    move v4, v5

    move/from16 v5, v16

    goto/16 :goto_4d

    .line 27
    :goto_163
    sget-object v6, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 28
    iget-object v9, v0, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->objects:[Ljava/lang/Object;

    .line 29
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    mul-int/lit8 v0, v12, 0x3

    .line 30
    new-array v0, v0, [I

    mul-int/lit8 v12, v12, 0x2

    .line 31
    new-array v12, v12, [Ljava/lang/Object;

    add-int/2addr v13, v15

    move/from16 v22, v13

    move/from16 v21, v15

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_17c
    if-ge v5, v3, :cond_3dc

    add-int/lit8 v23, v5, 0x1

    .line 32
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move/from16 v24, v3

    const v3, 0xd800

    if-lt v5, v3, :cond_1b0

    and-int/lit16 v5, v5, 0x1fff

    move/from16 v3, v23

    const/16 v23, 0xd

    :goto_191
    add-int/lit8 v25, v3, 0x1

    .line 33
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move/from16 v26, v4

    const v4, 0xd800

    if-lt v3, v4, :cond_1aa

    and-int/lit16 v3, v3, 0x1fff

    shl-int v3, v3, v23

    or-int/2addr v5, v3

    add-int/lit8 v23, v23, 0xd

    move/from16 v3, v25

    move/from16 v4, v26

    goto :goto_191

    :cond_1aa
    shl-int v3, v3, v23

    or-int/2addr v5, v3

    move/from16 v3, v25

    goto :goto_1b4

    :cond_1b0
    move/from16 v26, v4

    move/from16 v3, v23

    :goto_1b4
    add-int/lit8 v4, v3, 0x1

    .line 34
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move/from16 v23, v4

    const v4, 0xd800

    if-lt v3, v4, :cond_1e6

    and-int/lit16 v3, v3, 0x1fff

    move/from16 v4, v23

    const/16 v23, 0xd

    :goto_1c7
    add-int/lit8 v25, v4, 0x1

    .line 35
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move/from16 v27, v3

    const v3, 0xd800

    if-lt v4, v3, :cond_1df

    and-int/lit16 v3, v4, 0x1fff

    shl-int v3, v3, v23

    or-int v3, v27, v3

    add-int/lit8 v23, v23, 0xd

    move/from16 v4, v25

    goto :goto_1c7

    :cond_1df
    shl-int v3, v4, v23

    or-int v3, v27, v3

    move/from16 v4, v25

    goto :goto_1e8

    :cond_1e6
    move/from16 v4, v23

    :goto_1e8
    move/from16 v23, v5

    and-int/lit16 v5, v3, 0xff

    move-object/from16 v25, v9

    and-int/lit16 v9, v3, 0x400

    if-eqz v9, :cond_1f8

    add-int/lit8 v9, v19, 0x1

    .line 36
    aput v20, v8, v19

    move/from16 v19, v9

    .line 37
    :cond_1f8
    sget-object v9, Lcom/android/server/appsearch/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    move/from16 v27, v14

    const/16 v14, 0x33

    move/from16 v29, v13

    if-lt v5, v14, :cond_2a8

    add-int/lit8 v14, v4, 0x1

    .line 38
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v13, 0xd800

    if-lt v4, v13, :cond_22b

    and-int/lit16 v4, v4, 0x1fff

    const/16 v31, 0xd

    :goto_211
    add-int/lit8 v32, v14, 0x1

    .line 39
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v13, :cond_226

    and-int/lit16 v13, v14, 0x1fff

    shl-int v13, v13, v31

    or-int/2addr v4, v13

    add-int/lit8 v31, v31, 0xd

    move/from16 v14, v32

    const v13, 0xd800

    goto :goto_211

    :cond_226
    shl-int v13, v14, v31

    or-int/2addr v4, v13

    move/from16 v14, v32

    :cond_22b
    add-int/lit8 v13, v5, -0x33

    move/from16 v31, v4

    const/16 v4, 0x9

    if-eq v13, v4, :cond_25a

    const/16 v4, 0x11

    if-ne v13, v4, :cond_238

    goto :goto_25a

    :cond_238
    const/16 v4, 0xc

    if-ne v13, v4, :cond_257

    .line 40
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24a

    and-int/lit16 v4, v3, 0x800

    if-eqz v4, :cond_257

    .line 41
    :cond_24a
    div-int/lit8 v4, v20, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v9, v27, 0x1

    aget-object v13, v25, v27

    aput-object v13, v12, v4

    goto :goto_266

    :cond_257
    move/from16 v9, v27

    goto :goto_266

    .line 42
    :cond_25a
    :goto_25a
    div-int/lit8 v4, v20, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v9, v27, 0x1

    aget-object v13, v25, v27

    aput-object v13, v12, v4

    :goto_266
    mul-int/lit8 v4, v31, 0x2

    .line 43
    aget-object v13, v25, v4

    move/from16 v27, v4

    .line 44
    instance-of v4, v13, Ljava/lang/reflect/Field;

    if-eqz v4, :cond_274

    .line 45
    check-cast v13, Ljava/lang/reflect/Field;

    :goto_272
    move v4, v14

    goto :goto_27d

    .line 46
    :cond_274
    check-cast v13, Ljava/lang/String;

    invoke-static {v7, v13}, Lcom/android/server/appsearch/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    .line 47
    aput-object v13, v25, v27

    goto :goto_272

    .line 48
    :goto_27d
    invoke-virtual {v6, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    add-int/lit8 v14, v27, 0x1

    move/from16 v27, v4

    .line 49
    aget-object v4, v25, v14

    move/from16 v28, v9

    .line 50
    instance-of v9, v4, Ljava/lang/reflect/Field;

    if-eqz v9, :cond_292

    .line 51
    check-cast v4, Ljava/lang/reflect/Field;

    :goto_290
    move v9, v13

    goto :goto_29b

    .line 52
    :cond_292
    check-cast v4, Ljava/lang/String;

    invoke-static {v7, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 53
    aput-object v4, v25, v14

    goto :goto_290

    .line 54
    :goto_29b
    invoke-virtual {v6, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v4, v13

    move v13, v4

    move/from16 v14, v28

    const/4 v4, 0x0

    move/from16 v28, v27

    goto/16 :goto_39c

    :cond_2a8
    add-int/lit8 v14, v27, 0x1

    .line 55
    aget-object v13, v25, v27

    check-cast v13, Ljava/lang/String;

    invoke-static {v7, v13}, Lcom/android/server/appsearch/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    move/from16 v31, v14

    const/16 v14, 0x9

    if-eq v5, v14, :cond_31e

    const/16 v14, 0x11

    if-ne v5, v14, :cond_2bd

    goto :goto_31e

    :cond_2bd
    const/16 v14, 0x1b

    if-eq v5, v14, :cond_311

    const/16 v14, 0x31

    if-ne v5, v14, :cond_2c6

    goto :goto_311

    :cond_2c6
    const/16 v14, 0xc

    if-eq v5, v14, :cond_2f9

    const/16 v14, 0x1e

    if-eq v5, v14, :cond_2f9

    const/16 v14, 0x2c

    if-ne v5, v14, :cond_2d3

    goto :goto_2f9

    :cond_2d3
    const/16 v9, 0x32

    if-ne v5, v9, :cond_32a

    add-int/lit8 v9, v21, 0x1

    .line 56
    aput v20, v8, v21

    .line 57
    div-int/lit8 v14, v20, 0x3

    mul-int/lit8 v14, v14, 0x2

    add-int/lit8 v21, v27, 0x2

    aget-object v28, v25, v31

    aput-object v28, v12, v14

    move/from16 v28, v9

    and-int/lit16 v9, v3, 0x800

    if-eqz v9, :cond_2f6

    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v9, v27, 0x3

    .line 58
    aget-object v21, v25, v21

    aput-object v21, v12, v14

    :goto_2f3
    move/from16 v21, v28

    goto :goto_32c

    :cond_2f6
    move/from16 v9, v21

    goto :goto_2f3

    .line 59
    :cond_2f9
    :goto_2f9
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    move-result-object v14

    if-eq v14, v9, :cond_303

    and-int/lit16 v9, v3, 0x800

    if-eqz v9, :cond_32a

    .line 60
    :cond_303
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v14, v27, 0x2

    aget-object v27, v25, v31

    aput-object v27, v12, v9

    :goto_30f
    move v9, v14

    goto :goto_32c

    .line 61
    :cond_311
    :goto_311
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v14, v27, 0x2

    aget-object v27, v25, v31

    aput-object v27, v12, v9

    goto :goto_30f

    .line 62
    :cond_31e
    :goto_31e
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v13}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v12, v9

    :cond_32a
    move/from16 v9, v31

    .line 63
    :goto_32c
    invoke-virtual {v6, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    and-int/lit16 v14, v3, 0x1000

    if-eqz v14, :cond_383

    const/16 v14, 0x11

    if-gt v5, v14, :cond_383

    add-int/lit8 v14, v4, 0x1

    .line 64
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move/from16 v27, v9

    const v9, 0xd800

    if-lt v4, v9, :cond_360

    and-int/lit16 v4, v4, 0x1fff

    const/16 v18, 0xd

    :goto_34a
    add-int/lit8 v28, v14, 0x1

    .line 65
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v9, :cond_35c

    and-int/lit16 v14, v14, 0x1fff

    shl-int v14, v14, v18

    or-int/2addr v4, v14

    add-int/lit8 v18, v18, 0xd

    move/from16 v14, v28

    goto :goto_34a

    :cond_35c
    shl-int v14, v14, v18

    or-int/2addr v4, v14

    goto :goto_362

    :cond_360
    move/from16 v28, v14

    :goto_362
    mul-int/lit8 v14, v26, 0x2

    .line 66
    div-int/lit8 v18, v4, 0x20

    add-int v18, v18, v14

    .line 67
    aget-object v14, v25, v18

    .line 68
    instance-of v9, v14, Ljava/lang/reflect/Field;

    if-eqz v9, :cond_372

    .line 69
    check-cast v14, Ljava/lang/reflect/Field;

    :goto_370
    move v9, v13

    goto :goto_37b

    .line 70
    :cond_372
    check-cast v14, Ljava/lang/String;

    invoke-static {v7, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    .line 71
    aput-object v14, v25, v18

    goto :goto_370

    .line 72
    :goto_37b
    invoke-virtual {v6, v14}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    .line 73
    rem-int/lit8 v4, v4, 0x20

    goto :goto_38c

    :cond_383
    move/from16 v27, v9

    move v9, v13

    const v13, 0xfffff

    move/from16 v28, v4

    const/4 v4, 0x0

    :goto_38c
    const/16 v14, 0x12

    if-lt v5, v14, :cond_39a

    const/16 v14, 0x31

    if-gt v5, v14, :cond_39a

    add-int/lit8 v14, v22, 0x1

    .line 74
    aput v9, v8, v22

    move/from16 v22, v14

    :cond_39a
    move/from16 v14, v27

    :goto_39c
    add-int/lit8 v18, v20, 0x1

    .line 75
    aput v23, v0, v20

    add-int/lit8 v23, v20, 0x2

    move-object/from16 v27, v2

    and-int/lit16 v2, v3, 0x200

    if-eqz v2, :cond_3ab

    const/high16 v2, 0x20000000

    goto :goto_3ac

    :cond_3ab
    const/4 v2, 0x0

    :goto_3ac
    move/from16 v30, v2

    and-int/lit16 v2, v3, 0x100

    if-eqz v2, :cond_3b5

    const/high16 v2, 0x10000000

    goto :goto_3b6

    :cond_3b5
    const/4 v2, 0x0

    :goto_3b6
    or-int v2, v30, v2

    and-int/lit16 v3, v3, 0x800

    if-eqz v3, :cond_3bf

    const/high16 v3, -0x80000000

    goto :goto_3c0

    :cond_3bf
    const/4 v3, 0x0

    :goto_3c0
    or-int/2addr v2, v3

    shl-int/lit8 v3, v5, 0x14

    or-int/2addr v2, v3

    or-int/2addr v2, v9

    .line 76
    aput v2, v0, v18

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v2, v4, 0x14

    or-int/2addr v2, v13

    .line 77
    aput v2, v0, v23

    move/from16 v3, v24

    move-object/from16 v9, v25

    move/from16 v4, v26

    move-object/from16 v2, v27

    move/from16 v5, v28

    move/from16 v13, v29

    goto/16 :goto_17c

    :cond_3dc
    move/from16 v29, v13

    .line 78
    new-instance v2, Lcom/android/server/appsearch/protobuf/MessageSchema;

    .line 79
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 81
    iput-object v12, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 82
    iput v10, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->minFieldNumber:I

    .line 83
    iput v11, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->maxFieldNumber:I

    .line 84
    instance-of v0, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iput-boolean v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->lite:Z

    .line 85
    iput-object v8, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->intArray:[I

    .line 86
    iput v15, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkInitializedCount:I

    move/from16 v15, v29

    .line 87
    iput v15, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    move-object/from16 v0, p1

    .line 88
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;

    move-object/from16 v0, p2

    .line 89
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    move-object/from16 v0, p3

    .line 90
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 91
    iput-object v1, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    move-object/from16 v0, p5

    .line 92
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 93
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    return-object v2

    .line 94
    :cond_40d
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
.end method

.method public static offset(I)J
    .registers 3

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    and-int/2addr p0, v0

    .line 5
    int-to-long v0, p0

    .line 6
    return-wide v0
.end method

.method public static oneofIntAt(Ljava/lang/Object;J)I
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public static oneofLongAt(Ljava/lang/Object;J)J
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Long;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 8
    .line 9
    .line 10
    move-result-wide p0

    .line 11
    return-wide p0
.end method

.method public static reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    .line 5
    return-object p0

    .line 6
    :catch_5
    move-exception v0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    array-length v2, v1

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_c
    if-ge v3, v2, :cond_1e

    .line 14
    .line 15
    aget-object v4, v1, v3

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eqz v5, :cond_1b

    .line 26
    .line 27
    return-object v4

    .line 28
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_c

    .line 31
    :cond_1e
    new-instance v2, Ljava/lang/RuntimeException;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v4, "Field "

    .line 44
    .line 45
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " for "

    .line 52
    .line 53
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string p0, " not found. Known fields are "

    .line 60
    .line 61
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 72
    .line 73
    .line 74
    throw v2
.end method

.method public static type(I)I
    .registers 2

    .line 1
    const/high16 v0, 0xff00000

    .line 2
    .line 3
    and-int/2addr p0, v0

    .line 4
    ushr-int/lit8 p0, p0, 0x14

    .line 5
    .line 6
    return p0
.end method


# virtual methods
.method public final arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z
    .registers 4

    .line 1
    invoke-virtual {p0, p3, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p3, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-ne p1, p0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final equals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)Z
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 4
    .line 5
    array-length v2, v1

    .line 6
    const/4 v3, 0x0

    .line 7
    move v4, v3

    .line 8
    :goto_7
    const/4 v5, 0x1

    .line 9
    if-ge v4, v2, :cond_1d3

    .line 10
    .line 11
    invoke-virtual {p0, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 12
    .line 13
    .line 14
    move-result v6

    .line 15
    const v7, 0xfffff

    .line 16
    .line 17
    .line 18
    and-int v8, v6, v7

    .line 19
    .line 20
    int-to-long v8, v8

    .line 21
    invoke-static {v6}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    packed-switch v6, :pswitch_data_1e8

    .line 26
    .line 27
    .line 28
    goto/16 :goto_1cc

    .line 29
    .line 30
    :pswitch_1d
    add-int/lit8 v6, v4, 0x2

    .line 31
    .line 32
    aget v6, v1, v6

    .line 33
    .line 34
    and-int/2addr v6, v7

    .line 35
    int-to-long v6, v6

    .line 36
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 37
    .line 38
    .line 39
    move-result v10

    .line 40
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 41
    .line 42
    .line 43
    move-result v6

    .line 44
    if-ne v10, v6, :cond_3d

    .line 45
    .line 46
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    invoke-static {v6, v7}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    if-eqz v6, :cond_3d

    .line 59
    .line 60
    goto/16 :goto_1cc

    .line 61
    .line 62
    :cond_3d
    move v5, v3

    .line 63
    goto/16 :goto_1cc

    .line 64
    .line 65
    :pswitch_40
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    invoke-static {v5, v6}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    goto/16 :goto_1cc

    .line 78
    .line 79
    :pswitch_4e
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v6

    .line 87
    invoke-static {v5, v6}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v5

    .line 91
    goto/16 :goto_1cc

    .line 92
    .line 93
    :pswitch_5c
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    if-eqz v6, :cond_3d

    .line 98
    .line 99
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v7

    .line 107
    invoke-static {v6, v7}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v6

    .line 111
    if-eqz v6, :cond_3d

    .line 112
    .line 113
    goto/16 :goto_1cc

    .line 114
    .line 115
    :pswitch_72
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 116
    .line 117
    .line 118
    move-result v6

    .line 119
    if-eqz v6, :cond_3d

    .line 120
    .line 121
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v6

    .line 125
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 126
    .line 127
    .line 128
    move-result-wide v8

    .line 129
    cmp-long v6, v6, v8

    .line 130
    .line 131
    if-nez v6, :cond_3d

    .line 132
    .line 133
    goto/16 :goto_1cc

    .line 134
    .line 135
    :pswitch_86
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 136
    .line 137
    .line 138
    move-result v6

    .line 139
    if-eqz v6, :cond_3d

    .line 140
    .line 141
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 142
    .line 143
    .line 144
    move-result v6

    .line 145
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    if-ne v6, v7, :cond_3d

    .line 150
    .line 151
    goto/16 :goto_1cc

    .line 152
    .line 153
    :pswitch_98
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 154
    .line 155
    .line 156
    move-result v6

    .line 157
    if-eqz v6, :cond_3d

    .line 158
    .line 159
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 160
    .line 161
    .line 162
    move-result-wide v6

    .line 163
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 164
    .line 165
    .line 166
    move-result-wide v8

    .line 167
    cmp-long v6, v6, v8

    .line 168
    .line 169
    if-nez v6, :cond_3d

    .line 170
    .line 171
    goto/16 :goto_1cc

    .line 172
    .line 173
    :pswitch_ac
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 174
    .line 175
    .line 176
    move-result v6

    .line 177
    if-eqz v6, :cond_3d

    .line 178
    .line 179
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 184
    .line 185
    .line 186
    move-result v7

    .line 187
    if-ne v6, v7, :cond_3d

    .line 188
    .line 189
    goto/16 :goto_1cc

    .line 190
    .line 191
    :pswitch_be
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 192
    .line 193
    .line 194
    move-result v6

    .line 195
    if-eqz v6, :cond_3d

    .line 196
    .line 197
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 198
    .line 199
    .line 200
    move-result v6

    .line 201
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 202
    .line 203
    .line 204
    move-result v7

    .line 205
    if-ne v6, v7, :cond_3d

    .line 206
    .line 207
    goto/16 :goto_1cc

    .line 208
    .line 209
    :pswitch_d0
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    if-eqz v6, :cond_3d

    .line 214
    .line 215
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 220
    .line 221
    .line 222
    move-result v7

    .line 223
    if-ne v6, v7, :cond_3d

    .line 224
    .line 225
    goto/16 :goto_1cc

    .line 226
    .line 227
    :pswitch_e2
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 228
    .line 229
    .line 230
    move-result v6

    .line 231
    if-eqz v6, :cond_3d

    .line 232
    .line 233
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v6

    .line 237
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v7

    .line 241
    invoke-static {v6, v7}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    move-result v6

    .line 245
    if-eqz v6, :cond_3d

    .line 246
    .line 247
    goto/16 :goto_1cc

    .line 248
    .line 249
    :pswitch_f8
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 250
    .line 251
    .line 252
    move-result v6

    .line 253
    if-eqz v6, :cond_3d

    .line 254
    .line 255
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v6

    .line 259
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v7

    .line 263
    invoke-static {v6, v7}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    if-eqz v6, :cond_3d

    .line 268
    .line 269
    goto/16 :goto_1cc

    .line 270
    .line 271
    :pswitch_10e
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 272
    .line 273
    .line 274
    move-result v6

    .line 275
    if-eqz v6, :cond_3d

    .line 276
    .line 277
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v6

    .line 281
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v7

    .line 285
    invoke-static {v6, v7}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    move-result v6

    .line 289
    if-eqz v6, :cond_3d

    .line 290
    .line 291
    goto/16 :goto_1cc

    .line 292
    .line 293
    :pswitch_124
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 294
    .line 295
    .line 296
    move-result v6

    .line 297
    if-eqz v6, :cond_3d

    .line 298
    .line 299
    sget-object v6, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 300
    .line 301
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 302
    .line 303
    .line 304
    move-result v7

    .line 305
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 306
    .line 307
    .line 308
    move-result v6

    .line 309
    if-ne v7, v6, :cond_3d

    .line 310
    .line 311
    goto/16 :goto_1cc

    .line 312
    .line 313
    :pswitch_138
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 314
    .line 315
    .line 316
    move-result v6

    .line 317
    if-eqz v6, :cond_3d

    .line 318
    .line 319
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 320
    .line 321
    .line 322
    move-result v6

    .line 323
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 324
    .line 325
    .line 326
    move-result v7

    .line 327
    if-ne v6, v7, :cond_3d

    .line 328
    .line 329
    goto/16 :goto_1cc

    .line 330
    .line 331
    :pswitch_14a
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 332
    .line 333
    .line 334
    move-result v6

    .line 335
    if-eqz v6, :cond_3d

    .line 336
    .line 337
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 338
    .line 339
    .line 340
    move-result-wide v6

    .line 341
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 342
    .line 343
    .line 344
    move-result-wide v8

    .line 345
    cmp-long v6, v6, v8

    .line 346
    .line 347
    if-nez v6, :cond_3d

    .line 348
    .line 349
    goto/16 :goto_1cc

    .line 350
    .line 351
    :pswitch_15e
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 352
    .line 353
    .line 354
    move-result v6

    .line 355
    if-eqz v6, :cond_3d

    .line 356
    .line 357
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 358
    .line 359
    .line 360
    move-result v6

    .line 361
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 362
    .line 363
    .line 364
    move-result v7

    .line 365
    if-ne v6, v7, :cond_3d

    .line 366
    .line 367
    goto :goto_1cc

    .line 368
    :pswitch_16f
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 369
    .line 370
    .line 371
    move-result v6

    .line 372
    if-eqz v6, :cond_3d

    .line 373
    .line 374
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 375
    .line 376
    .line 377
    move-result-wide v6

    .line 378
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 379
    .line 380
    .line 381
    move-result-wide v8

    .line 382
    cmp-long v6, v6, v8

    .line 383
    .line 384
    if-nez v6, :cond_3d

    .line 385
    .line 386
    goto :goto_1cc

    .line 387
    :pswitch_182
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 388
    .line 389
    .line 390
    move-result v6

    .line 391
    if-eqz v6, :cond_3d

    .line 392
    .line 393
    invoke-static {p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 394
    .line 395
    .line 396
    move-result-wide v6

    .line 397
    invoke-static {p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 398
    .line 399
    .line 400
    move-result-wide v8

    .line 401
    cmp-long v6, v6, v8

    .line 402
    .line 403
    if-nez v6, :cond_3d

    .line 404
    .line 405
    goto :goto_1cc

    .line 406
    :pswitch_195
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 407
    .line 408
    .line 409
    move-result v6

    .line 410
    if-eqz v6, :cond_3d

    .line 411
    .line 412
    sget-object v6, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 413
    .line 414
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 415
    .line 416
    .line 417
    move-result v7

    .line 418
    invoke-static {v7}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 419
    .line 420
    .line 421
    move-result v7

    .line 422
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 423
    .line 424
    .line 425
    move-result v6

    .line 426
    invoke-static {v6}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 427
    .line 428
    .line 429
    move-result v6

    .line 430
    if-ne v7, v6, :cond_3d

    .line 431
    .line 432
    goto :goto_1cc

    .line 433
    :pswitch_1b0
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;I)Z

    .line 434
    .line 435
    .line 436
    move-result v6

    .line 437
    if-eqz v6, :cond_3d

    .line 438
    .line 439
    sget-object v6, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 440
    .line 441
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 442
    .line 443
    .line 444
    move-result-wide v10

    .line 445
    invoke-static {v10, v11}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 446
    .line 447
    .line 448
    move-result-wide v10

    .line 449
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 450
    .line 451
    .line 452
    move-result-wide v6

    .line 453
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 454
    .line 455
    .line 456
    move-result-wide v6

    .line 457
    cmp-long v6, v10, v6

    .line 458
    .line 459
    if-nez v6, :cond_3d

    .line 460
    .line 461
    :goto_1cc
    if-nez v5, :cond_1cf

    .line 462
    .line 463
    goto :goto_1e5

    .line 464
    :cond_1cf
    add-int/lit8 v4, v4, 0x3

    .line 465
    .line 466
    goto/16 :goto_7

    .line 467
    .line 468
    :cond_1d3
    check-cast v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 469
    .line 470
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 471
    .line 472
    .line 473
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 474
    .line 475
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 476
    .line 477
    .line 478
    iget-object p1, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 479
    .line 480
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 481
    .line 482
    .line 483
    move-result p0

    .line 484
    if-nez p0, :cond_1e6

    .line 485
    .line 486
    :goto_1e5
    return v3

    .line 487
    :cond_1e6
    return v5

    .line 488
    nop

    :pswitch_data_1e8
    .packed-switch 0x0
        :pswitch_1b0
        :pswitch_195
        :pswitch_182
        :pswitch_16f
        :pswitch_15e
        :pswitch_14a
        :pswitch_138
        :pswitch_124
        :pswitch_10e
        :pswitch_f8
        :pswitch_e2
        :pswitch_d0
        :pswitch_be
        :pswitch_ac
        :pswitch_98
        :pswitch_86
        :pswitch_72
        :pswitch_5c
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_40
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
    .end packed-switch
.end method

.method public final filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 1
    iget-object p3, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 4
    .line 5
    aget v0, v0, p1

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const v1, 0xfffff

    .line 12
    .line 13
    .line 14
    and-int/2addr v0, v1

    .line 15
    int-to-long v0, v0

    .line 16
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    if-nez p2, :cond_16

    .line 21
    .line 22
    goto :goto_1c

    .line 23
    :cond_16
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    if-nez v0, :cond_1d

    .line 28
    .line 29
    :goto_1c
    return-void

    .line 30
    :cond_1d
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    check-cast p2, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    const/4 p0, 0x0

    .line 43
    throw p0
.end method

.method public final getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 2
    .line 3
    div-int/lit8 p1, p1, 0x3

    .line 4
    .line 5
    mul-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    add-int/lit8 p1, p1, 0x1

    .line 8
    .line 9
    aget-object p0, p0, p1

    .line 10
    .line 11
    check-cast p0, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    .line 12
    .line 13
    return-object p0
.end method

.method public final getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 2
    .line 3
    div-int/lit8 p1, p1, 0x3

    .line 4
    .line 5
    mul-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    aget-object p0, p0, p1

    .line 8
    .line 9
    return-object p0
.end method

.method public final getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;
    .registers 4

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    mul-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 6
    .line 7
    aget-object v0, p0, p1

    .line 8
    .line 9
    check-cast v0, Lcom/android/server/appsearch/protobuf/Schema;

    .line 10
    .line 11
    if-eqz v0, :cond_d

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_d
    sget-object v0, Lcom/android/server/appsearch/protobuf/Protobuf;->INSTANCE:Lcom/android/server/appsearch/protobuf/Protobuf;

    .line 15
    .line 16
    add-int/lit8 v1, p1, 0x1

    .line 17
    .line 18
    aget-object v1, p0, v1

    .line 19
    .line 20
    check-cast v1, Ljava/lang/Class;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/appsearch/protobuf/Schema;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    aput-object v0, p0, p1

    .line 27
    .line 28
    return-object v0
.end method

.method public final getSerializedSize(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)I
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v6, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 6
    .line 7
    sget-object v7, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 8
    .line 9
    const v9, 0xfffff

    .line 10
    .line 11
    .line 12
    move v3, v9

    .line 13
    const/4 v2, 0x0

    .line 14
    const/4 v4, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    :goto_f
    array-length v5, v6

    .line 17
    if-ge v2, v5, :cond_69c

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 24
    .line 25
    .line 26
    move-result v11

    .line 27
    aget v12, v6, v2

    .line 28
    .line 29
    add-int/lit8 v13, v2, 0x2

    .line 30
    .line 31
    aget v13, v6, v13

    .line 32
    .line 33
    and-int v14, v13, v9

    .line 34
    .line 35
    const/16 v15, 0x11

    .line 36
    .line 37
    const/16 v16, 0x1

    .line 38
    .line 39
    if-gt v11, v15, :cond_3a

    .line 40
    .line 41
    if-eq v14, v3, :cond_35

    .line 42
    .line 43
    if-ne v14, v9, :cond_2e

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    goto :goto_34

    .line 47
    :cond_2e
    int-to-long v3, v14

    .line 48
    invoke-virtual {v7, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    move v4, v3

    .line 53
    :goto_34
    move v3, v14

    .line 54
    :cond_35
    ushr-int/lit8 v13, v13, 0x14

    .line 55
    .line 56
    shl-int v13, v16, v13

    .line 57
    .line 58
    goto :goto_3b

    .line 59
    :cond_3a
    const/4 v13, 0x0

    .line 60
    :goto_3b
    and-int/2addr v5, v9

    .line 61
    int-to-long v14, v5

    .line 62
    sget-object v5, Lcom/android/server/appsearch/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/android/server/appsearch/protobuf/FieldType;

    .line 63
    .line 64
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/FieldType;->id()I

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-lt v11, v5, :cond_4b

    .line 69
    .line 70
    sget-object v5, Lcom/android/server/appsearch/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/android/server/appsearch/protobuf/FieldType;

    .line 71
    .line 72
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/FieldType;->id()I

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    :cond_4b
    packed-switch v11, :pswitch_data_6ac

    .line 77
    .line 78
    .line 79
    goto/16 :goto_698

    .line 80
    .line 81
    :pswitch_50
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    if-eqz v5, :cond_698

    .line 86
    .line 87
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    check-cast v5, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 92
    .line 93
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 94
    .line 95
    .line 96
    move-result-object v11

    .line 97
    sget-object v13, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 98
    .line 99
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 100
    .line 101
    .line 102
    move-result v12

    .line 103
    mul-int/lit8 v12, v12, 0x2

    .line 104
    .line 105
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 106
    .line 107
    invoke-virtual {v5, v11}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    add-int/2addr v5, v12

    .line 112
    :goto_6f
    add-int/2addr v10, v5

    .line 113
    goto/16 :goto_698

    .line 114
    .line 115
    :pswitch_72
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 116
    .line 117
    .line 118
    move-result v5

    .line 119
    if-eqz v5, :cond_698

    .line 120
    .line 121
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v13

    .line 125
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    .line 130
    .line 131
    .line 132
    move-result v11

    .line 133
    :goto_84
    add-int/2addr v11, v5

    .line 134
    :goto_85
    add-int/2addr v10, v11

    .line 135
    goto/16 :goto_698

    .line 136
    .line 137
    :pswitch_88
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 138
    .line 139
    .line 140
    move-result v5

    .line 141
    if-eqz v5, :cond_698

    .line 142
    .line 143
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 148
    .line 149
    .line 150
    move-result v11

    .line 151
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    .line 152
    .line 153
    .line 154
    move-result v5

    .line 155
    :goto_9a
    add-int/2addr v5, v11

    .line 156
    goto :goto_6f

    .line 157
    :pswitch_9c
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 158
    .line 159
    .line 160
    move-result v5

    .line 161
    if-eqz v5, :cond_698

    .line 162
    .line 163
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 164
    .line 165
    .line 166
    move-result v5

    .line 167
    :goto_a6
    add-int/lit8 v5, v5, 0x8

    .line 168
    .line 169
    goto :goto_6f

    .line 170
    :pswitch_a9
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    if-eqz v5, :cond_698

    .line 175
    .line 176
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 177
    .line 178
    .line 179
    move-result v5

    .line 180
    :goto_b3
    add-int/lit8 v5, v5, 0x4

    .line 181
    .line 182
    goto :goto_6f

    .line 183
    :pswitch_b6
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 184
    .line 185
    .line 186
    move-result v5

    .line 187
    if-eqz v5, :cond_698

    .line 188
    .line 189
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 190
    .line 191
    .line 192
    move-result v5

    .line 193
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 194
    .line 195
    .line 196
    move-result v11

    .line 197
    int-to-long v12, v5

    .line 198
    invoke-static {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 199
    .line 200
    .line 201
    move-result v5

    .line 202
    goto :goto_9a

    .line 203
    :pswitch_ca
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 204
    .line 205
    .line 206
    move-result v5

    .line 207
    if-eqz v5, :cond_698

    .line 208
    .line 209
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 210
    .line 211
    .line 212
    move-result v5

    .line 213
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 214
    .line 215
    .line 216
    move-result v11

    .line 217
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 218
    .line 219
    .line 220
    move-result v5

    .line 221
    goto :goto_9a

    .line 222
    :pswitch_dd
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 223
    .line 224
    .line 225
    move-result v5

    .line 226
    if-eqz v5, :cond_698

    .line 227
    .line 228
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    check-cast v5, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 233
    .line 234
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/appsearch/protobuf/ByteString;)I

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    goto :goto_6f

    .line 239
    :pswitch_ee
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    if-eqz v5, :cond_698

    .line 244
    .line 245
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v5

    .line 249
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 250
    .line 251
    .line 252
    move-result-object v11

    .line 253
    sget-object v13, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 254
    .line 255
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 256
    .line 257
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 258
    .line 259
    .line 260
    move-result v12

    .line 261
    invoke-virtual {v5, v11}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 262
    .line 263
    .line 264
    move-result v5

    .line 265
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 266
    .line 267
    .line 268
    move-result v11

    .line 269
    add-int/2addr v11, v5

    .line 270
    add-int/2addr v11, v12

    .line 271
    goto/16 :goto_85

    .line 272
    .line 273
    :pswitch_110
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 274
    .line 275
    .line 276
    move-result v5

    .line 277
    if-eqz v5, :cond_698

    .line 278
    .line 279
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v5

    .line 283
    instance-of v11, v5, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 284
    .line 285
    if-eqz v11, :cond_128

    .line 286
    .line 287
    check-cast v5, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 288
    .line 289
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/appsearch/protobuf/ByteString;)I

    .line 290
    .line 291
    .line 292
    move-result v5

    .line 293
    :goto_124
    add-int/2addr v5, v10

    .line 294
    move v10, v5

    .line 295
    goto/16 :goto_698

    .line 296
    .line 297
    :cond_128
    check-cast v5, Ljava/lang/String;

    .line 298
    .line 299
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 300
    .line 301
    .line 302
    move-result v11

    .line 303
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 304
    .line 305
    .line 306
    move-result v5

    .line 307
    add-int/2addr v5, v11

    .line 308
    goto :goto_124

    .line 309
    :pswitch_134
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 310
    .line 311
    .line 312
    move-result v5

    .line 313
    if-eqz v5, :cond_698

    .line 314
    .line 315
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 316
    .line 317
    .line 318
    move-result v5

    .line 319
    add-int/lit8 v5, v5, 0x1

    .line 320
    .line 321
    goto/16 :goto_6f

    .line 322
    .line 323
    :pswitch_142
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 324
    .line 325
    .line 326
    move-result v5

    .line 327
    if-eqz v5, :cond_698

    .line 328
    .line 329
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 330
    .line 331
    .line 332
    move-result v5

    .line 333
    goto/16 :goto_b3

    .line 334
    .line 335
    :pswitch_14e
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 336
    .line 337
    .line 338
    move-result v5

    .line 339
    if-eqz v5, :cond_698

    .line 340
    .line 341
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 342
    .line 343
    .line 344
    move-result v5

    .line 345
    goto/16 :goto_a6

    .line 346
    .line 347
    :pswitch_15a
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 348
    .line 349
    .line 350
    move-result v5

    .line 351
    if-eqz v5, :cond_698

    .line 352
    .line 353
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 354
    .line 355
    .line 356
    move-result v5

    .line 357
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 358
    .line 359
    .line 360
    move-result v11

    .line 361
    int-to-long v12, v5

    .line 362
    invoke-static {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 363
    .line 364
    .line 365
    move-result v5

    .line 366
    goto/16 :goto_9a

    .line 367
    .line 368
    :pswitch_16f
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 369
    .line 370
    .line 371
    move-result v5

    .line 372
    if-eqz v5, :cond_698

    .line 373
    .line 374
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 375
    .line 376
    .line 377
    move-result-wide v13

    .line 378
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 379
    .line 380
    .line 381
    move-result v5

    .line 382
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 383
    .line 384
    .line 385
    move-result v11

    .line 386
    goto/16 :goto_84

    .line 387
    .line 388
    :pswitch_183
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 389
    .line 390
    .line 391
    move-result v5

    .line 392
    if-eqz v5, :cond_698

    .line 393
    .line 394
    invoke-static {v1, v14, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 395
    .line 396
    .line 397
    move-result-wide v13

    .line 398
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 399
    .line 400
    .line 401
    move-result v5

    .line 402
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 403
    .line 404
    .line 405
    move-result v11

    .line 406
    goto/16 :goto_84

    .line 407
    .line 408
    :pswitch_197
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 409
    .line 410
    .line 411
    move-result v5

    .line 412
    if-eqz v5, :cond_698

    .line 413
    .line 414
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 415
    .line 416
    .line 417
    move-result v5

    .line 418
    goto/16 :goto_b3

    .line 419
    .line 420
    :pswitch_1a3
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 421
    .line 422
    .line 423
    move-result v5

    .line 424
    if-eqz v5, :cond_698

    .line 425
    .line 426
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 427
    .line 428
    .line 429
    move-result v5

    .line 430
    goto/16 :goto_a6

    .line 431
    .line 432
    :pswitch_1af
    iget-object v5, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 433
    .line 434
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 435
    .line 436
    .line 437
    move-result-object v11

    .line 438
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 439
    .line 440
    .line 441
    move-result-object v12

    .line 442
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 443
    .line 444
    .line 445
    check-cast v11, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 446
    .line 447
    if-nez v12, :cond_1e6

    .line 448
    .line 449
    invoke-virtual {v11}, Ljava/util/LinkedHashMap;->isEmpty()Z

    .line 450
    .line 451
    .line 452
    move-result v5

    .line 453
    if-eqz v5, :cond_1c8

    .line 454
    .line 455
    goto/16 :goto_698

    .line 456
    .line 457
    :cond_1c8
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->entrySet()Ljava/util/Set;

    .line 458
    .line 459
    .line 460
    move-result-object v5

    .line 461
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 462
    .line 463
    .line 464
    move-result-object v5

    .line 465
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 466
    .line 467
    .line 468
    move-result v11

    .line 469
    if-nez v11, :cond_1d8

    .line 470
    .line 471
    goto/16 :goto_698

    .line 472
    .line 473
    :cond_1d8
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 474
    .line 475
    .line 476
    move-result-object v0

    .line 477
    check-cast v0, Ljava/util/Map$Entry;

    .line 478
    .line 479
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 480
    .line 481
    .line 482
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 483
    .line 484
    .line 485
    const/4 v0, 0x0

    .line 486
    throw v0

    .line 487
    :cond_1e6
    new-instance v0, Ljava/lang/ClassCastException;

    .line 488
    .line 489
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 490
    .line 491
    .line 492
    throw v0

    .line 493
    :pswitch_1ec
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 494
    .line 495
    .line 496
    move-result-object v5

    .line 497
    check-cast v5, Ljava/util/List;

    .line 498
    .line 499
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 500
    .line 501
    .line 502
    move-result-object v11

    .line 503
    sget-object v13, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 504
    .line 505
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 506
    .line 507
    .line 508
    move-result v13

    .line 509
    if-nez v13, :cond_200

    .line 510
    .line 511
    const/4 v15, 0x0

    .line 512
    goto :goto_21e

    .line 513
    :cond_200
    const/4 v14, 0x0

    .line 514
    const/4 v15, 0x0

    .line 515
    :goto_202
    if-ge v14, v13, :cond_21e

    .line 516
    .line 517
    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 518
    .line 519
    .line 520
    move-result-object v16

    .line 521
    check-cast v16, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 522
    .line 523
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 524
    .line 525
    .line 526
    move-result v17

    .line 527
    mul-int/lit8 v17, v17, 0x2

    .line 528
    .line 529
    move-object/from16 v8, v16

    .line 530
    .line 531
    check-cast v8, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 532
    .line 533
    invoke-virtual {v8, v11}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 534
    .line 535
    .line 536
    move-result v8

    .line 537
    add-int v8, v8, v17

    .line 538
    .line 539
    add-int/2addr v15, v8

    .line 540
    add-int/lit8 v14, v14, 0x1

    .line 541
    .line 542
    goto :goto_202

    .line 543
    :cond_21e
    :goto_21e
    add-int/2addr v10, v15

    .line 544
    goto/16 :goto_698

    .line 545
    .line 546
    :pswitch_221
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 547
    .line 548
    .line 549
    move-result-object v5

    .line 550
    check-cast v5, Ljava/util/List;

    .line 551
    .line 552
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    .line 553
    .line 554
    .line 555
    move-result v5

    .line 556
    if-lez v5, :cond_698

    .line 557
    .line 558
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 559
    .line 560
    .line 561
    move-result v8

    .line 562
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 563
    .line 564
    .line 565
    move-result v11

    .line 566
    :goto_235
    add-int/2addr v11, v8

    .line 567
    goto/16 :goto_84

    .line 568
    .line 569
    :pswitch_238
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 570
    .line 571
    .line 572
    move-result-object v5

    .line 573
    check-cast v5, Ljava/util/List;

    .line 574
    .line 575
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    .line 576
    .line 577
    .line 578
    move-result v5

    .line 579
    if-lez v5, :cond_698

    .line 580
    .line 581
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 582
    .line 583
    .line 584
    move-result v8

    .line 585
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 586
    .line 587
    .line 588
    move-result v11

    .line 589
    goto :goto_235

    .line 590
    :pswitch_24d
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 591
    .line 592
    .line 593
    move-result-object v5

    .line 594
    check-cast v5, Ljava/util/List;

    .line 595
    .line 596
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 597
    .line 598
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 599
    .line 600
    .line 601
    move-result v5

    .line 602
    mul-int/lit8 v5, v5, 0x8

    .line 603
    .line 604
    if-lez v5, :cond_698

    .line 605
    .line 606
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 607
    .line 608
    .line 609
    move-result v8

    .line 610
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 611
    .line 612
    .line 613
    move-result v11

    .line 614
    goto :goto_235

    .line 615
    :pswitch_266
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 616
    .line 617
    .line 618
    move-result-object v5

    .line 619
    check-cast v5, Ljava/util/List;

    .line 620
    .line 621
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 622
    .line 623
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 624
    .line 625
    .line 626
    move-result v5

    .line 627
    mul-int/lit8 v5, v5, 0x4

    .line 628
    .line 629
    if-lez v5, :cond_698

    .line 630
    .line 631
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 632
    .line 633
    .line 634
    move-result v8

    .line 635
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 636
    .line 637
    .line 638
    move-result v11

    .line 639
    goto :goto_235

    .line 640
    :pswitch_27f
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 641
    .line 642
    .line 643
    move-result-object v5

    .line 644
    check-cast v5, Ljava/util/List;

    .line 645
    .line 646
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    .line 647
    .line 648
    .line 649
    move-result v5

    .line 650
    if-lez v5, :cond_698

    .line 651
    .line 652
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 653
    .line 654
    .line 655
    move-result v8

    .line 656
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 657
    .line 658
    .line 659
    move-result v11

    .line 660
    goto :goto_235

    .line 661
    :pswitch_294
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 662
    .line 663
    .line 664
    move-result-object v5

    .line 665
    check-cast v5, Ljava/util/List;

    .line 666
    .line 667
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    .line 668
    .line 669
    .line 670
    move-result v5

    .line 671
    if-lez v5, :cond_698

    .line 672
    .line 673
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 674
    .line 675
    .line 676
    move-result v8

    .line 677
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 678
    .line 679
    .line 680
    move-result v11

    .line 681
    goto :goto_235

    .line 682
    :pswitch_2a9
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 683
    .line 684
    .line 685
    move-result-object v5

    .line 686
    check-cast v5, Ljava/util/List;

    .line 687
    .line 688
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 689
    .line 690
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 691
    .line 692
    .line 693
    move-result v5

    .line 694
    if-lez v5, :cond_698

    .line 695
    .line 696
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 697
    .line 698
    .line 699
    move-result v8

    .line 700
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 701
    .line 702
    .line 703
    move-result v11

    .line 704
    goto/16 :goto_235

    .line 705
    .line 706
    :pswitch_2c1
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 707
    .line 708
    .line 709
    move-result-object v5

    .line 710
    check-cast v5, Ljava/util/List;

    .line 711
    .line 712
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 713
    .line 714
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 715
    .line 716
    .line 717
    move-result v5

    .line 718
    mul-int/lit8 v5, v5, 0x4

    .line 719
    .line 720
    if-lez v5, :cond_698

    .line 721
    .line 722
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 723
    .line 724
    .line 725
    move-result v8

    .line 726
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 727
    .line 728
    .line 729
    move-result v11

    .line 730
    goto/16 :goto_235

    .line 731
    .line 732
    :pswitch_2db
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 733
    .line 734
    .line 735
    move-result-object v5

    .line 736
    check-cast v5, Ljava/util/List;

    .line 737
    .line 738
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 739
    .line 740
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 741
    .line 742
    .line 743
    move-result v5

    .line 744
    mul-int/lit8 v5, v5, 0x8

    .line 745
    .line 746
    if-lez v5, :cond_698

    .line 747
    .line 748
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 749
    .line 750
    .line 751
    move-result v8

    .line 752
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 753
    .line 754
    .line 755
    move-result v11

    .line 756
    goto/16 :goto_235

    .line 757
    .line 758
    :pswitch_2f5
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 759
    .line 760
    .line 761
    move-result-object v5

    .line 762
    check-cast v5, Ljava/util/List;

    .line 763
    .line 764
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    .line 765
    .line 766
    .line 767
    move-result v5

    .line 768
    if-lez v5, :cond_698

    .line 769
    .line 770
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 771
    .line 772
    .line 773
    move-result v8

    .line 774
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 775
    .line 776
    .line 777
    move-result v11

    .line 778
    goto/16 :goto_235

    .line 779
    .line 780
    :pswitch_30b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 781
    .line 782
    .line 783
    move-result-object v5

    .line 784
    check-cast v5, Ljava/util/List;

    .line 785
    .line 786
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    .line 787
    .line 788
    .line 789
    move-result v5

    .line 790
    if-lez v5, :cond_698

    .line 791
    .line 792
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 793
    .line 794
    .line 795
    move-result v8

    .line 796
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 797
    .line 798
    .line 799
    move-result v11

    .line 800
    goto/16 :goto_235

    .line 801
    .line 802
    :pswitch_321
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 803
    .line 804
    .line 805
    move-result-object v5

    .line 806
    check-cast v5, Ljava/util/List;

    .line 807
    .line 808
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    .line 809
    .line 810
    .line 811
    move-result v5

    .line 812
    if-lez v5, :cond_698

    .line 813
    .line 814
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 815
    .line 816
    .line 817
    move-result v8

    .line 818
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 819
    .line 820
    .line 821
    move-result v11

    .line 822
    goto/16 :goto_235

    .line 823
    .line 824
    :pswitch_337
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 825
    .line 826
    .line 827
    move-result-object v5

    .line 828
    check-cast v5, Ljava/util/List;

    .line 829
    .line 830
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 831
    .line 832
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 833
    .line 834
    .line 835
    move-result v5

    .line 836
    mul-int/lit8 v5, v5, 0x4

    .line 837
    .line 838
    if-lez v5, :cond_698

    .line 839
    .line 840
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 841
    .line 842
    .line 843
    move-result v8

    .line 844
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 845
    .line 846
    .line 847
    move-result v11

    .line 848
    goto/16 :goto_235

    .line 849
    .line 850
    :pswitch_351
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 851
    .line 852
    .line 853
    move-result-object v5

    .line 854
    check-cast v5, Ljava/util/List;

    .line 855
    .line 856
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 857
    .line 858
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 859
    .line 860
    .line 861
    move-result v5

    .line 862
    mul-int/lit8 v5, v5, 0x8

    .line 863
    .line 864
    if-lez v5, :cond_698

    .line 865
    .line 866
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 867
    .line 868
    .line 869
    move-result v8

    .line 870
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 871
    .line 872
    .line 873
    move-result v11

    .line 874
    goto/16 :goto_235

    .line 875
    .line 876
    :pswitch_36b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 877
    .line 878
    .line 879
    move-result-object v5

    .line 880
    check-cast v5, Ljava/util/List;

    .line 881
    .line 882
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 883
    .line 884
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 885
    .line 886
    .line 887
    move-result v8

    .line 888
    if-nez v8, :cond_37b

    .line 889
    .line 890
    :goto_379
    const/4 v11, 0x0

    .line 891
    goto :goto_385

    .line 892
    :cond_37b
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    .line 893
    .line 894
    .line 895
    move-result v5

    .line 896
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 897
    .line 898
    .line 899
    move-result v11

    .line 900
    :goto_383
    mul-int/2addr v11, v8

    .line 901
    add-int/2addr v11, v5

    .line 902
    :cond_385
    :goto_385
    add-int/2addr v10, v11

    .line 903
    goto/16 :goto_698

    .line 904
    .line 905
    :pswitch_388
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 906
    .line 907
    .line 908
    move-result-object v5

    .line 909
    check-cast v5, Ljava/util/List;

    .line 910
    .line 911
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 912
    .line 913
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 914
    .line 915
    .line 916
    move-result v8

    .line 917
    if-nez v8, :cond_397

    .line 918
    .line 919
    goto :goto_379

    .line 920
    :cond_397
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    .line 921
    .line 922
    .line 923
    move-result v5

    .line 924
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 925
    .line 926
    .line 927
    move-result v11

    .line 928
    goto :goto_383

    .line 929
    :pswitch_3a0
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 930
    .line 931
    .line 932
    move-result-object v5

    .line 933
    check-cast v5, Ljava/util/List;

    .line 934
    .line 935
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 936
    .line 937
    .line 938
    move-result v5

    .line 939
    goto/16 :goto_6f

    .line 940
    .line 941
    :pswitch_3ac
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 942
    .line 943
    .line 944
    move-result-object v5

    .line 945
    check-cast v5, Ljava/util/List;

    .line 946
    .line 947
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 948
    .line 949
    .line 950
    move-result v5

    .line 951
    goto/16 :goto_6f

    .line 952
    .line 953
    :pswitch_3b8
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 954
    .line 955
    .line 956
    move-result-object v5

    .line 957
    check-cast v5, Ljava/util/List;

    .line 958
    .line 959
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 960
    .line 961
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 962
    .line 963
    .line 964
    move-result v8

    .line 965
    if-nez v8, :cond_3c7

    .line 966
    .line 967
    goto :goto_379

    .line 968
    :cond_3c7
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    .line 969
    .line 970
    .line 971
    move-result v5

    .line 972
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 973
    .line 974
    .line 975
    move-result v11

    .line 976
    goto :goto_383

    .line 977
    :pswitch_3d0
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 978
    .line 979
    .line 980
    move-result-object v5

    .line 981
    check-cast v5, Ljava/util/List;

    .line 982
    .line 983
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 984
    .line 985
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 986
    .line 987
    .line 988
    move-result v8

    .line 989
    if-nez v8, :cond_3df

    .line 990
    .line 991
    goto :goto_379

    .line 992
    :cond_3df
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    .line 993
    .line 994
    .line 995
    move-result v5

    .line 996
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 997
    .line 998
    .line 999
    move-result v11

    .line 1000
    goto :goto_383

    .line 1001
    :pswitch_3e8
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v5

    .line 1005
    check-cast v5, Ljava/util/List;

    .line 1006
    .line 1007
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1008
    .line 1009
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1010
    .line 1011
    .line 1012
    move-result v8

    .line 1013
    if-nez v8, :cond_3f7

    .line 1014
    .line 1015
    goto :goto_379

    .line 1016
    :cond_3f7
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1017
    .line 1018
    .line 1019
    move-result v11

    .line 1020
    mul-int/2addr v11, v8

    .line 1021
    const/4 v8, 0x0

    .line 1022
    :goto_3fd
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1023
    .line 1024
    .line 1025
    move-result v12

    .line 1026
    if-ge v8, v12, :cond_385

    .line 1027
    .line 1028
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v12

    .line 1032
    check-cast v12, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1033
    .line 1034
    invoke-virtual {v12}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 1035
    .line 1036
    .line 1037
    move-result v12

    .line 1038
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 1039
    .line 1040
    .line 1041
    move-result v13

    .line 1042
    add-int/2addr v13, v12

    .line 1043
    add-int/2addr v11, v13

    .line 1044
    add-int/lit8 v8, v8, 0x1

    .line 1045
    .line 1046
    goto :goto_3fd

    .line 1047
    :pswitch_416
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1048
    .line 1049
    .line 1050
    move-result-object v5

    .line 1051
    check-cast v5, Ljava/util/List;

    .line 1052
    .line 1053
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 1054
    .line 1055
    .line 1056
    move-result-object v8

    .line 1057
    sget-object v11, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1058
    .line 1059
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1060
    .line 1061
    .line 1062
    move-result v11

    .line 1063
    if-nez v11, :cond_42a

    .line 1064
    .line 1065
    const/4 v12, 0x0

    .line 1066
    goto :goto_445

    .line 1067
    :cond_42a
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1068
    .line 1069
    .line 1070
    move-result v12

    .line 1071
    mul-int/2addr v12, v11

    .line 1072
    const/4 v13, 0x0

    .line 1073
    :goto_430
    if-ge v13, v11, :cond_445

    .line 1074
    .line 1075
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1076
    .line 1077
    .line 1078
    move-result-object v14

    .line 1079
    check-cast v14, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 1080
    .line 1081
    invoke-virtual {v14, v8}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 1082
    .line 1083
    .line 1084
    move-result v14

    .line 1085
    invoke-static {v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 1086
    .line 1087
    .line 1088
    move-result v15

    .line 1089
    add-int/2addr v15, v14

    .line 1090
    add-int/2addr v12, v15

    .line 1091
    add-int/lit8 v13, v13, 0x1

    .line 1092
    .line 1093
    goto :goto_430

    .line 1094
    :cond_445
    :goto_445
    add-int/2addr v10, v12

    .line 1095
    goto/16 :goto_698

    .line 1096
    .line 1097
    :pswitch_448
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1098
    .line 1099
    .line 1100
    move-result-object v5

    .line 1101
    check-cast v5, Ljava/util/List;

    .line 1102
    .line 1103
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1104
    .line 1105
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1106
    .line 1107
    .line 1108
    move-result v8

    .line 1109
    if-nez v8, :cond_458

    .line 1110
    .line 1111
    goto/16 :goto_379

    .line 1112
    .line 1113
    :cond_458
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1114
    .line 1115
    .line 1116
    move-result v11

    .line 1117
    mul-int/2addr v11, v8

    .line 1118
    const/4 v12, 0x0

    .line 1119
    :goto_45e
    if-ge v12, v8, :cond_385

    .line 1120
    .line 1121
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1122
    .line 1123
    .line 1124
    move-result-object v13

    .line 1125
    instance-of v14, v13, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1126
    .line 1127
    if-eqz v14, :cond_476

    .line 1128
    .line 1129
    check-cast v13, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1130
    .line 1131
    invoke-virtual {v13}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 1132
    .line 1133
    .line 1134
    move-result v13

    .line 1135
    invoke-static {v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 1136
    .line 1137
    .line 1138
    move-result v14

    .line 1139
    add-int/2addr v14, v13

    .line 1140
    add-int/2addr v14, v11

    .line 1141
    move v11, v14

    .line 1142
    goto :goto_47e

    .line 1143
    :cond_476
    check-cast v13, Ljava/lang/String;

    .line 1144
    .line 1145
    invoke-static {v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 1146
    .line 1147
    .line 1148
    move-result v13

    .line 1149
    add-int/2addr v13, v11

    .line 1150
    move v11, v13

    .line 1151
    :goto_47e
    add-int/lit8 v12, v12, 0x1

    .line 1152
    .line 1153
    goto :goto_45e

    .line 1154
    :pswitch_481
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1155
    .line 1156
    .line 1157
    move-result-object v5

    .line 1158
    check-cast v5, Ljava/util/List;

    .line 1159
    .line 1160
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1161
    .line 1162
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1163
    .line 1164
    .line 1165
    move-result v5

    .line 1166
    if-nez v5, :cond_491

    .line 1167
    .line 1168
    const/4 v8, 0x0

    .line 1169
    goto :goto_498

    .line 1170
    :cond_491
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1171
    .line 1172
    .line 1173
    move-result v8

    .line 1174
    add-int/lit8 v8, v8, 0x1

    .line 1175
    .line 1176
    mul-int/2addr v8, v5

    .line 1177
    :goto_498
    add-int/2addr v10, v8

    .line 1178
    goto/16 :goto_698

    .line 1179
    .line 1180
    :pswitch_49b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1181
    .line 1182
    .line 1183
    move-result-object v5

    .line 1184
    check-cast v5, Ljava/util/List;

    .line 1185
    .line 1186
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 1187
    .line 1188
    .line 1189
    move-result v5

    .line 1190
    goto/16 :goto_6f

    .line 1191
    .line 1192
    :pswitch_4a7
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v5

    .line 1196
    check-cast v5, Ljava/util/List;

    .line 1197
    .line 1198
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 1199
    .line 1200
    .line 1201
    move-result v5

    .line 1202
    goto/16 :goto_6f

    .line 1203
    .line 1204
    :pswitch_4b3
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1205
    .line 1206
    .line 1207
    move-result-object v5

    .line 1208
    check-cast v5, Ljava/util/List;

    .line 1209
    .line 1210
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1211
    .line 1212
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1213
    .line 1214
    .line 1215
    move-result v8

    .line 1216
    if-nez v8, :cond_4c3

    .line 1217
    .line 1218
    goto/16 :goto_379

    .line 1219
    .line 1220
    :cond_4c3
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    .line 1221
    .line 1222
    .line 1223
    move-result v5

    .line 1224
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1225
    .line 1226
    .line 1227
    move-result v11

    .line 1228
    goto/16 :goto_383

    .line 1229
    .line 1230
    :pswitch_4cd
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1231
    .line 1232
    .line 1233
    move-result-object v5

    .line 1234
    check-cast v5, Ljava/util/List;

    .line 1235
    .line 1236
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1237
    .line 1238
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1239
    .line 1240
    .line 1241
    move-result v8

    .line 1242
    if-nez v8, :cond_4dd

    .line 1243
    .line 1244
    goto/16 :goto_379

    .line 1245
    .line 1246
    :cond_4dd
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    .line 1247
    .line 1248
    .line 1249
    move-result v5

    .line 1250
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1251
    .line 1252
    .line 1253
    move-result v11

    .line 1254
    goto/16 :goto_383

    .line 1255
    .line 1256
    :pswitch_4e7
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v5

    .line 1260
    check-cast v5, Ljava/util/List;

    .line 1261
    .line 1262
    sget-object v8, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1263
    .line 1264
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1265
    .line 1266
    .line 1267
    move-result v8

    .line 1268
    if-nez v8, :cond_4f7

    .line 1269
    .line 1270
    goto/16 :goto_379

    .line 1271
    .line 1272
    :cond_4f7
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    .line 1273
    .line 1274
    .line 1275
    move-result v8

    .line 1276
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1277
    .line 1278
    .line 1279
    move-result v5

    .line 1280
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1281
    .line 1282
    .line 1283
    move-result v11

    .line 1284
    mul-int/2addr v11, v5

    .line 1285
    add-int/2addr v11, v8

    .line 1286
    goto/16 :goto_385

    .line 1287
    .line 1288
    :pswitch_507
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1289
    .line 1290
    .line 1291
    move-result-object v5

    .line 1292
    check-cast v5, Ljava/util/List;

    .line 1293
    .line 1294
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 1295
    .line 1296
    .line 1297
    move-result v5

    .line 1298
    goto/16 :goto_6f

    .line 1299
    .line 1300
    :pswitch_513
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1301
    .line 1302
    .line 1303
    move-result-object v5

    .line 1304
    check-cast v5, Ljava/util/List;

    .line 1305
    .line 1306
    invoke-static {v12, v5}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 1307
    .line 1308
    .line 1309
    move-result v5

    .line 1310
    goto/16 :goto_6f

    .line 1311
    .line 1312
    :pswitch_51f
    move v5, v13

    .line 1313
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1314
    .line 1315
    .line 1316
    move-result v5

    .line 1317
    if-eqz v5, :cond_698

    .line 1318
    .line 1319
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v5

    .line 1323
    check-cast v5, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 1324
    .line 1325
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 1326
    .line 1327
    .line 1328
    move-result-object v8

    .line 1329
    sget-object v11, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1330
    .line 1331
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1332
    .line 1333
    .line 1334
    move-result v11

    .line 1335
    mul-int/lit8 v11, v11, 0x2

    .line 1336
    .line 1337
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 1338
    .line 1339
    invoke-virtual {v5, v8}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 1340
    .line 1341
    .line 1342
    move-result v5

    .line 1343
    goto/16 :goto_9a

    .line 1344
    .line 1345
    :pswitch_540
    move v5, v13

    .line 1346
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1347
    .line 1348
    .line 1349
    move-result v5

    .line 1350
    if-eqz v5, :cond_555

    .line 1351
    .line 1352
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1353
    .line 1354
    .line 1355
    move-result-wide v13

    .line 1356
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1357
    .line 1358
    .line 1359
    move-result v0

    .line 1360
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    .line 1361
    .line 1362
    .line 1363
    move-result v5

    .line 1364
    :goto_553
    add-int/2addr v5, v0

    .line 1365
    add-int/2addr v10, v5

    .line 1366
    :cond_555
    :goto_555
    move-object/from16 v0, p0

    .line 1367
    .line 1368
    goto/16 :goto_698

    .line 1369
    .line 1370
    :pswitch_559
    move v5, v13

    .line 1371
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1372
    .line 1373
    .line 1374
    move-result v5

    .line 1375
    if-eqz v5, :cond_555

    .line 1376
    .line 1377
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1378
    .line 1379
    .line 1380
    move-result v0

    .line 1381
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1382
    .line 1383
    .line 1384
    move-result v5

    .line 1385
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    .line 1386
    .line 1387
    .line 1388
    move-result v0

    .line 1389
    :goto_56c
    add-int/2addr v0, v5

    .line 1390
    :goto_56d
    add-int/2addr v10, v0

    .line 1391
    goto :goto_555

    .line 1392
    :pswitch_56f
    move v5, v13

    .line 1393
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1394
    .line 1395
    .line 1396
    move-result v5

    .line 1397
    if-eqz v5, :cond_57d

    .line 1398
    .line 1399
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1400
    .line 1401
    .line 1402
    move-result v0

    .line 1403
    :goto_57a
    add-int/lit8 v0, v0, 0x8

    .line 1404
    .line 1405
    :goto_57c
    add-int/2addr v10, v0

    .line 1406
    :cond_57d
    move-object/from16 v0, p0

    .line 1407
    .line 1408
    move-object/from16 v1, p1

    .line 1409
    .line 1410
    goto/16 :goto_698

    .line 1411
    .line 1412
    :pswitch_583
    move v5, v13

    .line 1413
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1414
    .line 1415
    .line 1416
    move-result v5

    .line 1417
    if-eqz v5, :cond_57d

    .line 1418
    .line 1419
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1420
    .line 1421
    .line 1422
    move-result v0

    .line 1423
    :goto_58e
    add-int/lit8 v0, v0, 0x4

    .line 1424
    .line 1425
    goto :goto_57c

    .line 1426
    :pswitch_591
    move v5, v13

    .line 1427
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1428
    .line 1429
    .line 1430
    move-result v5

    .line 1431
    if-eqz v5, :cond_555

    .line 1432
    .line 1433
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1434
    .line 1435
    .line 1436
    move-result v0

    .line 1437
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1438
    .line 1439
    .line 1440
    move-result v5

    .line 1441
    int-to-long v11, v0

    .line 1442
    invoke-static {v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 1443
    .line 1444
    .line 1445
    move-result v0

    .line 1446
    goto :goto_56c

    .line 1447
    :pswitch_5a6
    move v5, v13

    .line 1448
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1449
    .line 1450
    .line 1451
    move-result v5

    .line 1452
    if-eqz v5, :cond_555

    .line 1453
    .line 1454
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1455
    .line 1456
    .line 1457
    move-result v0

    .line 1458
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1459
    .line 1460
    .line 1461
    move-result v5

    .line 1462
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 1463
    .line 1464
    .line 1465
    move-result v0

    .line 1466
    goto :goto_56c

    .line 1467
    :pswitch_5ba
    move v5, v13

    .line 1468
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1469
    .line 1470
    .line 1471
    move-result v5

    .line 1472
    if-eqz v5, :cond_555

    .line 1473
    .line 1474
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1475
    .line 1476
    .line 1477
    move-result-object v0

    .line 1478
    check-cast v0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1479
    .line 1480
    invoke-static {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/appsearch/protobuf/ByteString;)I

    .line 1481
    .line 1482
    .line 1483
    move-result v0

    .line 1484
    goto :goto_56d

    .line 1485
    :pswitch_5cc
    move v5, v13

    .line 1486
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1487
    .line 1488
    .line 1489
    move-result v5

    .line 1490
    if-eqz v5, :cond_698

    .line 1491
    .line 1492
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v5

    .line 1496
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 1497
    .line 1498
    .line 1499
    move-result-object v8

    .line 1500
    sget-object v11, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1501
    .line 1502
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 1503
    .line 1504
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1505
    .line 1506
    .line 1507
    move-result v11

    .line 1508
    invoke-virtual {v5, v8}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 1509
    .line 1510
    .line 1511
    move-result v5

    .line 1512
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 1513
    .line 1514
    .line 1515
    move-result v8

    .line 1516
    add-int/2addr v8, v5

    .line 1517
    add-int/2addr v8, v11

    .line 1518
    add-int/2addr v10, v8

    .line 1519
    goto/16 :goto_698

    .line 1520
    .line 1521
    :pswitch_5f0
    move v5, v13

    .line 1522
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1523
    .line 1524
    .line 1525
    move-result v5

    .line 1526
    if-eqz v5, :cond_555

    .line 1527
    .line 1528
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1529
    .line 1530
    .line 1531
    move-result-object v0

    .line 1532
    instance-of v5, v0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1533
    .line 1534
    if-eqz v5, :cond_609

    .line 1535
    .line 1536
    check-cast v0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 1537
    .line 1538
    invoke-static {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/appsearch/protobuf/ByteString;)I

    .line 1539
    .line 1540
    .line 1541
    move-result v0

    .line 1542
    :goto_605
    add-int/2addr v0, v10

    .line 1543
    move v10, v0

    .line 1544
    goto/16 :goto_555

    .line 1545
    .line 1546
    :cond_609
    check-cast v0, Ljava/lang/String;

    .line 1547
    .line 1548
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1549
    .line 1550
    .line 1551
    move-result v5

    .line 1552
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 1553
    .line 1554
    .line 1555
    move-result v0

    .line 1556
    add-int/2addr v0, v5

    .line 1557
    goto :goto_605

    .line 1558
    :pswitch_615
    move v5, v13

    .line 1559
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1560
    .line 1561
    .line 1562
    move-result v5

    .line 1563
    if-eqz v5, :cond_57d

    .line 1564
    .line 1565
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1566
    .line 1567
    .line 1568
    move-result v0

    .line 1569
    add-int/lit8 v0, v0, 0x1

    .line 1570
    .line 1571
    goto/16 :goto_57c

    .line 1572
    .line 1573
    :pswitch_624
    move v5, v13

    .line 1574
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1575
    .line 1576
    .line 1577
    move-result v5

    .line 1578
    if-eqz v5, :cond_57d

    .line 1579
    .line 1580
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1581
    .line 1582
    .line 1583
    move-result v0

    .line 1584
    goto/16 :goto_58e

    .line 1585
    .line 1586
    :pswitch_631
    move v5, v13

    .line 1587
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1588
    .line 1589
    .line 1590
    move-result v5

    .line 1591
    if-eqz v5, :cond_57d

    .line 1592
    .line 1593
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1594
    .line 1595
    .line 1596
    move-result v0

    .line 1597
    goto/16 :goto_57a

    .line 1598
    .line 1599
    :pswitch_63e
    move v5, v13

    .line 1600
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1601
    .line 1602
    .line 1603
    move-result v5

    .line 1604
    if-eqz v5, :cond_555

    .line 1605
    .line 1606
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1607
    .line 1608
    .line 1609
    move-result v0

    .line 1610
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1611
    .line 1612
    .line 1613
    move-result v5

    .line 1614
    int-to-long v11, v0

    .line 1615
    invoke-static {v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 1616
    .line 1617
    .line 1618
    move-result v0

    .line 1619
    goto/16 :goto_56c

    .line 1620
    .line 1621
    :pswitch_654
    move v5, v13

    .line 1622
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1623
    .line 1624
    .line 1625
    move-result v5

    .line 1626
    if-eqz v5, :cond_555

    .line 1627
    .line 1628
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1629
    .line 1630
    .line 1631
    move-result-wide v13

    .line 1632
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1633
    .line 1634
    .line 1635
    move-result v0

    .line 1636
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 1637
    .line 1638
    .line 1639
    move-result v5

    .line 1640
    goto/16 :goto_553

    .line 1641
    .line 1642
    :pswitch_669
    move v5, v13

    .line 1643
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1644
    .line 1645
    .line 1646
    move-result v5

    .line 1647
    if-eqz v5, :cond_555

    .line 1648
    .line 1649
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1650
    .line 1651
    .line 1652
    move-result-wide v13

    .line 1653
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1654
    .line 1655
    .line 1656
    move-result v0

    .line 1657
    invoke-static {v13, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    .line 1658
    .line 1659
    .line 1660
    move-result v5

    .line 1661
    goto/16 :goto_553

    .line 1662
    .line 1663
    :pswitch_67e
    move v5, v13

    .line 1664
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1665
    .line 1666
    .line 1667
    move-result v5

    .line 1668
    if-eqz v5, :cond_57d

    .line 1669
    .line 1670
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1671
    .line 1672
    .line 1673
    move-result v0

    .line 1674
    goto/16 :goto_58e

    .line 1675
    .line 1676
    :pswitch_68b
    move v5, v13

    .line 1677
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1678
    .line 1679
    .line 1680
    move-result v5

    .line 1681
    if-eqz v5, :cond_698

    .line 1682
    .line 1683
    invoke-static {v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeTagSize(I)I

    .line 1684
    .line 1685
    .line 1686
    move-result v5

    .line 1687
    goto/16 :goto_a6

    .line 1688
    .line 1689
    :cond_698
    :goto_698
    add-int/lit8 v2, v2, 0x3

    .line 1690
    .line 1691
    goto/16 :goto_f

    .line 1692
    .line 1693
    :cond_69c
    iget-object v0, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 1694
    .line 1695
    check-cast v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 1696
    .line 1697
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1698
    .line 1699
    .line 1700
    iget-object v0, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 1701
    .line 1702
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->getSerializedSize()I

    .line 1703
    .line 1704
    .line 1705
    move-result v0

    .line 1706
    add-int/2addr v0, v10

    .line 1707
    return v0

    .line 1708
    nop

    :pswitch_data_6ac
    .packed-switch 0x0
        :pswitch_68b
        :pswitch_67e
        :pswitch_669
        :pswitch_654
        :pswitch_63e
        :pswitch_631
        :pswitch_624
        :pswitch_615
        :pswitch_5f0
        :pswitch_5cc
        :pswitch_5ba
        :pswitch_5a6
        :pswitch_591
        :pswitch_583
        :pswitch_56f
        :pswitch_559
        :pswitch_540
        :pswitch_51f
        :pswitch_513
        :pswitch_507
        :pswitch_4e7
        :pswitch_4cd
        :pswitch_4b3
        :pswitch_4a7
        :pswitch_49b
        :pswitch_481
        :pswitch_448
        :pswitch_416
        :pswitch_3e8
        :pswitch_3d0
        :pswitch_3b8
        :pswitch_3ac
        :pswitch_3a0
        :pswitch_388
        :pswitch_36b
        :pswitch_351
        :pswitch_337
        :pswitch_321
        :pswitch_30b
        :pswitch_2f5
        :pswitch_2db
        :pswitch_2c1
        :pswitch_2a9
        :pswitch_294
        :pswitch_27f
        :pswitch_266
        :pswitch_24d
        :pswitch_238
        :pswitch_221
        :pswitch_1ec
        :pswitch_1af
        :pswitch_1a3
        :pswitch_197
        :pswitch_183
        :pswitch_16f
        :pswitch_15a
        :pswitch_14e
        :pswitch_142
        :pswitch_134
        :pswitch_110
        :pswitch_ee
        :pswitch_dd
        :pswitch_ca
        :pswitch_b6
        :pswitch_a9
        :pswitch_9c
        :pswitch_88
        :pswitch_72
        :pswitch_50
    .end packed-switch
.end method

.method public final hashCode(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)I
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_5
    if-ge v2, v1, :cond_24c

    .line 7
    .line 8
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 9
    .line 10
    .line 11
    move-result v4

    .line 12
    aget v5, v0, v2

    .line 13
    .line 14
    const v6, 0xfffff

    .line 15
    .line 16
    .line 17
    and-int/2addr v6, v4

    .line 18
    int-to-long v6, v6

    .line 19
    invoke-static {v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    const/16 v8, 0x4d5

    .line 24
    .line 25
    const/16 v9, 0x4cf

    .line 26
    .line 27
    const/16 v10, 0x25

    .line 28
    .line 29
    packed-switch v4, :pswitch_data_25e

    .line 30
    .line 31
    .line 32
    goto/16 :goto_248

    .line 33
    .line 34
    :pswitch_21
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_248

    .line 39
    .line 40
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    mul-int/lit8 v3, v3, 0x35

    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    :goto_31
    add-int/2addr v4, v3

    .line 51
    move v3, v4

    .line 52
    goto/16 :goto_248

    .line 53
    .line 54
    :pswitch_35
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    if-eqz v4, :cond_248

    .line 59
    .line 60
    mul-int/lit8 v3, v3, 0x35

    .line 61
    .line 62
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 63
    .line 64
    .line 65
    move-result-wide v4

    .line 66
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    goto :goto_31

    .line 71
    :pswitch_46
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    if-eqz v4, :cond_248

    .line 76
    .line 77
    mul-int/lit8 v3, v3, 0x35

    .line 78
    .line 79
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    goto :goto_31

    .line 84
    :pswitch_53
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-eqz v4, :cond_248

    .line 89
    .line 90
    mul-int/lit8 v3, v3, 0x35

    .line 91
    .line 92
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 93
    .line 94
    .line 95
    move-result-wide v4

    .line 96
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 97
    .line 98
    .line 99
    move-result v4

    .line 100
    goto :goto_31

    .line 101
    :pswitch_64
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    if-eqz v4, :cond_248

    .line 106
    .line 107
    mul-int/lit8 v3, v3, 0x35

    .line 108
    .line 109
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    goto :goto_31

    .line 114
    :pswitch_71
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 115
    .line 116
    .line 117
    move-result v4

    .line 118
    if-eqz v4, :cond_248

    .line 119
    .line 120
    mul-int/lit8 v3, v3, 0x35

    .line 121
    .line 122
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    goto :goto_31

    .line 127
    :pswitch_7e
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_248

    .line 132
    .line 133
    mul-int/lit8 v3, v3, 0x35

    .line 134
    .line 135
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 136
    .line 137
    .line 138
    move-result v4

    .line 139
    goto :goto_31

    .line 140
    :pswitch_8b
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    if-eqz v4, :cond_248

    .line 145
    .line 146
    mul-int/lit8 v3, v3, 0x35

    .line 147
    .line 148
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 153
    .line 154
    .line 155
    move-result v4

    .line 156
    goto :goto_31

    .line 157
    :pswitch_9c
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-eqz v4, :cond_248

    .line 162
    .line 163
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v4

    .line 167
    mul-int/lit8 v3, v3, 0x35

    .line 168
    .line 169
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 170
    .line 171
    .line 172
    move-result v4

    .line 173
    goto :goto_31

    .line 174
    :pswitch_ad
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 175
    .line 176
    .line 177
    move-result v4

    .line 178
    if-eqz v4, :cond_248

    .line 179
    .line 180
    mul-int/lit8 v3, v3, 0x35

    .line 181
    .line 182
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v4

    .line 186
    check-cast v4, Ljava/lang/String;

    .line 187
    .line 188
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    goto/16 :goto_31

    .line 193
    .line 194
    :pswitch_c1
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 195
    .line 196
    .line 197
    move-result v4

    .line 198
    if-eqz v4, :cond_248

    .line 199
    .line 200
    mul-int/lit8 v3, v3, 0x35

    .line 201
    .line 202
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v4

    .line 206
    check-cast v4, Ljava/lang/Boolean;

    .line 207
    .line 208
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 209
    .line 210
    .line 211
    move-result v4

    .line 212
    sget-object v5, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 213
    .line 214
    if-eqz v4, :cond_d8

    .line 215
    .line 216
    :goto_d7
    move v8, v9

    .line 217
    :cond_d8
    add-int/2addr v8, v3

    .line 218
    move v3, v8

    .line 219
    goto/16 :goto_248

    .line 220
    .line 221
    :pswitch_dc
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    if-eqz v4, :cond_248

    .line 226
    .line 227
    mul-int/lit8 v3, v3, 0x35

    .line 228
    .line 229
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 230
    .line 231
    .line 232
    move-result v4

    .line 233
    goto/16 :goto_31

    .line 234
    .line 235
    :pswitch_ea
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    if-eqz v4, :cond_248

    .line 240
    .line 241
    mul-int/lit8 v3, v3, 0x35

    .line 242
    .line 243
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 244
    .line 245
    .line 246
    move-result-wide v4

    .line 247
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 248
    .line 249
    .line 250
    move-result v4

    .line 251
    goto/16 :goto_31

    .line 252
    .line 253
    :pswitch_fc
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 254
    .line 255
    .line 256
    move-result v4

    .line 257
    if-eqz v4, :cond_248

    .line 258
    .line 259
    mul-int/lit8 v3, v3, 0x35

    .line 260
    .line 261
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 262
    .line 263
    .line 264
    move-result v4

    .line 265
    goto/16 :goto_31

    .line 266
    .line 267
    :pswitch_10a
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 268
    .line 269
    .line 270
    move-result v4

    .line 271
    if-eqz v4, :cond_248

    .line 272
    .line 273
    mul-int/lit8 v3, v3, 0x35

    .line 274
    .line 275
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 276
    .line 277
    .line 278
    move-result-wide v4

    .line 279
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 280
    .line 281
    .line 282
    move-result v4

    .line 283
    goto/16 :goto_31

    .line 284
    .line 285
    :pswitch_11c
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 286
    .line 287
    .line 288
    move-result v4

    .line 289
    if-eqz v4, :cond_248

    .line 290
    .line 291
    mul-int/lit8 v3, v3, 0x35

    .line 292
    .line 293
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 294
    .line 295
    .line 296
    move-result-wide v4

    .line 297
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 298
    .line 299
    .line 300
    move-result v4

    .line 301
    goto/16 :goto_31

    .line 302
    .line 303
    :pswitch_12e
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 304
    .line 305
    .line 306
    move-result v4

    .line 307
    if-eqz v4, :cond_248

    .line 308
    .line 309
    mul-int/lit8 v3, v3, 0x35

    .line 310
    .line 311
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v4

    .line 315
    check-cast v4, Ljava/lang/Float;

    .line 316
    .line 317
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 318
    .line 319
    .line 320
    move-result v4

    .line 321
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 322
    .line 323
    .line 324
    move-result v4

    .line 325
    goto/16 :goto_31

    .line 326
    .line 327
    :pswitch_146
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 328
    .line 329
    .line 330
    move-result v4

    .line 331
    if-eqz v4, :cond_248

    .line 332
    .line 333
    mul-int/lit8 v3, v3, 0x35

    .line 334
    .line 335
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v4

    .line 339
    check-cast v4, Ljava/lang/Double;

    .line 340
    .line 341
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 342
    .line 343
    .line 344
    move-result-wide v4

    .line 345
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 346
    .line 347
    .line 348
    move-result-wide v4

    .line 349
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 350
    .line 351
    .line 352
    move-result v4

    .line 353
    goto/16 :goto_31

    .line 354
    .line 355
    :pswitch_162
    mul-int/lit8 v3, v3, 0x35

    .line 356
    .line 357
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v4

    .line 361
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 362
    .line 363
    .line 364
    move-result v4

    .line 365
    goto/16 :goto_31

    .line 366
    .line 367
    :pswitch_16e
    mul-int/lit8 v3, v3, 0x35

    .line 368
    .line 369
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v4

    .line 373
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 374
    .line 375
    .line 376
    move-result v4

    .line 377
    goto/16 :goto_31

    .line 378
    .line 379
    :pswitch_17a
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    move-result-object v4

    .line 383
    if-eqz v4, :cond_184

    .line 384
    .line 385
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 386
    .line 387
    .line 388
    move-result v10

    .line 389
    :cond_184
    :goto_184
    mul-int/lit8 v3, v3, 0x35

    .line 390
    .line 391
    add-int/2addr v3, v10

    .line 392
    goto/16 :goto_248

    .line 393
    .line 394
    :pswitch_189
    mul-int/lit8 v3, v3, 0x35

    .line 395
    .line 396
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 397
    .line 398
    .line 399
    move-result-wide v4

    .line 400
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 401
    .line 402
    .line 403
    move-result v4

    .line 404
    goto/16 :goto_31

    .line 405
    .line 406
    :pswitch_195
    mul-int/lit8 v3, v3, 0x35

    .line 407
    .line 408
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 409
    .line 410
    .line 411
    move-result v4

    .line 412
    goto/16 :goto_31

    .line 413
    .line 414
    :pswitch_19d
    mul-int/lit8 v3, v3, 0x35

    .line 415
    .line 416
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 417
    .line 418
    .line 419
    move-result-wide v4

    .line 420
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 421
    .line 422
    .line 423
    move-result v4

    .line 424
    goto/16 :goto_31

    .line 425
    .line 426
    :pswitch_1a9
    mul-int/lit8 v3, v3, 0x35

    .line 427
    .line 428
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 429
    .line 430
    .line 431
    move-result v4

    .line 432
    goto/16 :goto_31

    .line 433
    .line 434
    :pswitch_1b1
    mul-int/lit8 v3, v3, 0x35

    .line 435
    .line 436
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 437
    .line 438
    .line 439
    move-result v4

    .line 440
    goto/16 :goto_31

    .line 441
    .line 442
    :pswitch_1b9
    mul-int/lit8 v3, v3, 0x35

    .line 443
    .line 444
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 445
    .line 446
    .line 447
    move-result v4

    .line 448
    goto/16 :goto_31

    .line 449
    .line 450
    :pswitch_1c1
    mul-int/lit8 v3, v3, 0x35

    .line 451
    .line 452
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 453
    .line 454
    .line 455
    move-result-object v4

    .line 456
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 457
    .line 458
    .line 459
    move-result v4

    .line 460
    goto/16 :goto_31

    .line 461
    .line 462
    :pswitch_1cd
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v4

    .line 466
    if-eqz v4, :cond_184

    .line 467
    .line 468
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 469
    .line 470
    .line 471
    move-result v10

    .line 472
    goto :goto_184

    .line 473
    :pswitch_1d8
    mul-int/lit8 v3, v3, 0x35

    .line 474
    .line 475
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 476
    .line 477
    .line 478
    move-result-object v4

    .line 479
    check-cast v4, Ljava/lang/String;

    .line 480
    .line 481
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 482
    .line 483
    .line 484
    move-result v4

    .line 485
    goto/16 :goto_31

    .line 486
    .line 487
    :pswitch_1e6
    mul-int/lit8 v3, v3, 0x35

    .line 488
    .line 489
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 490
    .line 491
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 492
    .line 493
    .line 494
    move-result v4

    .line 495
    sget-object v5, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 496
    .line 497
    if-eqz v4, :cond_d8

    .line 498
    .line 499
    goto/16 :goto_d7

    .line 500
    .line 501
    :pswitch_1f4
    mul-int/lit8 v3, v3, 0x35

    .line 502
    .line 503
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 504
    .line 505
    .line 506
    move-result v4

    .line 507
    goto/16 :goto_31

    .line 508
    .line 509
    :pswitch_1fc
    mul-int/lit8 v3, v3, 0x35

    .line 510
    .line 511
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 512
    .line 513
    .line 514
    move-result-wide v4

    .line 515
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 516
    .line 517
    .line 518
    move-result v4

    .line 519
    goto/16 :goto_31

    .line 520
    .line 521
    :pswitch_208
    mul-int/lit8 v3, v3, 0x35

    .line 522
    .line 523
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 524
    .line 525
    .line 526
    move-result v4

    .line 527
    goto/16 :goto_31

    .line 528
    .line 529
    :pswitch_210
    mul-int/lit8 v3, v3, 0x35

    .line 530
    .line 531
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 532
    .line 533
    .line 534
    move-result-wide v4

    .line 535
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 536
    .line 537
    .line 538
    move-result v4

    .line 539
    goto/16 :goto_31

    .line 540
    .line 541
    :pswitch_21c
    mul-int/lit8 v3, v3, 0x35

    .line 542
    .line 543
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 544
    .line 545
    .line 546
    move-result-wide v4

    .line 547
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 548
    .line 549
    .line 550
    move-result v4

    .line 551
    goto/16 :goto_31

    .line 552
    .line 553
    :pswitch_228
    mul-int/lit8 v3, v3, 0x35

    .line 554
    .line 555
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 556
    .line 557
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 558
    .line 559
    .line 560
    move-result v4

    .line 561
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 562
    .line 563
    .line 564
    move-result v4

    .line 565
    goto/16 :goto_31

    .line 566
    .line 567
    :pswitch_236
    mul-int/lit8 v3, v3, 0x35

    .line 568
    .line 569
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 570
    .line 571
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 572
    .line 573
    .line 574
    move-result-wide v4

    .line 575
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 576
    .line 577
    .line 578
    move-result-wide v4

    .line 579
    invoke-static {v4, v5}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 580
    .line 581
    .line 582
    move-result v4

    .line 583
    goto/16 :goto_31

    .line 584
    .line 585
    :cond_248
    :goto_248
    add-int/lit8 v2, v2, 0x3

    .line 586
    .line 587
    goto/16 :goto_5

    .line 588
    .line 589
    :cond_24c
    mul-int/lit8 v3, v3, 0x35

    .line 590
    .line 591
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 592
    .line 593
    check-cast p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 594
    .line 595
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 596
    .line 597
    .line 598
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 599
    .line 600
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->hashCode()I

    .line 601
    .line 602
    .line 603
    move-result p0

    .line 604
    add-int/2addr p0, v3

    .line 605
    return p0

    .line 606
    nop

    .line 607
    :pswitch_data_25e
    .packed-switch 0x0
        :pswitch_236
        :pswitch_228
        :pswitch_21c
        :pswitch_210
        :pswitch_208
        :pswitch_1fc
        :pswitch_1f4
        :pswitch_1e6
        :pswitch_1d8
        :pswitch_1cd
        :pswitch_1c1
        :pswitch_1b9
        :pswitch_1b1
        :pswitch_1a9
        :pswitch_19d
        :pswitch_195
        :pswitch_189
        :pswitch_17a
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_162
        :pswitch_146
        :pswitch_12e
        :pswitch_11c
        :pswitch_10a
        :pswitch_fc
        :pswitch_ea
        :pswitch_dc
        :pswitch_c1
        :pswitch_ad
        :pswitch_9c
        :pswitch_8b
        :pswitch_7e
        :pswitch_71
        :pswitch_64
        :pswitch_53
        :pswitch_46
        :pswitch_35
        :pswitch_21
    .end packed-switch
.end method

.method public final isFieldPresent(ILjava/lang/Object;)Z
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 v1, p1, 0x2

    .line 4
    .line 5
    aget v0, v0, v1

    .line 6
    .line 7
    const v1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int v2, v0, v1

    .line 11
    .line 12
    int-to-long v2, v2

    .line 13
    const-wide/32 v4, 0xfffff

    .line 14
    .line 15
    .line 16
    cmp-long v4, v2, v4

    .line 17
    .line 18
    const/4 v5, 0x1

    .line 19
    if-nez v4, :cond_e8

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    and-int p1, p0, v1

    .line 26
    .line 27
    int-to-long v0, p1

    .line 28
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    const-wide/16 v2, 0x0

    .line 33
    .line 34
    packed-switch p0, :pswitch_data_f6

    .line 35
    .line 36
    .line 37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 38
    .line 39
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 40
    .line 41
    .line 42
    throw p0

    .line 43
    :pswitch_2a
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    if-eqz p0, :cond_f4

    .line 48
    .line 49
    goto/16 :goto_f3

    .line 50
    .line 51
    :pswitch_32
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 52
    .line 53
    .line 54
    move-result-wide p0

    .line 55
    cmp-long p0, p0, v2

    .line 56
    .line 57
    if-eqz p0, :cond_f4

    .line 58
    .line 59
    goto/16 :goto_f3

    .line 60
    .line 61
    :pswitch_3c
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    if-eqz p0, :cond_f4

    .line 66
    .line 67
    goto/16 :goto_f3

    .line 68
    .line 69
    :pswitch_44
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 70
    .line 71
    .line 72
    move-result-wide p0

    .line 73
    cmp-long p0, p0, v2

    .line 74
    .line 75
    if-eqz p0, :cond_f4

    .line 76
    .line 77
    goto/16 :goto_f3

    .line 78
    .line 79
    :pswitch_4e
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    if-eqz p0, :cond_f4

    .line 84
    .line 85
    goto/16 :goto_f3

    .line 86
    .line 87
    :pswitch_56
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-eqz p0, :cond_f4

    .line 92
    .line 93
    goto/16 :goto_f3

    .line 94
    .line 95
    :pswitch_5e
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    if-eqz p0, :cond_f4

    .line 100
    .line 101
    goto/16 :goto_f3

    .line 102
    .line 103
    :pswitch_66
    sget-object p0, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 104
    .line 105
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    xor-int/2addr p0, v5

    .line 114
    return p0

    .line 115
    :pswitch_72
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    if-eqz p0, :cond_f4

    .line 120
    .line 121
    goto/16 :goto_f3

    .line 122
    .line 123
    :pswitch_7a
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    instance-of p1, p0, Ljava/lang/String;

    .line 128
    .line 129
    if-eqz p1, :cond_8a

    .line 130
    .line 131
    check-cast p0, Ljava/lang/String;

    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    xor-int/2addr p0, v5

    .line 138
    return p0

    .line 139
    :cond_8a
    instance-of p1, p0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 140
    .line 141
    if-eqz p1, :cond_96

    .line 142
    .line 143
    sget-object p1, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 144
    .line 145
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    xor-int/2addr p0, v5

    .line 150
    return p0

    .line 151
    :cond_96
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 152
    .line 153
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 154
    .line 155
    .line 156
    throw p0

    .line 157
    :pswitch_9c
    sget-object p0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 158
    .line 159
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 160
    .line 161
    .line 162
    move-result p0

    .line 163
    return p0

    .line 164
    :pswitch_a3
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    if-eqz p0, :cond_f4

    .line 169
    .line 170
    goto :goto_f3

    .line 171
    :pswitch_aa
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 172
    .line 173
    .line 174
    move-result-wide p0

    .line 175
    cmp-long p0, p0, v2

    .line 176
    .line 177
    if-eqz p0, :cond_f4

    .line 178
    .line 179
    goto :goto_f3

    .line 180
    :pswitch_b3
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    if-eqz p0, :cond_f4

    .line 185
    .line 186
    goto :goto_f3

    .line 187
    :pswitch_ba
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 188
    .line 189
    .line 190
    move-result-wide p0

    .line 191
    cmp-long p0, p0, v2

    .line 192
    .line 193
    if-eqz p0, :cond_f4

    .line 194
    .line 195
    goto :goto_f3

    .line 196
    :pswitch_c3
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 197
    .line 198
    .line 199
    move-result-wide p0

    .line 200
    cmp-long p0, p0, v2

    .line 201
    .line 202
    if-eqz p0, :cond_f4

    .line 203
    .line 204
    goto :goto_f3

    .line 205
    :pswitch_cc
    sget-object p0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 206
    .line 207
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 208
    .line 209
    .line 210
    move-result p0

    .line 211
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 212
    .line 213
    .line 214
    move-result p0

    .line 215
    if-eqz p0, :cond_f4

    .line 216
    .line 217
    goto :goto_f3

    .line 218
    :pswitch_d9
    sget-object p0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 219
    .line 220
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 221
    .line 222
    .line 223
    move-result-wide p0

    .line 224
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 225
    .line 226
    .line 227
    move-result-wide p0

    .line 228
    cmp-long p0, p0, v2

    .line 229
    .line 230
    if-eqz p0, :cond_f4

    .line 231
    .line 232
    goto :goto_f3

    .line 233
    :cond_e8
    ushr-int/lit8 p0, v0, 0x14

    .line 234
    .line 235
    shl-int p0, v5, p0

    .line 236
    .line 237
    invoke-static {p2, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 238
    .line 239
    .line 240
    move-result p1

    .line 241
    and-int/2addr p0, p1

    .line 242
    if-eqz p0, :cond_f4

    .line 243
    .line 244
    :goto_f3
    return v5

    .line 245
    :cond_f4
    const/4 p0, 0x0

    .line 246
    return p0

    .line 247
    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_d9
        :pswitch_cc
        :pswitch_c3
        :pswitch_ba
        :pswitch_b3
        :pswitch_aa
        :pswitch_a3
        :pswitch_9c
        :pswitch_7a
        :pswitch_72
        :pswitch_66
        :pswitch_5e
        :pswitch_56
        :pswitch_4e
        :pswitch_44
        :pswitch_3c
        :pswitch_32
        :pswitch_2a
    .end packed-switch
.end method

.method public final isFieldPresent(Ljava/lang/Object;IIII)Z
    .registers 7

    const v0, 0xfffff

    if-ne p3, v0, :cond_a

    .line 247
    invoke-virtual {p0, p2, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result p0

    return p0

    :cond_a
    and-int p0, p4, p5

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v6, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 6
    .line 7
    const v7, 0xfffff

    .line 8
    .line 9
    .line 10
    const/4 v8, 0x0

    .line 11
    move v2, v7

    .line 12
    move v3, v8

    .line 13
    move v9, v3

    .line 14
    :goto_d
    iget v4, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkInitializedCount:I

    .line 15
    .line 16
    const/4 v5, 0x1

    .line 17
    if-ge v9, v4, :cond_e6

    .line 18
    .line 19
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->intArray:[I

    .line 20
    .line 21
    aget v4, v4, v9

    .line 22
    .line 23
    aget v10, v6, v4

    .line 24
    .line 25
    invoke-virtual {v0, v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 26
    .line 27
    .line 28
    move-result v11

    .line 29
    add-int/lit8 v12, v4, 0x2

    .line 30
    .line 31
    aget v12, v6, v12

    .line 32
    .line 33
    and-int v13, v12, v7

    .line 34
    .line 35
    ushr-int/lit8 v12, v12, 0x14

    .line 36
    .line 37
    shl-int/2addr v5, v12

    .line 38
    if-eq v13, v2, :cond_34

    .line 39
    .line 40
    if-eq v13, v7, :cond_30

    .line 41
    .line 42
    sget-object v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 43
    .line 44
    int-to-long v14, v13

    .line 45
    invoke-virtual {v2, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :cond_30
    move v2, v4

    .line 50
    move v4, v3

    .line 51
    move v3, v13

    .line 52
    goto :goto_3a

    .line 53
    :cond_34
    move/from16 v16, v3

    .line 54
    .line 55
    move v3, v2

    .line 56
    move v2, v4

    .line 57
    move/from16 v4, v16

    .line 58
    .line 59
    :goto_3a
    const/high16 v12, 0x10000000

    .line 60
    .line 61
    and-int/2addr v12, v11

    .line 62
    if-eqz v12, :cond_47

    .line 63
    .line 64
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 65
    .line 66
    .line 67
    move-result v12

    .line 68
    if-nez v12, :cond_47

    .line 69
    .line 70
    goto/16 :goto_df

    .line 71
    .line 72
    :cond_47
    invoke-static {v11}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 73
    .line 74
    .line 75
    move-result v12

    .line 76
    const/16 v13, 0x9

    .line 77
    .line 78
    if-eq v12, v13, :cond_c8

    .line 79
    .line 80
    const/16 v13, 0x11

    .line 81
    .line 82
    if-eq v12, v13, :cond_c8

    .line 83
    .line 84
    const/16 v5, 0x1b

    .line 85
    .line 86
    if-eq v12, v5, :cond_9f

    .line 87
    .line 88
    const/16 v5, 0x3c

    .line 89
    .line 90
    if-eq v12, v5, :cond_87

    .line 91
    .line 92
    const/16 v5, 0x44

    .line 93
    .line 94
    if-eq v12, v5, :cond_87

    .line 95
    .line 96
    const/16 v5, 0x31

    .line 97
    .line 98
    if-eq v12, v5, :cond_9f

    .line 99
    .line 100
    const/16 v5, 0x32

    .line 101
    .line 102
    if-eq v12, v5, :cond_69

    .line 103
    .line 104
    goto/16 :goto_e0

    .line 105
    .line 106
    :cond_69
    iget-object v5, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 107
    .line 108
    and-int v10, v11, v7

    .line 109
    .line 110
    int-to-long v10, v10

    .line 111
    invoke-static {v1, v10, v11}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v10

    .line 115
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    check-cast v10, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 119
    .line 120
    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    if-eqz v5, :cond_7e

    .line 125
    .line 126
    goto :goto_e0

    .line 127
    :cond_7e
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    const/4 v0, 0x0

    .line 135
    throw v0

    .line 136
    :cond_87
    invoke-virtual {v0, v1, v10, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 137
    .line 138
    .line 139
    move-result v5

    .line 140
    if-eqz v5, :cond_e0

    .line 141
    .line 142
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    and-int v5, v11, v7

    .line 147
    .line 148
    int-to-long v10, v5

    .line 149
    invoke-static {v1, v10, v11}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v5

    .line 153
    invoke-interface {v2, v5}, Lcom/android/server/appsearch/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v2

    .line 157
    if-nez v2, :cond_e0

    .line 158
    .line 159
    goto :goto_df

    .line 160
    :cond_9f
    and-int v5, v11, v7

    .line 161
    .line 162
    int-to-long v10, v5

    .line 163
    invoke-static {v1, v10, v11}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v5

    .line 167
    check-cast v5, Ljava/util/List;

    .line 168
    .line 169
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 170
    .line 171
    .line 172
    move-result v10

    .line 173
    if-eqz v10, :cond_af

    .line 174
    .line 175
    goto :goto_e0

    .line 176
    :cond_af
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    move v10, v8

    .line 181
    :goto_b4
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 182
    .line 183
    .line 184
    move-result v11

    .line 185
    if-ge v10, v11, :cond_e0

    .line 186
    .line 187
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v11

    .line 191
    invoke-interface {v2, v11}, Lcom/android/server/appsearch/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    move-result v11

    .line 195
    if-nez v11, :cond_c5

    .line 196
    .line 197
    goto :goto_df

    .line 198
    :cond_c5
    add-int/lit8 v10, v10, 0x1

    .line 199
    .line 200
    goto :goto_b4

    .line 201
    :cond_c8
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 202
    .line 203
    .line 204
    move-result v5

    .line 205
    if-eqz v5, :cond_e0

    .line 206
    .line 207
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 208
    .line 209
    .line 210
    move-result-object v2

    .line 211
    and-int v5, v11, v7

    .line 212
    .line 213
    int-to-long v10, v5

    .line 214
    invoke-static {v1, v10, v11}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v5

    .line 218
    invoke-interface {v2, v5}, Lcom/android/server/appsearch/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    move-result v2

    .line 222
    if-nez v2, :cond_e0

    .line 223
    .line 224
    :goto_df
    return v8

    .line 225
    :cond_e0
    :goto_e0
    add-int/lit8 v9, v9, 0x1

    .line 226
    .line 227
    move v2, v3

    .line 228
    move v3, v4

    .line 229
    goto/16 :goto_d

    .line 230
    .line 231
    :cond_e6
    return v5
.end method

.method public final isOneofPresent(Ljava/lang/Object;II)Z
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p3, p3, 0x2

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-ne p0, p2, :cond_13

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_13
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final makeImmutable(Ljava/lang/Object;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_a

    .line 8
    .line 9
    goto/16 :goto_a6

    .line 10
    .line 11
    :cond_a
    instance-of v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    if-eqz v1, :cond_1d

    .line 15
    .line 16
    move-object v1, p1

    .line 17
    check-cast v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 18
    .line 19
    const v3, 0x7fffffff

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1, v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    .line 23
    .line 24
    .line 25
    iput v2, v1, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 28
    .line 29
    .line 30
    :cond_1d
    array-length v1, v0

    .line 31
    move v3, v2

    .line 32
    :goto_1f
    if-ge v3, v1, :cond_95

    .line 33
    .line 34
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    const v5, 0xfffff

    .line 39
    .line 40
    .line 41
    and-int/2addr v5, v4

    .line 42
    int-to-long v5, v5

    .line 43
    invoke-static {v4}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/16 v7, 0x9

    .line 48
    .line 49
    if-eq v4, v7, :cond_7f

    .line 50
    .line 51
    const/16 v7, 0x3c

    .line 52
    .line 53
    if-eq v4, v7, :cond_69

    .line 54
    .line 55
    const/16 v7, 0x44

    .line 56
    .line 57
    if-eq v4, v7, :cond_69

    .line 58
    .line 59
    packed-switch v4, :pswitch_data_a8

    .line 60
    .line 61
    .line 62
    goto :goto_92

    .line 63
    :pswitch_3e
    sget-object v4, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 64
    .line 65
    invoke-virtual {v4, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    if-eqz v7, :cond_92

    .line 70
    .line 71
    iget-object v8, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 72
    .line 73
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    move-object v8, v7

    .line 77
    check-cast v8, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 78
    .line 79
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->makeImmutable()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    goto :goto_92

    .line 86
    :pswitch_55
    iget-object v4, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 87
    .line 88
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-static {p1, v5, v6}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    check-cast v4, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 96
    .line 97
    check-cast v4, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 98
    .line 99
    iget-boolean v5, v4, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 100
    .line 101
    if-eqz v5, :cond_92

    .line 102
    .line 103
    iput-boolean v2, v4, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 104
    .line 105
    goto :goto_92

    .line 106
    :cond_69
    aget v4, v0, v3

    .line 107
    .line 108
    invoke-virtual {p0, p1, v4, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-eqz v4, :cond_92

    .line 113
    .line 114
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    sget-object v7, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 119
    .line 120
    invoke-virtual {v7, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    invoke-interface {v4, v5}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    goto :goto_92

    .line 128
    :cond_7f
    :pswitch_7f
    invoke-virtual {p0, v3, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    if-eqz v4, :cond_92

    .line 133
    .line 134
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    sget-object v7, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 139
    .line 140
    invoke-virtual {v7, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    invoke-interface {v4, v5}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 145
    .line 146
    .line 147
    :cond_92
    :goto_92
    add-int/lit8 v3, v3, 0x3

    .line 148
    .line 149
    goto :goto_1f

    .line 150
    :cond_95
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 151
    .line 152
    check-cast p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 153
    .line 154
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 155
    .line 156
    .line 157
    check-cast p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 158
    .line 159
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 160
    .line 161
    iget-boolean p1, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 162
    .line 163
    if-eqz p1, :cond_a6

    .line 164
    .line 165
    iput-boolean v2, p0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 166
    .line 167
    :cond_a6
    :goto_a6
    return-void

    .line 168
    nop

    .line 169
    :pswitch_data_a8
    .packed-switch 0x11
        :pswitch_7f
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_3e
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    .line 1
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3
    iget-object v8, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 4
    iget-object v9, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->intArray:[I

    iget v10, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    iget v11, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkInitializedCount:I

    iget-object v12, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    const/4 v14, 0x0

    .line 5
    :goto_19
    :try_start_19
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->getFieldNumber()I

    move-result v0

    .line 6
    iget v3, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->minFieldNumber:I

    const/4 v15, 0x0

    if-lt v0, v3, :cond_2c

    iget v3, v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt v0, v3, :cond_2c

    .line 7
    invoke-virtual {v1, v0, v15}, Lcom/android/server/appsearch/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v3
    :try_end_2a
    .catchall {:try_start_19 .. :try_end_2a} :catchall_59

    :goto_2a
    move v7, v3

    goto :goto_2e

    :cond_2c
    const/4 v3, -0x1

    goto :goto_2a

    :goto_2e
    if-gez v7, :cond_74

    const v3, 0x7fffffff

    if-ne v0, v3, :cond_4f

    :goto_35
    if-ge v11, v10, :cond_3f

    .line 8
    aget v0, v9, v11

    .line 9
    invoke-virtual {v1, v0, v2, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_35

    :cond_3f
    if-eqz v14, :cond_813

    .line 10
    check-cast v8, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    :goto_46
    check-cast v14, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 12
    move-object v0, v2

    check-cast v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    :goto_4b
    iput-object v14, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    goto/16 :goto_813

    .line 13
    :cond_4f
    :try_start_4f
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v14, :cond_60

    .line 14
    invoke-virtual {v8, v2}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v14

    goto :goto_60

    :catchall_59
    move-exception v0

    move/from16 v19, v11

    :goto_5c
    move-object v11, v1

    move-object v1, v2

    goto/16 :goto_81d

    .line 15
    :cond_60
    :goto_60
    invoke-virtual {v8, v15, v4, v14}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_64
    .catchall {:try_start_4f .. :try_end_64} :catchall_59

    if-eqz v0, :cond_67

    goto :goto_19

    :cond_67
    :goto_67
    if-ge v11, v10, :cond_71

    .line 16
    aget v0, v9, v11

    .line 17
    invoke-virtual {v1, v0, v2, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_67

    :cond_71
    if-eqz v14, :cond_813

    :goto_73
    goto :goto_46

    .line 18
    :cond_74
    :try_start_74
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3
    :try_end_78
    .catchall {:try_start_74 .. :try_end_78} :catchall_59

    .line 19
    :try_start_78
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    move-result v5
    :try_end_7c
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_78 .. :try_end_7c} :catch_7e6
    .catchall {:try_start_78 .. :try_end_7c} :catchall_59

    const/16 v16, 0x0

    const/4 v13, 0x1

    packed-switch v5, :pswitch_data_838

    if-nez v14, :cond_92

    .line 20
    :try_start_84
    invoke-virtual {v8, v2}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v14

    goto :goto_92

    :catch_89
    move/from16 v19, v11

    move-object/from16 v20, v12

    :catch_8d
    :goto_8d
    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    goto/16 :goto_7ee

    .line 21
    :cond_92
    :goto_92
    invoke-virtual {v8, v15, v4, v14}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_96
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_84 .. :try_end_96} :catch_89
    .catchall {:try_start_84 .. :try_end_96} :catchall_59

    if-nez v0, :cond_b9

    :goto_98
    if-ge v11, v10, :cond_a2

    .line 22
    aget v0, v9, v11

    .line 23
    invoke-virtual {v1, v0, v2, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_98

    :cond_a2
    if-eqz v14, :cond_813

    goto :goto_73

    .line 24
    :pswitch_a5
    :try_start_a5
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 25
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v5

    const/4 v13, 0x3

    .line 26
    invoke-virtual {v4, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 27
    invoke-virtual {v4, v3, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 28
    invoke-virtual {v1, v2, v0, v7, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    :try_end_b9
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_a5 .. :try_end_b9} :catch_89
    .catchall {:try_start_a5 .. :try_end_b9} :catchall_59

    :cond_b9
    move/from16 v19, v11

    move-object/from16 v20, v12

    :goto_bd
    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    goto/16 :goto_814

    :pswitch_c2
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 29
    :try_start_c6
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 30
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 31
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v17

    .line 32
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 33
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 34
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_bd

    :catchall_de
    move-exception v0

    goto/16 :goto_5c

    :pswitch_e1
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 35
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 36
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 37
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSInt32()I

    move-result v3

    .line 38
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 39
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 40
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_bd

    :pswitch_fd
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 41
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 42
    invoke-virtual {v4, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 43
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v17

    .line 44
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 45
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_bd

    :pswitch_119
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 47
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    const/4 v3, 0x5

    .line 48
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 49
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSFixed32()I

    move-result v3

    .line 50
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 51
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 52
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_bd

    :pswitch_136
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 53
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 54
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readEnum()I

    move-result v5

    .line 55
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v11

    if-eqz v11, :cond_156

    .line 56
    invoke-interface {v11, v5}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v11

    if-eqz v11, :cond_150

    goto :goto_156

    .line 57
    :cond_150
    invoke-static {v2, v0, v5, v14, v8}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v14

    goto/16 :goto_bd

    .line 58
    :cond_156
    :goto_156
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 59
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_166
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 60
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 61
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 62
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readUInt32()I

    move-result v3

    .line 63
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 64
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 65
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_183
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 66
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/appsearch/protobuf/ByteString;

    move-result-object v3

    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 67
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_197
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 68
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 69
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v5

    const/4 v11, 0x2

    .line 70
    invoke-virtual {v4, v11}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 71
    invoke-virtual {v4, v3, v5, v6}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 72
    invoke-virtual {v1, v2, v0, v7, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_bd

    :pswitch_1b1
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 73
    invoke-virtual {v1, v3, v4, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->readString(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    .line 74
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_1bd
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 75
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 76
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 77
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readBool()Z

    move-result v3

    .line 78
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 79
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 80
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_1da
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 81
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    const/4 v3, 0x5

    .line 82
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 83
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFixed32()I

    move-result v3

    .line 84
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 85
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 86
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_1f8
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 87
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 88
    invoke-virtual {v4, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 89
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v17

    .line 90
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 91
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 92
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_215
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 93
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 94
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 95
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readInt32()I

    move-result v3

    .line 96
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 97
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 98
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_232
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 99
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 100
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 101
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v17

    .line 102
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 103
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 104
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_24f
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 105
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 106
    invoke-virtual {v4, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 107
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v17

    .line 108
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 109
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 110
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_26c
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 111
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    const/4 v3, 0x5

    .line 112
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 113
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFloat()F

    move-result v3

    .line 114
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    .line 115
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 116
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_28a
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 117
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    .line 118
    invoke-virtual {v4, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 119
    iget-object v3, v4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v17

    .line 120
    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    .line 121
    invoke-static {v2, v11, v12, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 122
    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_bd

    :pswitch_2a7
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 123
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v7, v2, v0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mergeMap(ILjava/lang/Object;Ljava/lang/Object;)V

    throw v16
    :try_end_2b3
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_c6 .. :try_end_2b3} :catch_8d
    .catchall {:try_start_c6 .. :try_end_2b3} :catchall_de

    :pswitch_2b3
    move/from16 v19, v11

    move-object/from16 v20, v12

    .line 124
    :try_start_2b7
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 125
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v6
    :try_end_2bf
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2b7 .. :try_end_2bf} :catch_2d4
    .catchall {:try_start_2b7 .. :try_end_2bf} :catchall_de

    move-object/from16 v5, p2

    move-object/from16 v7, p3

    .line 126
    :try_start_2c3
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->readGroupList(Ljava/lang/Object;JLcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V
    :try_end_2c6
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2c3 .. :try_end_2c6} :catch_2cd
    .catchall {:try_start_2c3 .. :try_end_2c6} :catchall_de

    move-object v11, v1

    move-object v1, v2

    move-object v12, v5

    :goto_2c9
    move-object/from16 v6, p3

    goto/16 :goto_814

    :catch_2cd
    move-object/from16 v6, p3

    move-object v11, v1

    move-object v1, v2

    move-object v12, v5

    goto/16 :goto_7ee

    :catch_2d4
    move-object/from16 v12, p2

    move-object/from16 v6, p3

    move-object v11, v1

    :goto_2d9
    move-object v1, v2

    goto/16 :goto_7ee

    :pswitch_2dc
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 127
    :try_start_2e3
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 128
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_2c9

    :catchall_2f2
    move-exception v0

    goto/16 :goto_81d

    :catch_2f5
    :goto_2f5
    move-object/from16 v6, p3

    goto/16 :goto_7ee

    :pswitch_2f9
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 129
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 130
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_2c9

    :pswitch_30f
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 131
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 132
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSFixed64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_2c9

    :pswitch_325
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 133
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 134
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSFixed32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V
    :try_end_33a
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2e3 .. :try_end_33a} :catch_2f5
    .catchall {:try_start_2e3 .. :try_end_33a} :catchall_2f2

    goto :goto_2c9

    :pswitch_33b
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 135
    :try_start_342
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2
    :try_end_346
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_342 .. :try_end_346} :catch_369
    .catchall {:try_start_342 .. :try_end_346} :catchall_364

    :try_start_346
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v3
    :try_end_34d
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_346 .. :try_end_34d} :catch_36f
    .catchall {:try_start_346 .. :try_end_34d} :catchall_36b

    .line 136
    :try_start_34d
    invoke-virtual {v12, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readEnumList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    .line 137
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_354
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_34d .. :try_end_354} :catch_369
    .catchall {:try_start_34d .. :try_end_354} :catchall_364

    move v2, v0

    move-object v6, v8

    move-object v5, v14

    .line 138
    :try_start_357
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v14

    goto :goto_38a

    :catchall_35c
    move-exception v0

    :goto_35d
    move-object v14, v5

    move-object v8, v6

    goto/16 :goto_81d

    :catch_361
    :goto_361
    move-object v14, v5

    move-object v8, v6

    goto :goto_2f5

    :catchall_364
    move-exception v0

    move-object v6, v8

    move-object v5, v14

    goto/16 :goto_81d

    :catch_369
    move-object v5, v14

    goto :goto_2f5

    :catchall_36b
    move-exception v0

    move-object v6, v8

    move-object v5, v14

    goto :goto_35d

    :catch_36f
    move-object v6, v8

    move-object v5, v14

    goto :goto_361

    :pswitch_372
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 139
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 140
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readUInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    :goto_389
    move-object v14, v5

    :goto_38a
    move-object v8, v6

    goto/16 :goto_2c9

    :pswitch_38d
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 141
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 142
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBoolList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_389

    :pswitch_3a5
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 143
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 144
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFixed32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_389

    :pswitch_3bd
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 145
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 146
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFixed64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_389

    :pswitch_3d5
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 147
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 148
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_389

    :pswitch_3ed
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 149
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 150
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readUInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto :goto_389

    :pswitch_405
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 151
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 152
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_41e
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 153
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 154
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFloatList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_437
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 155
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 156
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readDoubleList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_450
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 157
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 158
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_469
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 159
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 160
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_482
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 161
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 162
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSFixed64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_49b
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 163
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 164
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readSFixed32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_389

    :pswitch_4b4
    move-object v6, v8

    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    move v2, v0

    .line 165
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3, v4}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 166
    invoke-virtual {v12, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readEnumList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    .line 167
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v4

    .line 168
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v14
    :try_end_4d4
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_357 .. :try_end_4d4} :catch_361
    .catchall {:try_start_357 .. :try_end_4d4} :catchall_35c

    move-object v8, v6

    goto/16 :goto_2c9

    :pswitch_4d7
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 169
    :try_start_4de
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 170
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readUInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_2c9

    :pswitch_4ee
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 171
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 172
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBytesList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_2c9

    :pswitch_505
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 173
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v5
    :try_end_510
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4de .. :try_end_510} :catch_2f5
    .catchall {:try_start_4de .. :try_end_510} :catchall_2f2

    move-object/from16 v6, p3

    move-object v1, v11

    .line 174
    :try_start_513
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/MessageSchema;->readMessageList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V
    :try_end_516
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_513 .. :try_end_516} :catch_51b
    .catchall {:try_start_513 .. :try_end_516} :catchall_de

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    goto/16 :goto_814

    :catch_51b
    move-object v11, v1

    move-object v12, v4

    goto/16 :goto_2d9

    :pswitch_51f
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 175
    :try_start_526
    invoke-virtual {v11, v3, v12, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->readStringList(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_52b
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 176
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 177
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBoolList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_542
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 178
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 179
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFixed32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_559
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 180
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 181
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFixed64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_570
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 182
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 183
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readInt32List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_587
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 184
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 185
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readUInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_59e
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 186
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 187
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readInt64List(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_5b5
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 188
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 189
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readFloatList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_5cc
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 190
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 191
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readDoubleList(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_814

    :pswitch_5e3
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 192
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 193
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    const/4 v13, 0x3

    .line 194
    invoke-virtual {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 195
    invoke-virtual {v12, v0, v2, v6}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 196
    invoke-virtual {v11, v7, v1, v0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_600
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 197
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 198
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 199
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v4

    .line 200
    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 201
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_61c
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 202
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 203
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 204
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    .line 205
    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 206
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_638
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 207
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 208
    invoke-virtual {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 209
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v4

    .line 210
    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 211
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_654
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 212
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    const/4 v0, 0x5

    .line 213
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 214
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    .line 215
    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 216
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_671
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    move v2, v0

    .line 217
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 218
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 219
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v4

    if-eqz v4, :cond_695

    .line 220
    invoke-interface {v4, v0}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_68f

    goto :goto_695

    .line 221
    :cond_68f
    invoke-static {v1, v2, v0, v14, v8}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v14

    goto/16 :goto_814

    .line 222
    :cond_695
    :goto_695
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 223
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_6a1
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 224
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 225
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 226
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 227
    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 228
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_6bd
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 229
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual {v12}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/appsearch/protobuf/ByteString;

    move-result-object v0

    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 230
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_6d4
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 231
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 232
    invoke-virtual {v11, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    const/4 v3, 0x2

    .line 233
    invoke-virtual {v12, v3}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 234
    invoke-virtual {v12, v0, v2, v6}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 235
    invoke-virtual {v11, v7, v1, v0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_6f1
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 236
    invoke-virtual {v11, v3, v12, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->readString(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    .line 237
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_700
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 238
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 239
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 240
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    .line 241
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v4, v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    .line 242
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_71e
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 243
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    const/4 v0, 0x5

    .line 244
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 245
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    .line 246
    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 247
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_73b
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 248
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 249
    invoke-virtual {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 250
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v4

    .line 251
    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 252
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_757
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 253
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 254
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 255
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    .line 256
    invoke-static {v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 257
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_773
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 258
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 259
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 260
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v4

    .line 261
    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 262
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_78f
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 263
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 264
    invoke-virtual {v12, v15}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 265
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v4

    .line 266
    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 267
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_814

    :pswitch_7ab
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 268
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    const/4 v0, 0x5

    .line 269
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 270
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    .line 271
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v4, v1, v2, v3, v0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    .line 272
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto :goto_814

    :pswitch_7c9
    move/from16 v19, v11

    move-object/from16 v20, v12

    move-object v11, v1

    move-object v1, v2

    move-object v12, v4

    .line 273
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    .line 274
    invoke-virtual {v12, v13}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 275
    iget-object v0, v12, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v4

    .line 276
    sget-object v0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V

    .line 277
    invoke-virtual {v11, v7, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V
    :try_end_7e5
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_526 .. :try_end_7e5} :catch_7ee
    .catchall {:try_start_526 .. :try_end_7e5} :catchall_2f2

    goto :goto_814

    :catch_7e6
    move/from16 v19, v11

    move-object/from16 v20, v12

    const/16 v16, 0x0

    goto/16 :goto_8d

    .line 278
    :catch_7ee
    :goto_7ee
    :try_start_7ee
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v14, :cond_7f8

    .line 279
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v0

    move-object v14, v0

    .line 280
    :cond_7f8
    invoke-virtual {v8, v15, v12, v14}, Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_7fc
    .catchall {:try_start_7ee .. :try_end_7fc} :catchall_2f2

    if-nez v0, :cond_814

    move/from16 v0, v19

    :goto_800
    if-ge v0, v10, :cond_80a

    .line 281
    aget v2, v9, v0

    .line 282
    invoke-virtual {v11, v2, v1, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_800

    :cond_80a
    if-eqz v14, :cond_813

    .line 283
    check-cast v14, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 284
    move-object v0, v1

    check-cast v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    goto/16 :goto_4b

    :cond_813
    :goto_813
    return-void

    :cond_814
    :goto_814
    move-object v2, v1

    move-object v1, v11

    move-object v4, v12

    move/from16 v11, v19

    move-object/from16 v12, v20

    goto/16 :goto_19

    :goto_81d
    move/from16 v2, v19

    :goto_81f
    if-ge v2, v10, :cond_829

    .line 285
    aget v3, v9, v2

    .line 286
    invoke-virtual {v11, v3, v1, v14}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_81f

    :cond_829
    if-eqz v14, :cond_836

    .line 287
    check-cast v8, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 288
    check-cast v14, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 289
    check-cast v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iput-object v14, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 290
    :cond_836
    throw v0

    nop

    :pswitch_data_838
    .packed-switch 0x0
        :pswitch_7c9
        :pswitch_7ab
        :pswitch_78f
        :pswitch_773
        :pswitch_757
        :pswitch_73b
        :pswitch_71e
        :pswitch_700
        :pswitch_6f1
        :pswitch_6d4
        :pswitch_6bd
        :pswitch_6a1
        :pswitch_671
        :pswitch_654
        :pswitch_638
        :pswitch_61c
        :pswitch_600
        :pswitch_5e3
        :pswitch_5cc
        :pswitch_5b5
        :pswitch_59e
        :pswitch_587
        :pswitch_570
        :pswitch_559
        :pswitch_542
        :pswitch_52b
        :pswitch_51f
        :pswitch_505
        :pswitch_4ee
        :pswitch_4d7
        :pswitch_4b4
        :pswitch_49b
        :pswitch_482
        :pswitch_469
        :pswitch_450
        :pswitch_437
        :pswitch_41e
        :pswitch_405
        :pswitch_3ed
        :pswitch_3d5
        :pswitch_3bd
        :pswitch_3a5
        :pswitch_38d
        :pswitch_372
        :pswitch_33b
        :pswitch_325
        :pswitch_30f
        :pswitch_2f9
        :pswitch_2dc
        :pswitch_2b3
        :pswitch_2a7
        :pswitch_28a
        :pswitch_26c
        :pswitch_24f
        :pswitch_232
        :pswitch_215
        :pswitch_1f8
        :pswitch_1da
        :pswitch_1bd
        :pswitch_1b1
        :pswitch_197
        :pswitch_183
        :pswitch_166
        :pswitch_136
        :pswitch_119
        :pswitch_fd
        :pswitch_e1
        :pswitch_c2
        :pswitch_a5
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 13

    .line 291
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    invoke-static {p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 292
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 293
    :goto_9
    array-length v2, v0

    if-ge v1, v2, :cond_1c8

    .line 294
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    int-to-long v6, v3

    .line 295
    aget v3, v0, v1

    .line 296
    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    move-result v2

    packed-switch v2, :pswitch_data_1d0

    goto :goto_22

    .line 297
    :pswitch_1f
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    :cond_22
    :goto_22
    move-object v5, p1

    goto/16 :goto_1c3

    .line 298
    :pswitch_25
    invoke-virtual {p0, p2, v3, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 299
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 300
    invoke-virtual {p0, p1, v3, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_22

    .line 301
    :pswitch_36
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    .line 302
    :pswitch_3a
    invoke-virtual {p0, p2, v3, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 303
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 304
    invoke-virtual {p0, p1, v3, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_22

    .line 305
    :pswitch_4b
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    sget-object v3, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 306
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 307
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/MapFieldLite;

    move-result-object v2

    .line 308
    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_22

    .line 309
    :pswitch_62
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 310
    invoke-static {p1, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 311
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 312
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .line 313
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v4, :cond_8e

    if-lez v5, :cond_8e

    .line 314
    move-object v8, v2

    check-cast v8, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 315
    iget-boolean v8, v8, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v8, :cond_8b

    add-int/2addr v5, v4

    .line 316
    invoke-interface {v2, v5}, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 317
    :cond_8b
    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_8e
    if-lez v4, :cond_91

    move-object v3, v2

    .line 318
    :cond_91
    invoke-static {p1, v6, v7, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_22

    .line 319
    :pswitch_95
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    .line 320
    :pswitch_99
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 321
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 322
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 323
    :pswitch_ab
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 324
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 325
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 326
    :pswitch_bd
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 327
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 328
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 329
    :pswitch_cf
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 330
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 331
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 332
    :pswitch_e1
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 333
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 334
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 335
    :pswitch_f3
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 336
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 337
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 338
    :pswitch_105
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 339
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 340
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 341
    :pswitch_117
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_22

    .line 342
    :pswitch_11c
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 343
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 344
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 345
    :pswitch_12e
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 346
    sget-object v2, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v2, p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    .line 347
    invoke-virtual {v2, p1, v6, v7, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    .line 348
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 349
    :pswitch_142
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 350
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 351
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 352
    :pswitch_154
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 353
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 354
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 355
    :pswitch_166
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 356
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 357
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 358
    :pswitch_178
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 359
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 360
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 361
    :pswitch_18a
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 362
    invoke-static {p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 363
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 364
    :pswitch_19c
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 365
    sget-object v2, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v2, p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    .line 366
    invoke-virtual {v2, p1, v6, v7, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    .line 367
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 368
    :pswitch_1b0
    invoke-virtual {p0, v1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 369
    sget-object v4, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v4, p2, v6, v7}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v8

    move-object v5, p1

    .line 370
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V

    .line 371
    invoke-virtual {p0, v1, v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    :goto_1c3
    add-int/lit8 v1, v1, 0x3

    move-object p1, v5

    goto/16 :goto_9

    :cond_1c8
    move-object v5, p1

    .line 372
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    invoke-static {p0, v5, p2}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_1d0
    .packed-switch 0x0
        :pswitch_1b0
        :pswitch_19c
        :pswitch_18a
        :pswitch_178
        :pswitch_166
        :pswitch_154
        :pswitch_142
        :pswitch_12e
        :pswitch_11c
        :pswitch_117
        :pswitch_105
        :pswitch_f3
        :pswitch_e1
        :pswitch_cf
        :pswitch_bd
        :pswitch_ab
        :pswitch_99
        :pswitch_95
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_4b
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_36
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_1f
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;[BIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)V
    .registers 13

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 373
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/appsearch/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    return-void
.end method

.method public final mergeMap(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const v0, 0xfffff

    .line 6
    .line 7
    .line 8
    and-int/2addr p1, v0

    .line 9
    int-to-long v0, p1

    .line 10
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 15
    .line 16
    if-eqz p1, :cond_2b

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    move-object v2, p1

    .line 22
    check-cast v2, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 23
    .line 24
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->isMutable()Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-nez v2, :cond_37

    .line 29
    .line 30
    sget-object v2, Lcom/android/server/appsearch/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-static {v2, p1}, Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 37
    .line 38
    .line 39
    invoke-static {p2, v0, v1, v2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    move-object p1, v2

    .line 43
    goto :goto_37

    .line 44
    :cond_2b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    sget-object p1, Lcom/android/server/appsearch/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 48
    .line 49
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-static {p2, v0, v1, p1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    :cond_37
    :goto_37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    check-cast p1, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 60
    .line 61
    invoke-static {p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    const/4 p0, 0x0

    .line 65
    throw p0
.end method

.method public final mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const v1, 0xfffff

    .line 13
    .line 14
    .line 15
    and-int/2addr v0, v1

    .line 16
    int-to-long v0, v0

    .line 17
    sget-object v2, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 18
    .line 19
    invoke-virtual {v2, p3, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    if-eqz v3, :cond_53

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-nez v4, :cond_3a

    .line 34
    .line 35
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-nez v4, :cond_2c

    .line 40
    .line 41
    invoke-virtual {v2, p2, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_36

    .line 45
    :cond_2c
    invoke-interface {p3}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    invoke-interface {p3, v4, v3}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, p2, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :goto_36
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_3a
    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-nez p1, :cond_4f

    .line 68
    .line 69
    invoke-interface {p3}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p3, p1, p0}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2, p2, v0, v1, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    move-object p0, p1

    .line 80
    :cond_4f
    invoke-interface {p3, p0, v3}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :cond_53
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 85
    .line 86
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 87
    .line 88
    aget p0, p0, p1

    .line 89
    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v0, "Source subfield "

    .line 93
    .line 94
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string p0, " is present but null: "

    .line 101
    .line 102
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    throw p2
.end method

.method public final mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    aget v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {p0, p3, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-nez v2, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const v3, 0xfffff

    .line 17
    .line 18
    .line 19
    and-int/2addr v2, v3

    .line 20
    int-to-long v2, v2

    .line 21
    sget-object v4, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 22
    .line 23
    invoke-virtual {v4, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    if-eqz v5, :cond_57

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    invoke-virtual {p0, p2, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_3e

    .line 38
    .line 39
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_30

    .line 44
    .line 45
    invoke-virtual {v4, p2, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_3a

    .line 49
    :cond_30
    invoke-interface {p3}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {p3, v0, v5}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v4, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    :goto_3a
    invoke-virtual {p0, p2, v1, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    invoke-virtual {v4, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    if-nez p1, :cond_53

    .line 72
    .line 73
    invoke-interface {p3}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-interface {p3, p1, p0}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4, p2, v2, v3, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    move-object p0, p1

    .line 84
    :cond_53
    invoke-interface {p3, p0, v5}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 89
    .line 90
    aget p1, v0, p1

    .line 91
    .line 92
    new-instance p2, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    const-string v0, "Source subfield "

    .line 95
    .line 96
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    const-string p1, " is present but null: "

    .line 103
    .line 104
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0
.end method

.method public final mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const v2, 0xfffff

    .line 10
    .line 11
    .line 12
    and-int/2addr v1, v2

    .line 13
    int-to-long v1, v1

    .line 14
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_18

    .line 19
    .line 20
    invoke-interface {v0}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_18
    sget-object p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 26
    .line 27
    invoke-virtual {p0, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_25
    invoke-interface {v0}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2e

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-object p1
.end method

.method public final mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 7

    .line 1
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    if-nez p2, :cond_f

    .line 10
    .line 11
    invoke-interface {v0}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_f
    sget-object p2, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 17
    .line 18
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    const p3, 0xfffff

    .line 23
    .line 24
    .line 25
    and-int/2addr p0, p3

    .line 26
    int-to-long v1, p0

    .line 27
    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_25
    invoke-interface {v0}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2e

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-object p1
.end method

.method public final newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    check-cast p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final parseMessage(Ljava/lang/Object;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I
    .registers 40

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    .line 1
    iget v11, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->maxFieldNumber:I

    iget-object v12, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 2
    sget-object v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 v4, p3

    const/4 v7, -0x1

    const/4 v8, 0x0

    const v9, 0xfffff

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_1e
    const v18, 0xfffff

    :goto_21
    if-ge v4, v5, :cond_ebe

    const/16 p3, 0x0

    add-int/lit8 v13, v4, 0x1

    .line 3
    aget-byte v4, v3, v4

    if-gez v4, :cond_31

    .line 4
    invoke-static {v4, v3, v13, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 5
    iget v4, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_31
    move/from16 v32, v13

    move v13, v4

    move/from16 v4, v32

    ushr-int/lit8 v15, v13, 0x3

    and-int/lit8 v14, v13, 0x7

    .line 6
    iget v3, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->minFieldNumber:I

    move/from16 v17, v4

    const/4 v4, 0x3

    if-le v15, v7, :cond_4f

    .line 7
    div-int/2addr v8, v4

    if-lt v15, v3, :cond_4b

    if-gt v15, v11, :cond_4b

    .line 8
    invoke-virtual {v0, v15, v8}, Lcom/android/server/appsearch/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v3

    goto :goto_4c

    :cond_4b
    const/4 v3, -0x1

    :goto_4c
    move v7, v3

    const/4 v3, 0x0

    goto :goto_5b

    :cond_4f
    if-lt v15, v3, :cond_59

    if-gt v15, v11, :cond_59

    const/4 v3, 0x0

    .line 9
    invoke-virtual {v0, v15, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v7

    goto :goto_5b

    :cond_59
    const/4 v3, 0x0

    const/4 v7, -0x1

    .line 10
    :goto_5b
    sget-object v8, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    const/4 v4, -0x1

    if-ne v7, v4, :cond_7e

    move/from16 v10, p5

    move-object/from16 v20, v1

    move/from16 v21, v3

    move/from16 v19, v4

    move-object/from16 v22, v8

    move/from16 v30, v11

    move-object/from16 v31, v12

    move v11, v13

    move v13, v15

    move/from16 v23, v16

    move-object/from16 v4, p2

    move-object v15, v2

    move/from16 v8, v21

    move-object v3, v6

    move/from16 v16, v9

    move/from16 v9, v17

    goto/16 :goto_e7d

    :cond_7e
    add-int/lit8 v19, v7, 0x1

    .line 11
    aget v3, v12, v19

    .line 12
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    move-result v4

    and-int v5, v3, v18

    int-to-long v5, v5

    move-wide/from16 v22, v5

    const/high16 v24, 0x20000000

    .line 13
    const-string v6, ""

    const-wide/16 v25, 0x0

    const/16 v5, 0x11

    const/16 v29, 0x1

    if-gt v4, v5, :cond_3ca

    add-int/lit8 v5, v7, 0x2

    .line 14
    aget v5, v12, v5

    ushr-int/lit8 v27, v5, 0x14

    shl-int v27, v29, v27

    and-int v5, v5, v18

    move/from16 v30, v11

    if-eq v5, v9, :cond_c1

    move/from16 v11, v18

    move-object/from16 v31, v12

    if-eq v9, v11, :cond_b4

    int-to-long v11, v9

    move/from16 v9, v16

    .line 15
    invoke-virtual {v1, v2, v11, v12, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v11, 0xfffff

    :cond_b4
    if-ne v5, v11, :cond_b8

    const/4 v9, 0x0

    goto :goto_bd

    :cond_b8
    int-to-long v11, v5

    .line 16
    invoke-virtual {v1, v2, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v9

    :goto_bd
    move v11, v5

    move/from16 v16, v9

    goto :goto_c6

    :cond_c1
    move-object/from16 v31, v12

    move/from16 v11, v16

    move v11, v9

    :goto_c6
    packed-switch v4, :pswitch_data_efc

    move-object/from16 v10, p6

    move v12, v7

    move/from16 v9, v17

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    :goto_d4
    move/from16 v17, v11

    :cond_d6
    :goto_d6
    move-object v11, v1

    :cond_d7
    move-object v1, v2

    goto/16 :goto_3b8

    :pswitch_da
    const/4 v3, 0x3

    if-ne v14, v3, :cond_10f

    .line 17
    invoke-virtual {v0, v7, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    shl-int/lit8 v4, v15, 0x3

    or-int/lit8 v8, v4, 0x4

    .line 18
    invoke-virtual {v0, v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v4

    move-object/from16 v5, p2

    move-object/from16 v9, p6

    move v12, v7

    move/from16 v6, v17

    const/16 v19, -0x1

    const/16 v21, 0x0

    move/from16 v7, p4

    .line 19
    invoke-static/range {v3 .. v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move-object v7, v5

    .line 20
    invoke-virtual {v0, v12, v2, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v16, v16, v27

    :goto_100
    move/from16 v5, p4

    move-object v3, v7

    :goto_103
    move-object v6, v9

    :goto_104
    move v9, v11

    move v8, v12

    move/from16 v17, v13

    move v7, v15

    move/from16 v11, v30

    move-object/from16 v12, v31

    goto/16 :goto_1e

    :cond_10f
    move v12, v7

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    move-object/from16 v10, p6

    move/from16 v9, v17

    goto :goto_d4

    :pswitch_11b
    move-object/from16 v9, p6

    move v12, v7

    move/from16 v4, v17

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    if-nez v14, :cond_146

    .line 21
    invoke-static {v7, v4, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 22
    iget-wide v3, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    .line 23
    invoke-static {v3, v4}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    move-wide/from16 v3, v22

    .line 24
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v32, v2

    move-object v2, v1

    move-object/from16 v1, v32

    or-int v16, v16, v27

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move/from16 v5, p4

    move-object v3, v7

    move v4, v8

    goto :goto_103

    :cond_146
    move-object/from16 v32, v2

    move-object v2, v1

    move-object/from16 v1, v32

    :cond_14b
    move-object v10, v9

    move/from16 v17, v11

    move-object v11, v2

    :goto_14f
    move v9, v4

    goto/16 :goto_3b8

    :pswitch_152
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v9, p6

    move v12, v7

    move/from16 v4, v17

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    if-nez v14, :cond_14b

    .line 25
    invoke-static {v7, v4, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 26
    iget v3, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    .line 27
    invoke-static {v3}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v3

    .line 28
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_171
    or-int v16, v16, v27

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    goto :goto_100

    :pswitch_177
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v9, p6

    move v12, v7

    move/from16 v4, v17

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    if-nez v14, :cond_14b

    .line 29
    invoke-static {v7, v4, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 30
    iget v14, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    move/from16 p3, v4

    .line 31
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v4

    const/high16 v17, -0x80000000

    and-int v3, v3, v17

    if-eqz v3, :cond_1c0

    if-eqz v4, :cond_1c0

    .line 32
    invoke-interface {v4, v14}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v3

    if-eqz v3, :cond_1a4

    goto :goto_1c0

    .line 33
    :cond_1a4
    move-object v3, v1

    check-cast v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    if-ne v4, v8, :cond_1b1

    .line 34
    invoke-static {}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v4

    .line 35
    iput-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    :cond_1b1
    int-to-long v5, v14

    .line 36
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v13, v3}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    :goto_1b9
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move/from16 v4, p3

    goto/16 :goto_100

    .line 37
    :cond_1c0
    :goto_1c0
    invoke-virtual {v2, v1, v5, v6, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v16, v16, v27

    goto :goto_1b9

    :pswitch_1c6
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v9, p6

    move v12, v7

    move/from16 v4, v17

    move-wide/from16 v5, v22

    const/4 v3, 0x2

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    if-ne v14, v3, :cond_14b

    .line 38
    invoke-static {v7, v4, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 39
    iget-object v3, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_171

    :pswitch_1e3
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v9, p6

    move v12, v7

    move/from16 v4, v17

    const/4 v3, 0x2

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    if-ne v14, v3, :cond_217

    move-object v3, v1

    .line 40
    invoke-virtual {v0, v12, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 41
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    move-object v6, v7

    move-object v7, v3

    move-object v3, v6

    move-object v6, v9

    move-object v9, v5

    move/from16 v5, p4

    .line 42
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move-object v2, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v6

    .line 43
    invoke-virtual {v0, v12, v7, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v16, v16, v27

    move-object v3, v1

    move-object v2, v7

    move-object v1, v9

    goto/16 :goto_104

    :cond_217
    move-object/from16 v32, v7

    move-object v7, v1

    move-object/from16 v1, v32

    move-object/from16 v32, v9

    move-object v9, v2

    move-object/from16 v2, v32

    move-object v10, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v2

    move/from16 v17, v11

    :goto_227
    move-object v11, v9

    goto/16 :goto_14f

    :pswitch_22a
    move-object v9, v1

    move v12, v7

    move/from16 v4, v17

    const/4 v5, 0x2

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v1, p2

    move-object v7, v2

    move/from16 v17, v11

    move-wide/from16 v10, v22

    move-object/from16 v2, p6

    if-ne v14, v5, :cond_297

    and-int v3, v3, v24

    if-eqz v3, :cond_25f

    .line 44
    invoke-static {v1, v4, v2}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 45
    iget v4, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v4, :cond_25a

    if-nez v4, :cond_24f

    .line 46
    iput-object v6, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_258

    .line 47
    :cond_24f
    sget-object v5, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    invoke-virtual {v5, v1, v3, v4}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v5

    .line 48
    iput-object v5, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    :goto_257
    add-int/2addr v3, v4

    :goto_258
    move v4, v3

    goto :goto_276

    .line 49
    :cond_25a
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 50
    :cond_25f
    invoke-static {v1, v4, v2}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 51
    iget v4, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v4, :cond_292

    if-nez v4, :cond_26c

    .line 52
    iput-object v6, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_258

    .line 53
    :cond_26c
    new-instance v5, Ljava/lang/String;

    sget-object v6, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v1, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v5, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_257

    .line 54
    :goto_276
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v9, v7, v10, v11, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_27b
    or-int v16, v16, v27

    move/from16 v5, p4

    move-object v3, v1

    move-object v6, v2

    move-object v2, v7

    move-object v1, v9

    :goto_283
    move v8, v12

    move v7, v15

    move/from16 v9, v17

    move/from16 v11, v30

    move-object/from16 v12, v31

    const v18, 0xfffff

    :goto_28e
    move/from16 v17, v13

    goto/16 :goto_21

    .line 55
    :cond_292
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_297
    move-object v10, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v2

    goto :goto_227

    :pswitch_29c
    move-object v9, v1

    move v12, v7

    move/from16 v4, v17

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v1, p2

    move-object v7, v2

    move/from16 v17, v11

    move-wide/from16 v10, v22

    move-object/from16 v2, p6

    if-nez v14, :cond_297

    .line 56
    invoke-static {v1, v4, v2}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 57
    iget-wide v5, v2, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v3, v5, v25

    if-eqz v3, :cond_2bc

    move/from16 v3, v29

    goto :goto_2be

    :cond_2bc
    move/from16 v3, v21

    .line 58
    :goto_2be
    sget-object v5, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v5, v7, v10, v11, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    goto :goto_27b

    :pswitch_2c4
    move-object v9, v1

    move v12, v7

    move/from16 v4, v17

    const/4 v3, 0x5

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v1, p2

    move-object v7, v2

    move/from16 v17, v11

    move-wide/from16 v10, v22

    move-object/from16 v2, p6

    if-ne v14, v3, :cond_297

    .line 59
    invoke-static {v1, v4}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-virtual {v9, v7, v10, v11, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-int/lit8 v4, v4, 0x4

    goto :goto_27b

    :pswitch_2e2
    move-object v9, v1

    move v12, v7

    move/from16 v4, v17

    move/from16 v3, v29

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v1, p2

    move-object v7, v2

    move/from16 v17, v11

    move-wide/from16 v10, v22

    move-object/from16 v2, p6

    if-ne v14, v3, :cond_311

    .line 60
    invoke-static {v1, v4}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    move-object/from16 v32, v7

    move-object v7, v1

    move-object v1, v9

    move v9, v4

    move-wide v3, v10

    move-object v10, v2

    move-object/from16 v2, v32

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-int/lit8 v4, v9, 0x8

    or-int v16, v16, v27

    move/from16 v5, p4

    move-object v3, v7

    :goto_30e
    move-object v6, v10

    goto/16 :goto_283

    :cond_311
    move-object v10, v2

    move-object v2, v7

    move-object v7, v1

    move-object v1, v9

    move v9, v4

    goto/16 :goto_d6

    :pswitch_318
    move-object/from16 v10, p6

    move v12, v7

    move/from16 v9, v17

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    move/from16 v17, v11

    if-nez v14, :cond_d6

    .line 61
    invoke-static {v7, v9, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 62
    iget v6, v10, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v1, v2, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v16, v16, v27

    move v4, v5

    move-object v3, v7

    move-object v6, v10

    move v8, v12

    move v7, v15

    move/from16 v9, v17

    move/from16 v11, v30

    move-object/from16 v12, v31

    const v18, 0xfffff

    move/from16 v5, p4

    goto/16 :goto_28e

    :pswitch_346
    move-object/from16 v10, p6

    move v12, v7

    move/from16 v9, v17

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    move/from16 v17, v11

    if-nez v14, :cond_d6

    .line 63
    invoke-static {v7, v9, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 64
    iget-wide v5, v10, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object v11, v1

    or-int v16, v16, v27

    move/from16 v5, p4

    move-object v3, v7

    move v4, v8

    goto :goto_30e

    :pswitch_368
    move-object/from16 v10, p6

    move v12, v7

    move/from16 v9, v17

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    move/from16 v17, v11

    move-object v11, v1

    const/4 v1, 0x5

    if-ne v14, v1, :cond_d7

    .line 65
    invoke-static {v7, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 66
    sget-object v5, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    add-int/lit8 v4, v9, 0x4

    :goto_38a
    or-int v16, v16, v27

    move/from16 v5, p4

    move-object v3, v7

    move-object v6, v10

    move-object v1, v11

    goto/16 :goto_283

    :pswitch_393
    move-object/from16 v10, p6

    move v12, v7

    move/from16 v9, v17

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    const/16 v21, 0x0

    move-object/from16 v7, p2

    move/from16 v17, v11

    move-object v11, v1

    move/from16 v1, v29

    if-ne v14, v1, :cond_d7

    .line 67
    invoke-static {v7, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 68
    sget-object v1, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V

    move-object v1, v2

    add-int/lit8 v4, v9, 0x8

    goto :goto_38a

    :goto_3b8
    move-object v4, v7

    move-object/from16 v22, v8

    move-object v3, v10

    move-object/from16 v20, v11

    move v8, v12

    move v11, v13

    move v13, v15

    move/from16 v23, v16

    move/from16 v16, v17

    move/from16 v10, p5

    move-object v15, v1

    goto/16 :goto_e7d

    :cond_3ca
    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    move/from16 v30, v11

    move-object/from16 v31, v12

    move/from16 v11, v16

    const/16 v19, -0x1

    const/16 v21, 0x0

    move v12, v7

    move/from16 v16, v9

    move-wide/from16 v9, v22

    move-object/from16 v7, p2

    const/16 v5, 0x1b

    if-ne v4, v5, :cond_447

    const/4 v5, 0x2

    if-ne v14, v5, :cond_42f

    .line 69
    invoke-virtual {v2, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 70
    move-object v4, v3

    check-cast v4, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 71
    iget-boolean v4, v4, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v4, :cond_404

    .line 72
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_3fb

    const/16 v7, 0xa

    goto :goto_3fd

    :cond_3fb
    mul-int/lit8 v7, v4, 0x2

    .line 73
    :goto_3fd
    invoke-interface {v3, v7}, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 74
    invoke-virtual {v2, v1, v9, v10, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_404
    move-object v6, v3

    .line 75
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move-object v9, v2

    move v2, v13

    move/from16 v4, v17

    move-object/from16 v13, p1

    .line 76
    invoke-static/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/appsearch/protobuf/Schema;I[BIILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move v1, v2

    move-object/from16 v6, p6

    move/from16 v17, v1

    move-object v1, v9

    move v8, v12

    move-object v2, v13

    move v7, v15

    move/from16 v9, v16

    move-object/from16 v12, v31

    const v18, 0xfffff

    move/from16 v16, v11

    :goto_42b
    move/from16 v11, v30

    goto/16 :goto_21

    :cond_42f
    move/from16 v32, v13

    move-object v13, v1

    move/from16 v1, v32

    move/from16 v7, p4

    move-object/from16 v22, v8

    move/from16 v23, v11

    move/from16 v27, v15

    move v11, v1

    move-object v8, v2

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v2, p2

    move-object/from16 v1, p6

    goto/16 :goto_bdd

    :cond_447
    move/from16 v32, v13

    move-object v13, v1

    move/from16 v1, v32

    const/16 v5, 0x31

    if-gt v4, v5, :cond_b9d

    move-object/from16 v22, v8

    int-to-long v7, v3

    .line 77
    sget-object v3, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v13, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v5, v23

    check-cast v5, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move/from16 v23, v1

    .line 78
    move-object v1, v5

    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 79
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v1, :cond_46e

    const/4 v1, 0x2

    .line 80
    invoke-static {v5, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v5

    .line 81
    invoke-virtual {v3, v13, v9, v10, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_46e
    move-object v9, v5

    packed-switch v4, :pswitch_data_f24

    :cond_472
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move/from16 v7, p4

    move-object/from16 v1, p6

    move/from16 v27, v15

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    goto/16 :goto_b78

    :pswitch_486
    const/4 v3, 0x3

    if-ne v14, v3, :cond_472

    move-object v1, v2

    .line 82
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    and-int/lit8 v3, v23, -0x8

    or-int/lit8 v6, v3, 0x4

    move-object v5, v1

    .line 83
    invoke-interface {v2}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    move-object v10, v5

    move/from16 v4, v17

    move/from16 v8, v23

    move/from16 v5, p4

    .line 84
    invoke-static/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v14

    move-object/from16 v32, v7

    move-object v7, v1

    move v1, v6

    move-object/from16 v6, v32

    .line 85
    invoke-interface {v2, v7}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 86
    iput-object v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 87
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4b4
    if-ge v14, v5, :cond_4dc

    move/from16 v17, v4

    .line 88
    invoke-static {v3, v14, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 89
    iget v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v7, :cond_4c3

    move/from16 v4, v17

    goto :goto_4dc

    :cond_4c3
    move v6, v1

    .line 90
    invoke-interface {v2}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v1

    move-object/from16 v7, p6

    .line 91
    invoke-static/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v14

    move-object v4, v1

    move v1, v6

    move-object v6, v7

    .line 92
    invoke-interface {v2, v4}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 93
    iput-object v4, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 94
    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v4, v17

    goto :goto_4b4

    :cond_4dc
    :goto_4dc
    move-object v2, v3

    move v7, v5

    move-object v1, v6

    move-object/from16 v17, v10

    move/from16 v23, v11

    move/from16 v27, v15

    move v11, v8

    move-object v15, v13

    move v13, v4

    move v4, v14

    goto/16 :goto_b79

    :pswitch_4eb
    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    move-object v10, v2

    move/from16 v4, v17

    move/from16 v8, v23

    const/4 v1, 0x2

    if-ne v14, v1, :cond_530

    .line 95
    check-cast v9, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 96
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 97
    iget v2, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v2, v1

    :goto_502
    if-ge v1, v2, :cond_51a

    .line 98
    invoke-static {v3, v1, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move-object/from16 v17, v10

    move/from16 v23, v11

    .line 99
    iget-wide v10, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    move-object/from16 v10, v17

    move/from16 v11, v23

    goto :goto_502

    :cond_51a
    move-object/from16 v17, v10

    move/from16 v23, v11

    if-ne v1, v2, :cond_52b

    :cond_520
    :goto_520
    move-object v2, v3

    move v7, v5

    move v11, v8

    move/from16 v27, v15

    move-object v15, v13

    move v13, v4

    move v4, v1

    move-object v1, v6

    goto/16 :goto_b79

    .line 100
    :cond_52b
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_530
    move-object/from16 v17, v10

    move/from16 v23, v11

    if-nez v14, :cond_55e

    .line 101
    check-cast v9, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 102
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 103
    iget-wide v10, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    :goto_545
    if-ge v1, v5, :cond_520

    .line 104
    invoke-static {v3, v1, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 105
    iget v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v7, :cond_550

    goto :goto_520

    .line 106
    :cond_550
    invoke-static {v3, v2, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 107
    iget-wide v10, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    goto :goto_545

    :cond_55e
    move-object v2, v3

    move v7, v5

    move-object v1, v6

    move v11, v8

    move/from16 v27, v15

    move-object v15, v13

    :goto_565
    move v13, v4

    goto/16 :goto_b78

    :pswitch_568
    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    move/from16 v4, v17

    move/from16 v8, v23

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v23, v11

    if-ne v14, v1, :cond_59a

    .line 108
    check-cast v9, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 109
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 110
    iget v2, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v2, v1

    :goto_582
    if-ge v1, v2, :cond_592

    .line 111
    invoke-static {v3, v1, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 112
    iget v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v7}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v7

    invoke-virtual {v9, v7}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    goto :goto_582

    :cond_592
    if-ne v1, v2, :cond_595

    goto :goto_520

    .line 113
    :cond_595
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_59a
    if-nez v14, :cond_55e

    .line 114
    check-cast v9, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 115
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 116
    iget v2, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-virtual {v9, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    :goto_5ab
    if-ge v1, v5, :cond_520

    .line 117
    invoke-static {v3, v1, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 118
    iget v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v7, :cond_5b7

    goto/16 :goto_520

    .line 119
    :cond_5b7
    invoke-static {v3, v2, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 120
    iget v2, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-virtual {v9, v2}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    goto :goto_5ab

    :pswitch_5c5
    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    move/from16 v4, v17

    move/from16 v8, v23

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v23, v11

    if-ne v14, v1, :cond_5fc

    .line 121
    move-object v1, v9

    check-cast v1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 122
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 123
    iget v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v7, v2

    :goto_5e0
    if-ge v2, v7, :cond_5ec

    .line 124
    invoke-static {v3, v2, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 125
    iget v10, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v1, v10}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    goto :goto_5e0

    :cond_5ec
    if-ne v2, v7, :cond_5f7

    move-object v7, v9

    move v9, v5

    move-object v5, v7

    move v7, v2

    move v14, v4

    move v11, v8

    move-object v8, v3

    :goto_5f5
    move-object v10, v6

    goto :goto_60c

    .line 126
    :cond_5f7
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_5fc
    if-nez v14, :cond_623

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v1, v8

    move-object v5, v9

    .line 127
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move v11, v1

    move-object v8, v2

    move v14, v3

    move v9, v4

    goto :goto_5f5

    .line 128
    :goto_60c
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v4

    move-object v3, v5

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    move-object v1, v13

    move v2, v15

    .line 129
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-object v15, v1

    move/from16 v27, v2

    move v4, v7

    move-object v2, v8

    move v7, v9

    move-object v1, v10

    move v13, v14

    goto/16 :goto_b79

    :cond_623
    move v11, v15

    move-object v15, v13

    move v13, v11

    move v11, v8

    move-object v2, v3

    move v7, v5

    move-object v1, v6

    :goto_62a
    move/from16 v27, v13

    goto/16 :goto_565

    :pswitch_62e
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v8, p2

    move-object/from16 v10, p6

    move-object v5, v9

    move/from16 v4, v17

    const/4 v1, 0x2

    move/from16 v9, p4

    move-object/from16 v17, v2

    if-ne v14, v1, :cond_6a4

    .line 130
    invoke-static {v8, v4, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 131
    iget v2, v10, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v2, :cond_69f

    .line 132
    array-length v3, v8

    sub-int/2addr v3, v1

    if-gt v2, v3, :cond_69a

    if-nez v2, :cond_658

    .line 133
    sget-object v2, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_660

    .line 134
    :cond_658
    invoke-static {v8, v1, v2}, Lcom/android/server/appsearch/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_65f
    add-int/2addr v1, v2

    :goto_660
    if-ge v1, v9, :cond_691

    .line 135
    invoke-static {v8, v1, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 136
    iget v3, v10, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v11, v3, :cond_66b

    goto :goto_691

    .line 137
    :cond_66b
    invoke-static {v8, v2, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 138
    iget v2, v10, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v2, :cond_68c

    .line 139
    array-length v3, v8

    sub-int/2addr v3, v1

    if-gt v2, v3, :cond_687

    if-nez v2, :cond_67f

    .line 140
    sget-object v2, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_660

    .line 141
    :cond_67f
    invoke-static {v8, v1, v2}, Lcom/android/server/appsearch/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_65f

    .line 142
    :cond_687
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 143
    :cond_68c
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_691
    :goto_691
    move-object v2, v8

    move v7, v9

    move/from16 v27, v13

    move v13, v4

    move v4, v1

    move-object v1, v10

    goto/16 :goto_b79

    .line 144
    :cond_69a
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 145
    :cond_69f
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_6a4
    move-object v2, v8

    move v7, v9

    move-object v1, v10

    goto :goto_62a

    :pswitch_6a8
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v8, p2

    move-object/from16 v10, p6

    move-object v5, v9

    move/from16 v4, v17

    const/4 v1, 0x2

    move/from16 v9, p4

    move-object/from16 v17, v2

    if-ne v14, v1, :cond_6d4

    .line 146
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v1

    move-object v6, v5

    move-object v3, v8

    move v5, v9

    move-object v7, v10

    move v2, v11

    .line 147
    invoke-static/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/appsearch/protobuf/Schema;I[BIILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move-object v2, v3

    move/from16 v27, v13

    move v13, v4

    move v4, v1

    move-object v1, v7

    move v7, v5

    goto/16 :goto_b79

    :cond_6d4
    move-object/from16 v32, v10

    move v10, v4

    move v4, v9

    move-object/from16 v9, v32

    move v7, v4

    move-object v2, v8

    :goto_6dc
    move-object v1, v9

    move/from16 v27, v13

    :goto_6df
    move v13, v10

    goto/16 :goto_b78

    :pswitch_6e2
    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v10, v17

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v2, v23

    move/from16 v23, v11

    move-object v11, v9

    move-object/from16 v9, p6

    if-ne v14, v1, :cond_7b6

    const-wide/32 v27, 0x20000000

    and-long v7, v7, v27

    cmp-long v1, v7, v25

    if-nez v1, :cond_751

    .line 148
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 149
    iget v5, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v5, :cond_74c

    if-nez v5, :cond_70e

    .line 150
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_719

    .line 151
    :cond_70e
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v3, v1, v5, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 152
    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_718
    add-int/2addr v1, v5

    :goto_719
    if-ge v1, v4, :cond_742

    .line 153
    invoke-static {v3, v1, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 154
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v2, v7, :cond_724

    goto :goto_742

    .line 155
    :cond_724
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 156
    iget v5, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v5, :cond_73d

    if-nez v5, :cond_732

    .line 157
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_719

    .line 158
    :cond_732
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v3, v1, v5, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 159
    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_718

    .line 160
    :cond_73d
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_742
    :goto_742
    move v11, v2

    move-object v2, v3

    move v7, v4

    move/from16 v27, v13

    move v4, v1

    :goto_748
    move-object v1, v9

    :goto_749
    move v13, v10

    goto/16 :goto_b79

    .line 161
    :cond_74c
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 162
    :cond_751
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 163
    iget v5, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v5, :cond_7b1

    if-nez v5, :cond_75f

    .line 164
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_774

    :cond_75f
    add-int v7, v1, v5

    .line 165
    sget-object v8, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 166
    invoke-virtual {v8, v3, v1, v7}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v8

    if-nez v8, :cond_7ac

    .line 167
    new-instance v8, Ljava/lang/String;

    sget-object v14, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v3, v1, v5, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 168
    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_773
    move v1, v7

    :goto_774
    if-ge v1, v4, :cond_742

    .line 169
    invoke-static {v3, v1, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 170
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v2, v7, :cond_77f

    goto :goto_742

    .line 171
    :cond_77f
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 172
    iget v5, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v5, :cond_7a7

    if-nez v5, :cond_78d

    .line 173
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_774

    :cond_78d
    add-int v7, v1, v5

    .line 174
    sget-object v8, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 175
    invoke-virtual {v8, v3, v1, v7}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v8

    if-nez v8, :cond_7a2

    .line 176
    new-instance v8, Ljava/lang/String;

    sget-object v14, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v3, v1, v5, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 177
    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_773

    .line 178
    :cond_7a2
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 179
    :cond_7a7
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 180
    :cond_7ac
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 181
    :cond_7b1
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_7b6
    move v11, v2

    move-object v2, v3

    move v7, v4

    goto/16 :goto_6dc

    :pswitch_7bb
    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v10, v17

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v2, v23

    move/from16 v23, v11

    move-object v11, v9

    move-object/from16 v9, p6

    if-ne v14, v1, :cond_7fe

    .line 182
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 183
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 184
    iget v6, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v6, v5

    :goto_7da
    if-ge v5, v6, :cond_7ee

    .line 185
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 186
    iget-wide v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v7, v7, v25

    if-eqz v7, :cond_7e8

    const/4 v7, 0x1

    goto :goto_7ea

    :cond_7e8
    move/from16 v7, v21

    :goto_7ea
    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_7da

    :cond_7ee
    if-ne v5, v6, :cond_7f9

    :cond_7f0
    :goto_7f0
    move v11, v2

    move-object v2, v3

    move v7, v4

    move v4, v5

    :goto_7f4
    move-object v1, v9

    move/from16 v27, v13

    goto/16 :goto_749

    .line 187
    :cond_7f9
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_7fe
    if-nez v14, :cond_7b6

    .line 188
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 189
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 190
    iget-wide v6, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v6, v6, v25

    if-eqz v6, :cond_80f

    const/4 v6, 0x1

    goto :goto_811

    :cond_80f
    move/from16 v6, v21

    :goto_811
    invoke-virtual {v1, v6}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->addBoolean(Z)V

    :goto_814
    if-ge v5, v4, :cond_7f0

    .line 191
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 192
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v2, v7, :cond_81f

    goto :goto_7f0

    .line 193
    :cond_81f
    invoke-static {v3, v6, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 194
    iget-wide v6, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v6, v6, v25

    if-eqz v6, :cond_82b

    const/4 v6, 0x1

    goto :goto_82d

    :cond_82b
    move/from16 v6, v21

    :goto_82d
    invoke-virtual {v1, v6}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_814

    :pswitch_831
    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v10, v17

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v2, v23

    move/from16 v23, v11

    move-object v11, v9

    move-object/from16 v9, p6

    if-ne v14, v1, :cond_8af

    .line 195
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 196
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 197
    iget v5, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v7, v6, v5

    .line 198
    array-length v8, v3

    if-gt v7, v8, :cond_8aa

    .line 199
    iget v8, v1, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 200
    div-int/lit8 v5, v5, 0x4

    add-int/2addr v8, v5

    .line 201
    iget-object v5, v1, Lcom/android/server/appsearch/protobuf/IntArrayList;->array:[I

    array-length v11, v5

    if-gt v8, v11, :cond_861

    :goto_85e
    move/from16 v24, v6

    goto :goto_88f

    .line 202
    :cond_861
    array-length v11, v5

    if-nez v11, :cond_86f

    const/16 v11, 0xa

    .line 203
    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-array v5, v5, [I

    iput-object v5, v1, Lcom/android/server/appsearch/protobuf/IntArrayList;->array:[I

    goto :goto_85e

    :cond_86f
    const/16 v11, 0xa

    .line 204
    array-length v5, v5

    move v14, v5

    :goto_873
    if-ge v14, v8, :cond_885

    move/from16 v24, v6

    move/from16 v25, v8

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v8, 0x1

    .line 205
    invoke-static {v14, v5, v6, v8, v11}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v14

    move/from16 v6, v24

    move/from16 v8, v25

    goto :goto_873

    :cond_885
    move/from16 v24, v6

    .line 206
    iget-object v5, v1, Lcom/android/server/appsearch/protobuf/IntArrayList;->array:[I

    invoke-static {v5, v14}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/appsearch/protobuf/IntArrayList;->array:[I

    :goto_88f
    move/from16 v6, v24

    :goto_891
    if-ge v6, v7, :cond_89d

    .line 207
    invoke-static {v3, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v6, v6, 0x4

    goto :goto_891

    :cond_89d
    if-ne v6, v7, :cond_8a5

    move v11, v2

    move-object v2, v3

    move v7, v4

    move v4, v6

    goto/16 :goto_7f4

    .line 208
    :cond_8a5
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 209
    :cond_8aa
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_8af
    const/4 v1, 0x5

    if-ne v14, v1, :cond_7b6

    .line 210
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 211
    invoke-static {v3, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v5, v10, 0x4

    :goto_8be
    if-ge v5, v4, :cond_7f0

    .line 212
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 213
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v2, v7, :cond_8ca

    goto/16 :goto_7f0

    .line 214
    :cond_8ca
    invoke-static {v3, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v5, v6, 0x4

    goto :goto_8be

    :pswitch_8d4
    move v1, v15

    move-object v15, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v10, v17

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move/from16 v2, v23

    move/from16 v23, v11

    move-object v11, v9

    move-object/from16 v9, p6

    if-ne v14, v1, :cond_959

    .line 215
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 216
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 217
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v8, v6, v7

    .line 218
    array-length v11, v3

    if-gt v8, v11, :cond_954

    .line 219
    iget v11, v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 220
    div-int/lit8 v7, v7, 0x8

    add-int/2addr v7, v11

    .line 221
    iget-object v11, v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->array:[J

    array-length v14, v11

    if-gt v7, v14, :cond_904

    :goto_901
    move/from16 v24, v6

    goto :goto_933

    .line 222
    :cond_904
    array-length v14, v11

    if-nez v14, :cond_912

    const/16 v5, 0xa

    .line 223
    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-array v5, v5, [J

    iput-object v5, v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->array:[J

    goto :goto_901

    :cond_912
    const/16 v5, 0xa

    .line 224
    array-length v11, v11

    :goto_915
    if-ge v11, v7, :cond_929

    move/from16 v24, v6

    move/from16 v25, v7

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v14, 0x3

    .line 225
    invoke-static {v11, v14, v6, v7, v5}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v11

    move/from16 v6, v24

    move/from16 v7, v25

    const/16 v5, 0xa

    goto :goto_915

    :cond_929
    move/from16 v24, v6

    .line 226
    iget-object v5, v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->array:[J

    invoke-static {v5, v11}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->array:[J

    :goto_933
    move/from16 v6, v24

    :goto_935
    if-ge v6, v8, :cond_945

    move/from16 v27, v13

    .line 227
    invoke-static {v3, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v13

    invoke-virtual {v1, v13, v14}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v6, v6, 0x8

    move/from16 v13, v27

    goto :goto_935

    :cond_945
    move/from16 v27, v13

    if-ne v6, v8, :cond_94f

    move v11, v2

    move-object v2, v3

    move v7, v4

    move v4, v6

    goto/16 :goto_748

    .line 228
    :cond_94f
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 229
    :cond_954
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_959
    move/from16 v27, v13

    const/4 v1, 0x1

    if-ne v14, v1, :cond_985

    .line 230
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 231
    invoke-static {v3, v10}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v5, v10, 0x8

    :goto_96a
    if-ge v5, v4, :cond_97f

    .line 232
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 233
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v2, v7, :cond_975

    goto :goto_97f

    .line 234
    :cond_975
    invoke-static {v3, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v5, v6, 0x8

    goto :goto_96a

    :cond_97f
    :goto_97f
    move v11, v2

    move-object v2, v3

    move v7, v4

    move v4, v5

    goto/16 :goto_748

    :cond_985
    move v11, v2

    move-object v2, v3

    move v7, v4

    move-object v1, v9

    goto/16 :goto_6df

    :pswitch_98b
    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v27, v15

    move/from16 v10, v17

    const/4 v1, 0x2

    move-object/from16 v17, v2

    move-object v15, v13

    move/from16 v2, v23

    move/from16 v23, v11

    move-object v11, v9

    move-object/from16 v9, p6

    if-ne v14, v1, :cond_9be

    .line 235
    move-object v1, v11

    check-cast v1, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 236
    invoke-static {v3, v10, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 237
    iget v6, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v6, v5

    :goto_9aa
    if-ge v5, v6, :cond_9b6

    .line 238
    invoke-static {v3, v5, v9}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 239
    iget v7, v9, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v1, v7}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    goto :goto_9aa

    :cond_9b6
    if-ne v5, v6, :cond_9b9

    goto :goto_97f

    .line 240
    :cond_9b9
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_9be
    if-nez v14, :cond_985

    move v1, v2

    move-object v2, v3

    move-object v6, v9

    move v3, v10

    move-object v5, v11

    .line 241
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/appsearch/protobuf/Internal$ProtobufList;Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    move v11, v1

    move v13, v3

    move v7, v4

    move-object v1, v6

    move v4, v5

    goto/16 :goto_b79

    :pswitch_9d0
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move/from16 v7, p4

    move-object/from16 v1, p6

    move-object v3, v9

    move/from16 v27, v15

    const/4 v5, 0x2

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    if-ne v14, v5, :cond_a06

    .line 242
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 243
    invoke-static {v2, v13, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 244
    iget v4, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v4, v3

    :goto_9f0
    if-ge v3, v4, :cond_9fc

    .line 245
    invoke-static {v2, v3, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 246
    iget-wide v5, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v9, v5, v6}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    goto :goto_9f0

    :cond_9fc
    if-ne v3, v4, :cond_a01

    :cond_9fe
    :goto_9fe
    move v4, v3

    goto/16 :goto_b79

    .line 247
    :cond_a01
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_a06
    if-nez v14, :cond_b78

    .line 248
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 249
    invoke-static {v2, v13, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 250
    iget-wide v4, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v9, v4, v5}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    :goto_a14
    if-ge v3, v7, :cond_9fe

    .line 251
    invoke-static {v2, v3, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 252
    iget v5, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v11, v5, :cond_a1f

    goto :goto_9fe

    .line 253
    :cond_a1f
    invoke-static {v2, v4, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 254
    iget-wide v4, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v9, v4, v5}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    goto :goto_a14

    :pswitch_a29
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move/from16 v7, p4

    move-object/from16 v1, p6

    move-object v3, v9

    move/from16 v27, v15

    const/4 v6, 0x2

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    if-ne v14, v6, :cond_aa5

    .line 255
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 256
    invoke-static {v2, v13, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 257
    iget v4, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v6, v3, v4

    .line 258
    array-length v8, v2

    if-gt v6, v8, :cond_aa0

    .line 259
    iget v8, v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size:I

    .line 260
    div-int/lit8 v4, v4, 0x4

    add-int/2addr v4, v8

    .line 261
    iget-object v8, v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    array-length v10, v8

    if-gt v4, v10, :cond_a5a

    :goto_a57
    move/from16 v24, v3

    goto :goto_a85

    .line 262
    :cond_a5a
    array-length v10, v8

    if-nez v10, :cond_a68

    const/16 v5, 0xa

    .line 263
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    new-array v4, v4, [F

    iput-object v4, v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    goto :goto_a57

    :cond_a68
    const/16 v5, 0xa

    .line 264
    array-length v8, v8

    :goto_a6b
    if-ge v8, v4, :cond_a7b

    move/from16 v24, v3

    const/4 v3, 0x1

    const/4 v10, 0x2

    const/4 v14, 0x3

    .line 265
    invoke-static {v8, v14, v10, v3, v5}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v8

    move/from16 v3, v24

    const/16 v5, 0xa

    goto :goto_a6b

    :cond_a7b
    move/from16 v24, v3

    .line 266
    iget-object v3, v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v3

    iput-object v3, v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    :goto_a85
    move/from16 v3, v24

    :goto_a87
    if-ge v3, v6, :cond_a97

    .line 267
    invoke-static {v2, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 268
    invoke-virtual {v9, v4}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v3, v3, 0x4

    goto :goto_a87

    :cond_a97
    if-ne v3, v6, :cond_a9b

    goto/16 :goto_9fe

    .line 269
    :cond_a9b
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 270
    :cond_aa0
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_aa5
    const/4 v4, 0x5

    if-ne v14, v4, :cond_b78

    .line 271
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 272
    invoke-static {v2, v13}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 273
    invoke-virtual {v9, v3}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v4, v13, 0x4

    :goto_ab8
    if-ge v4, v7, :cond_b79

    .line 274
    invoke-static {v2, v4, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 275
    iget v5, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v11, v5, :cond_ac4

    goto/16 :goto_b79

    .line 276
    :cond_ac4
    invoke-static {v2, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 277
    invoke-virtual {v9, v4}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v4, v3, 0x4

    goto :goto_ab8

    :pswitch_ad2
    move/from16 v1, v23

    move/from16 v23, v11

    move v11, v1

    move/from16 v7, p4

    move-object/from16 v1, p6

    move-object v3, v9

    move/from16 v27, v15

    const/4 v6, 0x2

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    if-ne v14, v6, :cond_b4c

    .line 278
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 279
    invoke-static {v2, v13, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 280
    iget v4, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v6, v3, v4

    .line 281
    array-length v8, v2

    if-gt v6, v8, :cond_b47

    .line 282
    iget v8, v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 283
    div-int/lit8 v4, v4, 0x8

    add-int/2addr v4, v8

    .line 284
    iget-object v8, v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    array-length v10, v8

    if-gt v4, v10, :cond_b03

    :goto_b00
    move/from16 v24, v3

    goto :goto_b2c

    .line 285
    :cond_b03
    array-length v10, v8

    if-nez v10, :cond_b11

    const/16 v5, 0xa

    .line 286
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    new-array v4, v4, [D

    iput-object v4, v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    goto :goto_b00

    :cond_b11
    const/16 v5, 0xa

    .line 287
    array-length v8, v8

    :goto_b14
    if-ge v8, v4, :cond_b22

    move/from16 v24, v3

    const/4 v3, 0x1

    const/4 v10, 0x2

    const/4 v14, 0x3

    .line 288
    invoke-static {v8, v14, v10, v3, v5}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v8

    move/from16 v3, v24

    goto :goto_b14

    :cond_b22
    move/from16 v24, v3

    .line 289
    iget-object v3, v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v3

    iput-object v3, v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    :goto_b2c
    move/from16 v3, v24

    :goto_b2e
    if-ge v3, v6, :cond_b3e

    .line 290
    invoke-static {v2, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v4

    .line 291
    invoke-virtual {v9, v4, v5}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v3, v3, 0x8

    goto :goto_b2e

    :cond_b3e
    if-ne v3, v6, :cond_b42

    goto/16 :goto_9fe

    .line 292
    :cond_b42
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 293
    :cond_b47
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_b4c
    const/4 v8, 0x1

    if-ne v14, v8, :cond_b78

    .line 294
    move-object v9, v3

    check-cast v9, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 295
    invoke-static {v2, v13}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    .line 296
    invoke-virtual {v9, v3, v4}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v4, v13, 0x8

    :goto_b5f
    if-ge v4, v7, :cond_b79

    .line 297
    invoke-static {v2, v4, v1}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 298
    iget v5, v1, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v11, v5, :cond_b6a

    goto :goto_b79

    .line 299
    :cond_b6a
    invoke-static {v2, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v4

    .line 300
    invoke-virtual {v9, v4, v5}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v4, v3, 0x8

    goto :goto_b5f

    :cond_b78
    :goto_b78
    move v4, v13

    :cond_b79
    :goto_b79
    if-eq v4, v13, :cond_b91

    move-object v6, v1

    move-object v3, v2

    move v5, v7

    move v8, v12

    move-object v2, v15

    move/from16 v9, v16

    move-object/from16 v1, v17

    move/from16 v16, v23

    move/from16 v7, v27

    move-object/from16 v12, v31

    const v18, 0xfffff

    move/from16 v17, v11

    goto/16 :goto_42b

    :cond_b91
    move/from16 v10, p5

    move-object v3, v1

    move v9, v4

    move v8, v12

    move-object/from16 v20, v17

    move/from16 v13, v27

    move-object v4, v2

    goto/16 :goto_e7d

    :cond_b9d
    move/from16 v7, p4

    move-object/from16 v22, v8

    move/from16 v23, v11

    move/from16 v27, v15

    move v11, v1

    move-object v8, v2

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v2, p2

    move-object/from16 v1, p6

    const/16 v5, 0x32

    if-ne v4, v5, :cond_be9

    const/4 v5, 0x2

    if-ne v14, v5, :cond_bdd

    .line 301
    sget-object v1, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 302
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v2

    .line 303
    invoke-virtual {v1, v15, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 304
    iget-object v0, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 305
    move-object v0, v3

    check-cast v0, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_bd9

    .line 306
    sget-object v0, Lcom/android/server/appsearch/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 307
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/appsearch/protobuf/MapFieldLite;

    move-result-object v0

    .line 308
    invoke-static {v0, v3}, Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 309
    invoke-virtual {v1, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 310
    :cond_bd9
    invoke-static {v2}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    throw p3

    :cond_bdd
    :goto_bdd
    move/from16 v10, p5

    move-object v3, v1

    move-object v4, v2

    move-object/from16 v20, v8

    move v8, v12

    move v9, v13

    move/from16 v13, v27

    goto/16 :goto_e7d

    .line 311
    :cond_be9
    sget-object v5, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    add-int/lit8 v17, v12, 0x2

    .line 312
    aget v17, v31, v17

    const v18, 0xfffff

    and-int v1, v17, v18

    int-to-long v1, v1

    packed-switch v4, :pswitch_data_f68

    :cond_bf8
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    goto/16 :goto_e59

    :pswitch_c05
    const/4 v3, 0x3

    if-ne v14, v3, :cond_bf8

    move/from16 v9, v27

    .line 313
    invoke-virtual {v0, v15, v9, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    and-int/lit8 v2, v11, -0x8

    or-int/lit8 v6, v2, 0x4

    .line 314
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    move-object/from16 v3, p2

    move v5, v7

    move v4, v13

    move-object/from16 v7, p6

    .line 315
    invoke-static/range {v1 .. v7}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v6, v7

    .line 316
    invoke-virtual {v0, v15, v9, v12, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    move v0, v2

    move-object/from16 v20, v8

    move v13, v9

    :goto_c28
    move/from16 v17, v12

    :goto_c2a
    move v12, v4

    move-object v4, v3

    move-object v3, v6

    goto/16 :goto_e5a

    :pswitch_c2f
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move v4, v13

    move/from16 v13, v27

    if-nez v14, :cond_c53

    .line 317
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move v14, v7

    move-object/from16 v20, v8

    .line 318
    iget-wide v7, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v7, v8}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v5, v15, v9, v10, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 319
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v17, v12

    move v0, v14

    goto :goto_c2a

    :cond_c53
    move-object/from16 v20, v8

    :cond_c55
    :goto_c55
    move/from16 v17, v12

    move v12, v4

    move-object v4, v3

    move-object v3, v6

    goto/16 :goto_e59

    :pswitch_c5c
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object/from16 v20, v8

    move v4, v13

    move/from16 v13, v27

    if-nez v14, :cond_c55

    .line 320
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 321
    iget v8, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v8}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v15, v9, v10, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 322
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v0, v7

    goto :goto_c28

    :pswitch_c7d
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object/from16 v20, v8

    move v4, v13

    move/from16 v13, v27

    if-nez v14, :cond_c55

    .line 323
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 324
    iget v8, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    .line 325
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;

    move-result-object v14

    if-eqz v14, :cond_c9a

    .line 326
    invoke-interface {v14, v8}, Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v14

    if-eqz v14, :cond_c9d

    :cond_c9a
    move-object/from16 v14, v22

    goto :goto_cbb

    .line 327
    :cond_c9d
    move-object v1, v15

    check-cast v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-object/from16 v14, v22

    if-ne v2, v14, :cond_cac

    .line 328
    invoke-static {}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v2

    .line 329
    iput-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    :cond_cac
    int-to-long v8, v8

    .line 330
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v11, v1}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    :goto_cb4
    move v0, v7

    move/from16 v17, v12

    move-object/from16 v22, v14

    goto/16 :goto_c2a

    .line 331
    :goto_cbb
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v15, v9, v10, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 332
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_cb4

    :pswitch_cc6
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object/from16 v20, v8

    move v4, v13

    move-object/from16 v7, v22

    move/from16 v13, v27

    const/4 v8, 0x2

    if-ne v14, v8, :cond_ce5

    .line 333
    invoke-static {v3, v4, v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 334
    iget-object v14, v6, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v5, v15, v9, v10, v14}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 335
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-object/from16 v22, v7

    move v0, v8

    goto/16 :goto_c28

    :cond_ce5
    move-object/from16 v22, v7

    goto/16 :goto_c55

    :pswitch_ce9
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object/from16 v20, v8

    move v4, v13

    move-object/from16 v7, v22

    move/from16 v13, v27

    const/4 v8, 0x2

    if-ne v14, v8, :cond_d17

    .line 336
    invoke-virtual {v0, v15, v13, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 337
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v2

    move/from16 v5, p4

    .line 338
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;[BIILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move/from16 v17, v4

    move-object v4, v3

    .line 339
    invoke-virtual {v0, v15, v13, v12, v1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    move/from16 v0, v17

    move/from16 v17, v12

    move v12, v0

    move-object/from16 v3, p6

    move v0, v2

    move-object/from16 v22, v7

    goto/16 :goto_e5a

    :cond_d17
    move/from16 v17, v4

    move-object v4, v3

    move/from16 v3, v17

    move/from16 v17, v12

    move v12, v3

    move-object/from16 v3, p6

    :cond_d21
    move-object/from16 v22, v7

    goto/16 :goto_e59

    :pswitch_d25
    move-object/from16 v4, p2

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move-object/from16 v7, v22

    move/from16 v13, v27

    const/4 v8, 0x2

    move/from16 v22, v3

    move-object/from16 v3, p6

    if-ne v14, v8, :cond_d21

    .line 340
    invoke-static {v4, v12, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 341
    iget v14, v3, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    if-nez v14, :cond_d43

    .line 342
    invoke-virtual {v5, v15, v9, v10, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_d62

    :cond_d43
    and-int v6, v22, v24

    if-eqz v6, :cond_d57

    add-int v6, v8, v14

    .line 343
    sget-object v0, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 344
    invoke-virtual {v0, v4, v8, v6}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v0

    if-nez v0, :cond_d52

    goto :goto_d57

    .line 345
    :cond_d52
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 346
    :cond_d57
    :goto_d57
    new-instance v0, Ljava/lang/String;

    sget-object v6, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v4, v8, v14, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 347
    invoke-virtual {v5, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v8, v14

    .line 348
    :goto_d62
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-object/from16 v22, v7

    move v0, v8

    goto/16 :goto_e5a

    :pswitch_d6a
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move-object/from16 v7, v22

    move/from16 v13, v27

    if-nez v14, :cond_d21

    .line 349
    invoke-static {v4, v12, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move-object/from16 v22, v7

    .line 350
    iget-wide v6, v3, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v6, v6, v25

    if-eqz v6, :cond_d88

    const/16 v29, 0x1

    goto :goto_d8a

    :cond_d88
    move/from16 v29, v21

    :goto_d8a
    invoke-static/range {v29 .. v29}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, v15, v9, v10, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 351
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e5a

    :pswitch_d96
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    const/4 v0, 0x5

    if-ne v14, v0, :cond_e59

    .line 352
    invoke-static {v4, v12}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v12, 0x4

    .line 353
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e5a

    :pswitch_db6
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    const/4 v8, 0x1

    if-ne v14, v8, :cond_e59

    .line 354
    invoke-static {v4, v12}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v12, 0x8

    .line 355
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e5a

    :pswitch_dd6
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    if-nez v14, :cond_e59

    .line 356
    invoke-static {v4, v12, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 357
    iget v6, v3, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v15, v9, v10, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 358
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e5a

    :pswitch_df5
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    if-nez v14, :cond_e59

    .line 359
    invoke-static {v4, v12, v3}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 360
    iget-wide v6, v3, Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v15, v9, v10, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 361
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e5a

    :pswitch_e13
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    const/4 v0, 0x5

    if-ne v14, v0, :cond_e59

    .line 362
    invoke-static {v4, v12}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 363
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v5, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v12, 0x4

    .line 364
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e5a

    :pswitch_e36
    move-object/from16 v4, p2

    move-object/from16 v3, p6

    move-object/from16 v20, v8

    move/from16 v17, v12

    move v12, v13

    move/from16 v13, v27

    const/4 v8, 0x1

    if-ne v14, v8, :cond_e59

    .line 365
    invoke-static {v4, v12}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v6

    .line 366
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v5, v15, v9, v10, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v12, 0x8

    .line 367
    invoke-virtual {v5, v15, v1, v2, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e5a

    :cond_e59
    :goto_e59
    move v0, v12

    :goto_e5a
    if-eq v0, v12, :cond_e78

    move/from16 v5, p4

    move-object v6, v3

    move-object v3, v4

    move v7, v13

    move-object v2, v15

    move/from16 v9, v16

    move/from16 v8, v17

    move-object/from16 v1, v20

    move/from16 v16, v23

    move-object/from16 v12, v31

    const v18, 0xfffff

    move v4, v0

    move/from16 v17, v11

    move/from16 v11, v30

    :goto_e74
    move-object/from16 v0, p0

    goto/16 :goto_21

    :cond_e78
    move/from16 v10, p5

    move v9, v0

    move/from16 v8, v17

    :goto_e7d
    if-ne v11, v10, :cond_e8c

    if-eqz v10, :cond_e8c

    move/from16 v5, p4

    move v4, v9

    move/from16 v9, v16

    :goto_e86
    move/from16 v0, v23

    const v1, 0xfffff

    goto :goto_ecc

    .line 368
    :cond_e8c
    move-object v0, v15

    check-cast v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-object/from16 v14, v22

    if-ne v1, v14, :cond_e9b

    .line 369
    invoke-static {}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    move-result-object v1

    .line 370
    iput-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    :cond_e9b
    move-object v5, v1

    move-object v6, v3

    move-object v2, v4

    move v3, v9

    move v1, v11

    move/from16 v4, p4

    .line 371
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/server/appsearch/protobuf/UnknownFieldSetLite;Lcom/android/server/appsearch/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move/from16 v17, v1

    move v5, v4

    move v7, v13

    move-object v2, v15

    move/from16 v9, v16

    move-object/from16 v1, v20

    move/from16 v16, v23

    move/from16 v11, v30

    move-object/from16 v12, v31

    const v18, 0xfffff

    move v4, v0

    goto :goto_e74

    :cond_ebe
    move/from16 v10, p5

    move-object/from16 v20, v1

    move-object v15, v2

    move/from16 v23, v16

    const/16 p3, 0x0

    move/from16 v16, v9

    move/from16 v11, v17

    goto :goto_e86

    :goto_ecc
    if-eq v9, v1, :cond_ed4

    int-to-long v1, v9

    move-object/from16 v9, v20

    .line 372
    invoke-virtual {v9, v15, v1, v2, v0}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_ed4
    move-object/from16 v0, p0

    .line 373
    iget v1, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->checkInitializedCount:I

    :goto_ed8
    iget v2, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v1, v2, :cond_ee8

    .line 374
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->intArray:[I

    aget v2, v2, v1

    move-object/from16 v3, p3

    .line 375
    invoke-virtual {v0, v2, v15, v3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_ed8

    :cond_ee8
    if-nez v10, :cond_ef2

    if-ne v4, v5, :cond_eed

    goto :goto_ef6

    .line 376
    :cond_eed
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_ef2
    if-gt v4, v5, :cond_ef7

    if-ne v11, v10, :cond_ef7

    :goto_ef6
    return v4

    .line 377
    :cond_ef7
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :pswitch_data_efc
    .packed-switch 0x0
        :pswitch_393
        :pswitch_368
        :pswitch_346
        :pswitch_346
        :pswitch_318
        :pswitch_2e2
        :pswitch_2c4
        :pswitch_29c
        :pswitch_22a
        :pswitch_1e3
        :pswitch_1c6
        :pswitch_318
        :pswitch_177
        :pswitch_2c4
        :pswitch_2e2
        :pswitch_152
        :pswitch_11b
        :pswitch_da
    .end packed-switch

    :pswitch_data_f24
    .packed-switch 0x12
        :pswitch_ad2
        :pswitch_a29
        :pswitch_9d0
        :pswitch_9d0
        :pswitch_98b
        :pswitch_8d4
        :pswitch_831
        :pswitch_7bb
        :pswitch_6e2
        :pswitch_6a8
        :pswitch_62e
        :pswitch_98b
        :pswitch_5c5
        :pswitch_831
        :pswitch_8d4
        :pswitch_568
        :pswitch_4eb
        :pswitch_ad2
        :pswitch_a29
        :pswitch_9d0
        :pswitch_9d0
        :pswitch_98b
        :pswitch_8d4
        :pswitch_831
        :pswitch_7bb
        :pswitch_98b
        :pswitch_5c5
        :pswitch_831
        :pswitch_8d4
        :pswitch_568
        :pswitch_4eb
        :pswitch_486
    .end packed-switch

    :pswitch_data_f68
    .packed-switch 0x33
        :pswitch_e36
        :pswitch_e13
        :pswitch_df5
        :pswitch_df5
        :pswitch_dd6
        :pswitch_db6
        :pswitch_d96
        :pswitch_d6a
        :pswitch_d25
        :pswitch_ce9
        :pswitch_cc6
        :pswitch_dd6
        :pswitch_c7d
        :pswitch_d96
        :pswitch_db6
        :pswitch_c5c
        :pswitch_c2f
        :pswitch_c05
    .end packed-switch
.end method

.method public final readGroupList(Ljava/lang/Object;JLcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    iget-object p1, p4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    .line 11
    .line 12
    iget p2, p4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p3, p2, 0x7

    .line 15
    .line 16
    const/4 v0, 0x3

    .line 17
    if-ne p3, v0, :cond_33

    .line 18
    .line 19
    :cond_12
    invoke-interface {p5}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 20
    .line 21
    .line 22
    move-result-object p3

    .line 23
    invoke-virtual {p4, p3, p5, p6}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 24
    .line 25
    .line 26
    invoke-interface {p5, p3}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->isAtEnd()Z

    .line 33
    .line 34
    .line 35
    move-result p3

    .line 36
    if-nez p3, :cond_32

    .line 37
    .line 38
    iget p3, p4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->nextTag:I

    .line 39
    .line 40
    if-eqz p3, :cond_2a

    .line 41
    .line 42
    goto :goto_32

    .line 43
    :cond_2a
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readTag()I

    .line 44
    .line 45
    .line 46
    move-result p3

    .line 47
    if-eq p3, p2, :cond_12

    .line 48
    .line 49
    iput p3, p4, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->nextTag:I

    .line 50
    .line 51
    :cond_32
    :goto_32
    return-void

    .line 52
    :cond_33
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    throw p0
.end method

.method public final readMessageList(Ljava/lang/Object;ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    and-int/2addr p2, v0

    .line 5
    int-to-long v0, p2

    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object p1, p3, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    .line 16
    .line 17
    iget p2, p3, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->tag:I

    .line 18
    .line 19
    and-int/lit8 v0, p2, 0x7

    .line 20
    .line 21
    const/4 v1, 0x2

    .line 22
    if-ne v0, v1, :cond_38

    .line 23
    .line 24
    :cond_17
    invoke-interface {p4}, Lcom/android/server/appsearch/protobuf/Schema;->newInstance()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {p3, v0, p4, p5}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 29
    .line 30
    .line 31
    invoke-interface {p4, v0}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->isAtEnd()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-nez v0, :cond_37

    .line 42
    .line 43
    iget v0, p3, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    .line 45
    if-eqz v0, :cond_2f

    .line 46
    .line 47
    goto :goto_37

    .line 48
    :cond_2f
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readTag()I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eq v0, p2, :cond_17

    .line 53
    .line 54
    iput v0, p3, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->nextTag:I

    .line 55
    .line 56
    :cond_37
    :goto_37
    return-void

    .line 57
    :cond_38
    invoke-static {}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    throw p0
.end method

.method public final readString(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V
    .registers 7

    .line 1
    const/high16 v0, 0x20000000

    .line 2
    .line 3
    and-int/2addr v0, p1

    .line 4
    const/4 v1, 0x2

    .line 5
    const v2, 0xfffff

    .line 6
    .line 7
    .line 8
    if-eqz v0, :cond_19

    .line 9
    .line 10
    and-int p0, p1, v2

    .line 11
    .line 12
    int-to-long p0, p0

    .line 13
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    .line 17
    .line 18
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    iget-boolean p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->lite:Z

    .line 27
    .line 28
    if-eqz p0, :cond_2d

    .line 29
    .line 30
    and-int p0, p1, v2

    .line 31
    .line 32
    int-to-long p0, p0

    .line 33
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 34
    .line 35
    .line 36
    iget-object p2, p2, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->input:Lcom/android/server/appsearch/protobuf/CodedInputStream;

    .line 37
    .line 38
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    and-int p0, p1, v2

    .line 47
    .line 48
    int-to-long p0, p0

    .line 49
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/appsearch/protobuf/ByteString;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public final readStringList(ILcom/android/server/appsearch/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V
    .registers 8

    .line 1
    const/high16 v0, 0x20000000

    .line 2
    .line 3
    and-int/2addr v0, p1

    .line 4
    const/4 v1, 0x0

    .line 5
    const/4 v2, 0x1

    .line 6
    if-eqz v0, :cond_9

    .line 7
    .line 8
    move v0, v2

    .line 9
    goto :goto_a

    .line 10
    :cond_9
    move v0, v1

    .line 11
    :goto_a
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 12
    .line 13
    const v3, 0xfffff

    .line 14
    .line 15
    .line 16
    if-eqz v0, :cond_1e

    .line 17
    .line 18
    and-int/2addr p1, v3

    .line 19
    int-to-long v0, p1

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-static {p3, v0, v1}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {p2, p0, v2}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readStringListInternal(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;Z)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    and-int/2addr p1, v3

    .line 32
    int-to-long v2, p1

    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-static {p3, v2, v3}, Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p2, p0, v1}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->readStringListInternal(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;Z)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final setFieldPresent(ILjava/lang/Object;)V
    .registers 7

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    const p1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p1, p0

    .line 11
    int-to-long v0, p1

    .line 12
    const-wide/32 v2, 0xfffff

    .line 13
    .line 14
    .line 15
    cmp-long p1, v0, v2

    .line 16
    .line 17
    if-nez p1, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    ushr-int/lit8 p0, p0, 0x14

    .line 21
    .line 22
    const/4 p1, 0x1

    .line 23
    shl-int p0, p1, p0

    .line 24
    .line 25
    invoke-static {p2, v0, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    or-int/2addr p0, p1

    .line 30
    invoke-static {p2, v0, v1, p0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final setOneofPresent(Ljava/lang/Object;II)V
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p3, p3, 0x2

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final slowPositionForFieldNumber(II)I
    .registers 7

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    div-int/lit8 v0, v0, 0x3

    .line 5
    .line 6
    add-int/lit8 v0, v0, -0x1

    .line 7
    .line 8
    :goto_7
    if-gt p2, v0, :cond_1e

    .line 9
    .line 10
    add-int v1, v0, p2

    .line 11
    .line 12
    ushr-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    mul-int/lit8 v2, v1, 0x3

    .line 15
    .line 16
    aget v3, p0, v2

    .line 17
    .line 18
    if-ne p1, v3, :cond_14

    .line 19
    .line 20
    return v2

    .line 21
    :cond_14
    if-ge p1, v3, :cond_1a

    .line 22
    .line 23
    add-int/lit8 v1, v1, -0x1

    .line 24
    .line 25
    move v0, v1

    .line 26
    goto :goto_7

    .line 27
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    move p2, v1

    .line 30
    goto :goto_7

    .line 31
    :cond_1e
    const/4 p0, -0x1

    .line 32
    return p0
.end method

.method public final storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    .line 1
    sget-object v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p2, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8

    .line 1
    sget-object v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/appsearch/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final typeAndOffsetAt(I)I
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p1, p1, 0x1

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    return p0
.end method

.method public final writeTo(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    .line 1
    iget-object v7, v6, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 2
    iget-object v8, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->buffer:[I

    array-length v9, v8

    .line 3
    sget-object v10, Lcom/android/server/appsearch/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const v11, 0xfffff

    move v3, v11

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_13
    if-ge v2, v9, :cond_540

    .line 4
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5

    .line 5
    aget v13, v8, v2

    .line 6
    invoke-static {v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->type(I)I

    move-result v14

    const/16 v15, 0x11

    if-gt v14, v15, :cond_42

    add-int/lit8 v15, v2, 0x2

    .line 7
    aget v15, v8, v15

    const/16 v17, 0x1

    and-int v12, v15, v11

    if-eq v12, v3, :cond_38

    if-ne v12, v11, :cond_31

    const/4 v4, 0x0

    goto :goto_37

    :cond_31
    int-to-long v3, v12

    .line 8
    invoke-virtual {v10, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    move v4, v3

    :goto_37
    move v3, v12

    :cond_38
    ushr-int/lit8 v12, v15, 0x14

    shl-int v12, v17, v12

    move/from16 v19, v12

    move v12, v5

    move/from16 v5, v19

    goto :goto_46

    :cond_42
    const/16 v17, 0x1

    move v12, v5

    const/4 v5, 0x0

    :goto_46
    and-int/2addr v12, v11

    int-to-long v11, v12

    const/16 v18, 0x3f

    const/4 v15, 0x3

    packed-switch v14, :pswitch_data_550

    :cond_4e
    :goto_4e
    const/4 v14, 0x0

    goto/16 :goto_539

    .line 9
    :pswitch_51
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 10
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v11

    .line 11
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 12
    invoke-virtual {v7, v13, v15}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 13
    invoke-interface {v11, v5, v6}, Lcom/android/server/appsearch/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V

    const/4 v5, 0x4

    .line 14
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    goto :goto_4e

    .line 15
    :pswitch_6c
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 16
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v11

    shl-long v14, v11, v17

    shr-long v11, v11, v18

    xor-long/2addr v11, v14

    .line 17
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto :goto_4e

    .line 18
    :pswitch_7f
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 19
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    shl-int/lit8 v11, v5, 0x1

    shr-int/lit8 v5, v5, 0x1f

    xor-int/2addr v5, v11

    .line 20
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto :goto_4e

    .line 21
    :pswitch_92
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 22
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 23
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    goto :goto_4e

    .line 24
    :pswitch_a0
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 25
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    .line 26
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto :goto_4e

    .line 27
    :pswitch_ae
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 28
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    .line 29
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    goto :goto_4e

    .line 30
    :pswitch_bc
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 31
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    .line 32
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto :goto_4e

    .line 33
    :pswitch_ca
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 34
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 35
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V

    goto/16 :goto_4e

    .line 36
    :pswitch_db
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 37
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 38
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v11

    invoke-virtual {v6, v13, v5, v11}, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;)V

    goto/16 :goto_4e

    .line 39
    :pswitch_ee
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 40
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 41
    instance-of v11, v5, Ljava/lang/String;

    if-eqz v11, :cond_103

    .line 42
    check-cast v5, Ljava/lang/String;

    .line 43
    invoke-virtual {v7, v5, v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeString(Ljava/lang/String;I)V

    goto/16 :goto_4e

    .line 44
    :cond_103
    check-cast v5, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 45
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V

    goto/16 :goto_4e

    .line 46
    :pswitch_10a
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 47
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 48
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_4e

    .line 49
    :pswitch_11f
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 50
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    .line 51
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto/16 :goto_4e

    .line 52
    :pswitch_12e
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 53
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 54
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    goto/16 :goto_4e

    .line 55
    :pswitch_13d
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 56
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    .line 57
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    goto/16 :goto_4e

    .line 58
    :pswitch_14c
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 59
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 60
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_4e

    .line 61
    :pswitch_15b
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 62
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 63
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_4e

    .line 64
    :pswitch_16a
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 65
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 66
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto/16 :goto_4e

    .line 67
    :pswitch_183
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 68
    invoke-static {v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    .line 69
    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v11

    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    goto/16 :goto_4e

    .line 70
    :pswitch_19c
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1a4

    goto/16 :goto_4e

    .line 71
    :cond_1a4
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 72
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    const/4 v0, 0x0

    throw v0

    .line 74
    :pswitch_1b2
    aget v5, v8, v2

    .line 75
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 76
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v12

    .line 77
    sget-object v13, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v11, :cond_4e

    .line 78
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_4e

    const/4 v13, 0x0

    .line 79
    :goto_1c9
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_4e

    .line 80
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 81
    check-cast v14, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 82
    invoke-virtual {v7, v5, v15}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 83
    invoke-interface {v12, v14, v6}, Lcom/android/server/appsearch/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V

    const/4 v14, 0x4

    .line 84
    invoke-virtual {v7, v5, v14}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_1c9

    .line 85
    :pswitch_1e2
    aget v5, v8, v2

    .line 86
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    move/from16 v13, v17

    .line 87
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_1f1
    move/from16 v13, v17

    .line 88
    aget v5, v8, v2

    .line 89
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 90
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_200
    move/from16 v13, v17

    .line 91
    aget v5, v8, v2

    .line 92
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 93
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_20f
    move/from16 v13, v17

    .line 94
    aget v5, v8, v2

    .line 95
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 96
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_21e
    move/from16 v13, v17

    .line 97
    aget v5, v8, v2

    .line 98
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 99
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_22d
    move/from16 v13, v17

    .line 100
    aget v5, v8, v2

    .line 101
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 102
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_23c
    move/from16 v13, v17

    .line 103
    aget v5, v8, v2

    .line 104
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 105
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_24b
    move/from16 v13, v17

    .line 106
    aget v5, v8, v2

    .line 107
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 108
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_25a
    move/from16 v13, v17

    .line 109
    aget v5, v8, v2

    .line 110
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 111
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_269
    move/from16 v13, v17

    .line 112
    aget v5, v8, v2

    .line 113
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 114
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_278
    move/from16 v13, v17

    .line 115
    aget v5, v8, v2

    .line 116
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 117
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_287
    move/from16 v13, v17

    .line 118
    aget v5, v8, v2

    .line 119
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 120
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_296
    move/from16 v13, v17

    .line 121
    aget v5, v8, v2

    .line 122
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 123
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    :pswitch_2a5
    move/from16 v13, v17

    .line 124
    aget v5, v8, v2

    .line 125
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 126
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_4e

    .line 127
    :pswitch_2b4
    aget v5, v8, v2

    .line 128
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    const/4 v13, 0x0

    .line 129
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    :goto_2c0
    move v14, v13

    goto/16 :goto_539

    :pswitch_2c3
    const/4 v13, 0x0

    .line 130
    aget v5, v8, v2

    .line 131
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 132
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto :goto_2c0

    :pswitch_2d0
    const/4 v13, 0x0

    .line 133
    aget v5, v8, v2

    .line 134
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 135
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto :goto_2c0

    :pswitch_2dd
    const/4 v13, 0x0

    .line 136
    aget v5, v8, v2

    .line 137
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 138
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto :goto_2c0

    :pswitch_2ea
    const/4 v13, 0x0

    .line 139
    aget v5, v8, v2

    .line 140
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 141
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto :goto_2c0

    :pswitch_2f7
    const/4 v13, 0x0

    .line 142
    aget v5, v8, v2

    .line 143
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 144
    invoke-static {v5, v11, v6, v13}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto :goto_2c0

    .line 145
    :pswitch_304
    aget v5, v8, v2

    .line 146
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 147
    sget-object v12, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v11, :cond_4e

    .line 148
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4e

    const/4 v13, 0x0

    .line 149
    :goto_317
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-ge v13, v12, :cond_4e

    .line 150
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/appsearch/protobuf/ByteString;

    invoke-virtual {v7, v5, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_317

    .line 151
    :pswitch_329
    aget v5, v8, v2

    .line 152
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 153
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v12

    .line 154
    sget-object v13, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v11, :cond_4e

    .line 155
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_4e

    const/4 v13, 0x0

    .line 156
    :goto_340
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_4e

    .line 157
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v6, v5, v14, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_340

    .line 158
    :pswitch_350
    aget v5, v8, v2

    .line 159
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 160
    sget-object v12, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v11, :cond_4e

    .line 161
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4e

    const/4 v13, 0x0

    .line 162
    :goto_363
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-ge v13, v12, :cond_4e

    .line 163
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v7, v12, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeString(Ljava/lang/String;I)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_363

    .line 164
    :pswitch_375
    aget v5, v8, v2

    .line 165
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    const/4 v14, 0x0

    .line 166
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_383
    const/4 v14, 0x0

    .line 167
    aget v5, v8, v2

    .line 168
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 169
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_391
    const/4 v14, 0x0

    .line 170
    aget v5, v8, v2

    .line 171
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 172
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_39f
    const/4 v14, 0x0

    .line 173
    aget v5, v8, v2

    .line 174
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 175
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_3ad
    const/4 v14, 0x0

    .line 176
    aget v5, v8, v2

    .line 177
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 178
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_3bb
    const/4 v14, 0x0

    .line 179
    aget v5, v8, v2

    .line 180
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 181
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_3c9
    const/4 v14, 0x0

    .line 182
    aget v5, v8, v2

    .line 183
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 184
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_3d7
    const/4 v14, 0x0

    .line 185
    aget v5, v8, v2

    .line 186
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 187
    invoke-static {v5, v11, v6, v14}, Lcom/android/server/appsearch/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;Z)V

    goto/16 :goto_539

    :pswitch_3e5
    const/4 v14, 0x0

    .line 188
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_539

    .line 189
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v11

    .line 190
    check-cast v5, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 191
    invoke-virtual {v7, v13, v15}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 192
    invoke-interface {v11, v5, v6}, Lcom/android/server/appsearch/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V

    const/4 v5, 0x4

    .line 193
    invoke-virtual {v7, v13, v5}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    goto/16 :goto_539

    :pswitch_402
    const/4 v14, 0x0

    .line 194
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 195
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    const/16 v17, 0x1

    shl-long v15, v11, v17

    shr-long v11, v11, v18

    xor-long/2addr v11, v15

    .line 196
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    :cond_417
    :goto_417
    move-object/from16 v0, p0

    goto/16 :goto_539

    :pswitch_41b
    const/4 v14, 0x0

    .line 197
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 198
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    shl-int/lit8 v5, v0, 0x1

    shr-int/lit8 v0, v0, 0x1f

    xor-int/2addr v0, v5

    .line 199
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto :goto_417

    :pswitch_42f
    const/4 v14, 0x0

    .line 200
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 201
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 202
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    goto :goto_417

    :pswitch_43e
    const/4 v14, 0x0

    .line 203
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 204
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 205
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto :goto_417

    :pswitch_44d
    const/4 v14, 0x0

    .line 206
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 207
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 208
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    goto :goto_417

    :pswitch_45c
    const/4 v14, 0x0

    .line 209
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 210
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 211
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto :goto_417

    :pswitch_46b
    const/4 v14, 0x0

    .line 212
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 213
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 214
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V

    goto :goto_417

    :pswitch_47c
    const/4 v14, 0x0

    .line 215
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_539

    .line 216
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 217
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/appsearch/protobuf/Schema;

    move-result-object v11

    invoke-virtual {v6, v13, v5, v11}, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;)V

    goto/16 :goto_539

    :pswitch_490
    const/4 v14, 0x0

    .line 218
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 219
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 220
    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_4a6

    .line 221
    check-cast v0, Ljava/lang/String;

    .line 222
    invoke-virtual {v7, v0, v13}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeString(Ljava/lang/String;I)V

    goto/16 :goto_417

    .line 223
    :cond_4a6
    check-cast v0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 224
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V

    goto/16 :goto_417

    :pswitch_4ad
    const/4 v14, 0x0

    .line 225
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 226
    sget-object v0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v0, v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    move-result v0

    .line 227
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_417

    :pswitch_4bf
    const/4 v14, 0x0

    .line 228
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 229
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 230
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto/16 :goto_417

    :pswitch_4cf
    const/4 v14, 0x0

    .line 231
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 232
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 233
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    goto/16 :goto_417

    :pswitch_4df
    const/4 v14, 0x0

    .line 234
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 235
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 236
    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeInt32(II)V

    goto/16 :goto_417

    :pswitch_4ef
    const/4 v14, 0x0

    .line 237
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 238
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 239
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_417

    :pswitch_4ff
    const/4 v14, 0x0

    .line 240
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 241
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 242
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_417

    :pswitch_50f
    const/4 v14, 0x0

    .line 243
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_417

    .line 244
    sget-object v0, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v0, v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    move-result v0

    .line 245
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-virtual {v7, v13, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed32(II)V

    goto/16 :goto_417

    :pswitch_525
    const/4 v14, 0x0

    .line 246
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_539

    .line 247
    sget-object v5, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v5, v1, v11, v12}, Lcom/android/server/appsearch/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v11

    .line 248
    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v11

    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    :cond_539
    :goto_539
    add-int/lit8 v2, v2, 0x3

    const v11, 0xfffff

    goto/16 :goto_13

    .line 249
    :cond_540
    iget-object v0, v0, Lcom/android/server/appsearch/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 250
    check-cast v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 251
    move-object v0, v1

    check-cast v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    iget-object v0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 252
    invoke-virtual {v0, v6}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->writeTo(Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V

    return-void

    :pswitch_data_550
    .packed-switch 0x0
        :pswitch_525
        :pswitch_50f
        :pswitch_4ff
        :pswitch_4ef
        :pswitch_4df
        :pswitch_4cf
        :pswitch_4bf
        :pswitch_4ad
        :pswitch_490
        :pswitch_47c
        :pswitch_46b
        :pswitch_45c
        :pswitch_44d
        :pswitch_43e
        :pswitch_42f
        :pswitch_41b
        :pswitch_402
        :pswitch_3e5
        :pswitch_3d7
        :pswitch_3c9
        :pswitch_3bb
        :pswitch_3ad
        :pswitch_39f
        :pswitch_391
        :pswitch_383
        :pswitch_375
        :pswitch_350
        :pswitch_329
        :pswitch_304
        :pswitch_2f7
        :pswitch_2ea
        :pswitch_2dd
        :pswitch_2d0
        :pswitch_2c3
        :pswitch_2b4
        :pswitch_2a5
        :pswitch_296
        :pswitch_287
        :pswitch_278
        :pswitch_269
        :pswitch_25a
        :pswitch_24b
        :pswitch_23c
        :pswitch_22d
        :pswitch_21e
        :pswitch_20f
        :pswitch_200
        :pswitch_1f1
        :pswitch_1e2
        :pswitch_1b2
        :pswitch_19c
        :pswitch_183
        :pswitch_16a
        :pswitch_15b
        :pswitch_14c
        :pswitch_13d
        :pswitch_12e
        :pswitch_11f
        :pswitch_10a
        :pswitch_ee
        :pswitch_db
        :pswitch_ca
        :pswitch_bc
        :pswitch_ae
        :pswitch_a0
        :pswitch_92
        :pswitch_7f
        :pswitch_6c
        :pswitch_51
    .end packed-switch
.end method
