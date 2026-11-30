.class public final Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAndroidVOverlayDatabaseName:Ljava/lang/String;

.field public final mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

.field public final mDatabaseName:Ljava/lang/String;

.field public final mVisibilityConfigMap:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Ljava/lang/String;Ljava/lang/String;)V
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v0, p3

    .line 1
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    iput-object v3, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 3
    iput-object v2, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 4
    iput-object v4, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    .line 5
    iput-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAndroidVOverlayDatabaseName:Ljava/lang/String;

    .line 6
    invoke-virtual {v1, v4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->getVisibilitySchemaResponse(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse;

    move-result-object v3

    .line 7
    invoke-virtual {v3}, Landroid/app/appsearch/GetSchemaResponse;->getVersion()I

    move-result v5

    const/4 v11, 0x0

    const-string v6, "VS#Pkg"

    const-string v12, "permission"

    const/4 v7, 0x6

    const-string v13, "notPlatformSurfaceable"

    const-string v14, "sha256Cert"

    const-string v15, "packageName"

    const/16 v16, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/16 v17, 0x0

    if-eqz v5, :cond_2ba

    if-eq v5, v9, :cond_2b2

    const-string v6, "Found unsupported visibility version: "

    if-ne v5, v8, :cond_29a

    .line 8
    invoke-virtual {v3}, Landroid/app/appsearch/GetSchemaResponse;->getSchemas()Ljava/util/Set;

    move-result-object v3

    .line 9
    sget-object v5, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->VISIBILITY_DOCUMENT_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8d

    sget-object v7, Landroid/app/appsearch/VisibilityPermissionConfig;->SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 10
    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8d

    sget-object v10, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->DEPRECATED_PUBLIC_ACL_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 11
    invoke-interface {v3, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8d

    .line 12
    new-array v3, v8, [Landroid/app/appsearch/AppSearchSchema;

    aput-object v5, v3, v16

    aput-object v7, v3, v9

    .line 13
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object v3, v6

    .line 14
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 15
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    move v10, v9

    const/4 v9, 0x2

    move/from16 v18, v10

    const/4 v10, 0x0

    move-object/from16 v19, v3

    .line 16
    const-string v3, "VS#Pkg"

    move/from16 v20, v8

    const/4 v8, 0x1

    move-object/from16 v18, v12

    move-object/from16 v21, v13

    move-object/from16 v13, v19

    move/from16 v12, v20

    invoke-virtual/range {v2 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v3

    .line 17
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_85

    :cond_83
    const/4 v12, 0x1

    goto :goto_c8

    .line 18
    :cond_85
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    const-string v1, "Fail to force override deprecated visibility schema with public acl."

    invoke-direct {v0, v12, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_8d
    move-object/from16 v18, v12

    move-object/from16 v21, v13

    move-object v13, v6

    move v12, v8

    .line 19
    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a1

    sget-object v2, Landroid/app/appsearch/VisibilityPermissionConfig;->SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 20
    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_83

    .line 21
    :cond_a1
    new-array v2, v12, [Landroid/app/appsearch/AppSearchSchema;

    aput-object v5, v2, v16

    sget-object v3, Landroid/app/appsearch/VisibilityPermissionConfig;->SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    const/16 v22, 0x1

    aput-object v3, v2, v22

    .line 22
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 23
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 24
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v9, 0x2

    const/4 v10, 0x0

    .line 25
    const-string v3, "VS#Pkg"

    const/4 v8, 0x0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move/from16 v12, v22

    invoke-virtual/range {v2 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v3

    .line 26
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_291

    .line 27
    :goto_c8
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->getVisibilitySchemaResponse(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse;

    move-result-object v2

    .line 28
    invoke-virtual {v2}, Landroid/app/appsearch/GetSchemaResponse;->getVersion()I

    move-result v3

    if-eqz v3, :cond_11d

    if-ne v3, v12, :cond_106

    .line 29
    invoke-virtual {v2}, Landroid/app/appsearch/GetSchemaResponse;->getSchemas()Ljava/util/Set;

    move-result-object v2

    .line 30
    sget-object v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->ANDROID_V_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fa

    .line 31
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 32
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 33
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 34
    const-string v3, "VS#Pkg"

    const/4 v8, 0x0

    move-object/from16 v2, p1

    move-object v4, v0

    invoke-virtual/range {v2 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_fd

    :cond_fa
    move-object/from16 v4, p3

    goto :goto_13a

    .line 36
    :cond_fd
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    const-string v1, "Fail to set the overlay visibility schema to AppSearch. You may need to create new overlay schema."

    const/4 v12, 0x2

    invoke-direct {v0, v12, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_106
    const/4 v12, 0x2

    .line 37
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 38
    invoke-virtual {v2}, Landroid/app/appsearch/GetSchemaResponse;->getVersion()I

    move-result v1

    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v12, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 41
    :cond_11d
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->ANDROID_V_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 42
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 43
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 44
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 45
    const-string v3, "VS#Pkg"

    const/4 v8, 0x1

    move-object/from16 v2, p1

    move-object/from16 v4, p3

    invoke-virtual/range {v2 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_286

    .line 47
    :goto_13a
    const-string v0, "androidVOverlay"

    .line 48
    invoke-virtual {v1, v4, v0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->queryVisibilityDocument(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 49
    new-instance v2, Landroid/util/ArrayMap;

    .line 50
    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/util/ArrayMap;-><init>(I)V

    move/from16 v3, v16

    .line 51
    :goto_14d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_163

    .line 52
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/appsearch/GenericDocument;

    .line 53
    invoke-virtual {v4}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_14d

    .line 54
    :cond_163
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    const-string v3, ""

    .line 55
    invoke-virtual {v1, v0, v3}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->queryVisibilityDocument(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    move/from16 v4, v16

    .line 56
    :goto_16d
    move-object v0, v3

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_605

    .line 57
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/app/appsearch/GenericDocument;

    .line 58
    invoke-virtual {v5}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/appsearch/GenericDocument;

    .line 59
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 60
    invoke-virtual {v5}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    move-result-object v7

    .line 61
    sget-object v8, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->VISIBILITY_DOCUMENT_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    if-eqz v0, :cond_1a6

    .line 62
    :try_start_191
    const-string v8, "visibilityProtoSerializeProperty"

    .line 63
    invoke-virtual {v0, v8}, Landroid/app/appsearch/GenericDocument;->getPropertyBytes(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_1a6

    .line 64
    invoke-static {v0}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->parseFrom([B)Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;

    move-result-object v0
    :try_end_19d
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_191 .. :try_end_19d} :catch_19e

    goto :goto_1a8

    :catch_19e
    move-exception v0

    .line 65
    const-string v8, "AppSearchVisibilityToDo"

    const-string v9, "Get an invalid android V visibility overlay proto."

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1a6
    move-object/from16 v0, v17

    .line 66
    :goto_1a8
    new-instance v8, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    invoke-direct {v8}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;-><init>()V

    .line 67
    invoke-virtual {v5, v15}, Landroid/app/appsearch/GenericDocument;->getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 68
    invoke-virtual {v5, v14}, Landroid/app/appsearch/GenericDocument;->getPropertyBytesArray(Ljava/lang/String;)[[B

    move-result-object v10

    if-eqz v9, :cond_1d1

    if-eqz v10, :cond_1d1

    move/from16 v11, v16

    .line 69
    :goto_1bb
    array-length v12, v9

    if-ge v11, v12, :cond_1d1

    .line 70
    new-instance v12, Landroid/app/appsearch/PackageIdentifier;

    aget-object v13, v9, v11

    move-object/from16 p1, v0

    aget-object v0, v10, v11

    invoke-direct {v12, v13, v0}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {v8, v12}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->addAllowedPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p1

    goto :goto_1bb

    :cond_1d1
    move-object/from16 p1, v0

    move-object/from16 v9, v18

    .line 71
    invoke-virtual {v5, v9}, Landroid/app/appsearch/GenericDocument;->getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;

    move-result-object v0

    if-eqz v0, :cond_223

    move/from16 v10, v16

    .line 72
    :goto_1dd
    array-length v11, v0

    if-ge v10, v11, :cond_223

    .line 73
    aget-object v11, v0, v10

    const-string v12, "allRequiredPermissions"

    .line 74
    invoke-virtual {v11, v12}, Landroid/app/appsearch/GenericDocument;->getPropertyLongArray(Ljava/lang/String;)[J

    move-result-object v11

    if-eqz v11, :cond_214

    .line 75
    new-instance v12, Landroid/util/ArraySet;

    array-length v13, v11

    invoke-direct {v12, v13}, Landroid/util/ArraySet;-><init>(I)V

    move-object/from16 p2, v0

    move/from16 v13, v16

    .line 76
    :goto_1f4
    array-length v0, v11

    if-ge v13, v0, :cond_20c

    move-object/from16 p3, v2

    move-object/from16 v18, v3

    .line 77
    aget-wide v2, v11, v13

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p3

    move-object/from16 v3, v18

    goto :goto_1f4

    :cond_20c
    move-object/from16 p3, v2

    move-object/from16 v18, v3

    .line 78
    invoke-virtual {v8, v12}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->addRequiredPermissions(Ljava/util/Set;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    goto :goto_21a

    :cond_214
    move-object/from16 p2, v0

    move-object/from16 p3, v2

    move-object/from16 v18, v3

    :goto_21a
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    move-object/from16 v3, v18

    goto :goto_1dd

    :cond_223
    move-object/from16 p3, v2

    move-object/from16 v18, v3

    if-eqz p1, :cond_238

    .line 79
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->getVisibilityConfig()Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->convertVisibilityConfigFromProto(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;)Landroid/app/appsearch/SchemaVisibilityConfig;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    move-result-object v0

    .line 81
    invoke-virtual {v8, v0}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->setPubliclyVisibleTargetPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    .line 82
    :cond_238
    invoke-virtual {v8}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->build()Landroid/app/appsearch/SchemaVisibilityConfig;

    move-result-object v0

    .line 83
    invoke-virtual {v5}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    move-result-object v2

    .line 84
    new-instance v3, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    invoke-direct {v3, v2}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;-><init>(Ljava/lang/String;)V

    move-object/from16 v2, v21

    .line 85
    invoke-virtual {v5, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 86
    invoke-virtual {v3, v5}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setNotDisplayedBySystem(Z)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    move-result-object v3

    .line 87
    invoke-virtual {v3, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setVisibilityConfig(Landroid/app/appsearch/SchemaVisibilityConfig;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    move-result-object v0

    if-eqz p1, :cond_271

    .line 88
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->getVisibleToConfigsList()Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object v3

    move/from16 v5, v16

    .line 89
    :goto_25b
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_271

    .line 90
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    invoke-static {v8}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->convertVisibilityConfigFromProto(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;)Landroid/app/appsearch/SchemaVisibilityConfig;

    move-result-object v8

    .line 91
    invoke-virtual {v0, v8}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToConfig(Landroid/app/appsearch/SchemaVisibilityConfig;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_25b

    .line 92
    :cond_271
    invoke-virtual {v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->build()Landroid/app/appsearch/InternalVisibilityConfig;

    move-result-object v0

    .line 93
    check-cast v6, Landroid/util/ArrayMap;

    invoke-virtual {v6, v7, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v21, v2

    move-object/from16 v3, v18

    move-object/from16 v2, p3

    move-object/from16 v18, v9

    goto/16 :goto_16d

    .line 94
    :cond_286
    new-instance v1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 95
    invoke-virtual {v0}, Landroid/app/appsearch/InternalSetSchemaResponse;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x2

    invoke-direct {v1, v12, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v1

    :cond_291
    const/4 v12, 0x2

    .line 96
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    const-string v1, "Fail to set the latest visibility schema to AppSearch. You may need to update the visibility schema version number."

    invoke-direct {v0, v12, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_29a
    move-object v13, v6

    move v12, v8

    .line 97
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 98
    invoke-virtual {v3}, Landroid/app/appsearch/GetSchemaResponse;->getVersion()I

    move-result v1

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v12, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_2b2
    move-object v2, v12

    move v12, v9

    move-object v9, v2

    move-object v2, v13

    move-object/from16 v3, v17

    goto/16 :goto_3ed

    :cond_2ba
    move-object v4, v12

    move v12, v9

    move-object v9, v4

    move-object v4, v2

    move-object v2, v13

    .line 101
    invoke-virtual {v3}, Landroid/app/appsearch/GetSchemaResponse;->getSchemas()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/appsearch/AppSearchSchema;

    .line 102
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    move-result-object v3

    .line 103
    const-string v5, "VisibilityType"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2e7

    const-string v5, "PackageAccessibleType"

    .line 104
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c7

    .line 105
    :cond_2e7
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getPackageToDatabases()Ljava/util/Map;

    move-result-object v0

    .line 106
    new-instance v3, Ljava/util/ArrayList;

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 107
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2fe
    :goto_2fe
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 108
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 109
    invoke-virtual {v8, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_317

    goto :goto_2fe

    .line 110
    :cond_317
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_321
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2fe

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 111
    :try_start_32d
    invoke-static {v8, v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v13, "uri:"

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    sget-object v13, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 113
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;

    move-result-object v0

    .line 114
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_340
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_32d .. :try_end_340} :catch_341

    goto :goto_321

    :catch_341
    move-exception v0

    .line 115
    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    move-result v13

    if-ne v13, v7, :cond_349

    goto :goto_321

    .line 116
    :cond_349
    throw v0

    .line 117
    :cond_34a
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 118
    :cond_34f
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move/from16 v4, v16

    .line 119
    :goto_356
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3c2

    .line 120
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/appsearch/GenericDocument;

    .line 121
    invoke-virtual {v5, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_382

    .line 122
    array-length v10, v8

    move/from16 v13, v16

    :goto_36b
    if-ge v13, v10, :cond_382

    aget-object v11, v8, v13

    .line 123
    invoke-static {v0, v11}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStoreMigrationHelperFromV0;->getOrCreateBuilder(Ljava/util/Map;Ljava/lang/String;)Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    move-result-object v11

    .line 124
    new-array v7, v12, [Z

    aput-boolean v12, v7, v16

    invoke-virtual {v11, v2, v7}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    move-result-object v7

    check-cast v7, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x6

    const/4 v11, 0x0

    goto :goto_36b

    .line 125
    :cond_382
    const-string v7, "packageAccessible"

    .line 126
    invoke-virtual {v5, v7}, Landroid/app/appsearch/GenericDocument;->getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;

    move-result-object v5

    if-eqz v5, :cond_3bc

    .line 127
    array-length v7, v5

    move/from16 v8, v16

    :goto_38d
    if-ge v8, v7, :cond_3bc

    aget-object v10, v5, v8

    .line 128
    const-string v11, "accessibleSchema"

    .line 129
    invoke-virtual {v10, v11}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 130
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    invoke-static {v0, v11}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStoreMigrationHelperFromV0;->getOrCreateBuilder(Ljava/util/Map;Ljava/lang/String;)Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    move-result-object v11

    .line 132
    invoke-virtual {v10, v15}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 133
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    invoke-virtual {v10, v14}, Landroid/app/appsearch/GenericDocument;->getPropertyBytes(Ljava/lang/String;)[B

    move-result-object v10

    .line 135
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    new-instance v12, Landroid/app/appsearch/PackageIdentifier;

    invoke-direct {v12, v13, v10}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    .line 137
    iget-object v10, v11, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->mPackageIdentifiers:Ljava/util/Set;

    check-cast v10, Landroid/util/ArraySet;

    invoke-virtual {v10, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    const/4 v12, 0x1

    goto :goto_38d

    :cond_3bc
    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x6

    const/4 v11, 0x0

    const/4 v12, 0x1

    goto :goto_356

    .line 138
    :cond_3c2
    new-instance v3, Ljava/util/ArrayList;

    .line 139
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 140
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3d3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3ed

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 141
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->build()Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d3

    :cond_3ed
    :goto_3ed
    if-nez v3, :cond_483

    .line 142
    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 143
    iget-object v0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 144
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 145
    :try_start_3fc
    iget-object v0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 147
    iget-object v0, v0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_412
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_426

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 148
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_425
    .catchall {:try_start_3fc .. :try_end_425} :catchall_476

    goto :goto_412

    .line 149
    :cond_426
    iget-object v0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 150
    new-instance v5, Ljava/util/ArrayList;

    .line 151
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    move/from16 v7, v16

    .line 152
    :goto_43c
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_474

    .line 153
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_453

    goto :goto_470

    .line 155
    :cond_453
    :try_start_453
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;

    .line 156
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 157
    sget-object v10, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 158
    invoke-virtual {v3, v8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 159
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_467
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_453 .. :try_end_467} :catch_468

    goto :goto_470

    :catch_468
    move-exception v0

    .line 160
    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    move-result v8

    const/4 v10, 0x6

    if-ne v8, v10, :cond_473

    :goto_470
    add-int/lit8 v7, v7, 0x1

    goto :goto_43c

    .line 161
    :cond_473
    throw v0

    :cond_474
    move-object v3, v5

    goto :goto_483

    :catchall_476
    move-exception v0

    .line 162
    iget-object v1, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 163
    throw v0

    .line 164
    :cond_483
    :goto_483
    new-instance v0, Ljava/util/ArrayList;

    .line 165
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    move/from16 v4, v16

    .line 166
    :goto_48e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_57c

    .line 167
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;

    .line 168
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 169
    const-string v7, "role"

    .line 170
    invoke-virtual {v5, v7}, Landroid/app/appsearch/GenericDocument;->getPropertyLongArray(Ljava/lang/String;)[J

    move-result-object v7

    if-nez v7, :cond_4aa

    move-object/from16 v8, v17

    goto :goto_4c2

    .line 171
    :cond_4aa
    new-instance v8, Landroid/util/ArraySet;

    array-length v10, v7

    invoke-direct {v8, v10}, Landroid/util/ArraySet;-><init>(I)V

    .line 172
    array-length v10, v7

    move/from16 v11, v16

    :goto_4b3
    if-ge v11, v10, :cond_4c2

    aget-wide v12, v7, v11

    long-to-int v12, v12

    .line 173
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_4b3

    :cond_4c2
    :goto_4c2
    if-eqz v8, :cond_4fe

    .line 174
    invoke-virtual {v8}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4c8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4fe

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 175
    new-instance v10, Landroid/util/ArraySet;

    invoke-direct {v10}, Landroid/util/ArraySet;-><init>()V

    const/4 v12, 0x1

    if-eq v8, v12, :cond_4f0

    const/4 v12, 0x2

    if-eq v8, v12, :cond_4e6

    const/16 v18, 0x6

    goto :goto_4fa

    :cond_4e6
    const/16 v18, 0x6

    .line 176
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 177
    invoke-virtual {v10, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_4fa

    :cond_4f0
    const/16 v18, 0x6

    const/4 v8, 0x5

    .line 178
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 179
    :goto_4fa
    invoke-virtual {v6, v10}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_4c8

    :cond_4fe
    const/16 v18, 0x6

    .line 180
    invoke-virtual {v5, v9}, Landroid/app/appsearch/GenericDocument;->getPropertyLongArray(Ljava/lang/String;)[J

    move-result-object v7

    if-nez v7, :cond_509

    move-object/from16 v8, v17

    goto :goto_521

    .line 181
    :cond_509
    new-instance v8, Landroid/util/ArraySet;

    array-length v10, v7

    invoke-direct {v8, v10}, Landroid/util/ArraySet;-><init>(I)V

    .line 182
    array-length v10, v7

    move/from16 v11, v16

    :goto_512
    if-ge v11, v10, :cond_521

    aget-wide v12, v7, v11

    long-to-int v12, v12

    .line 183
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_512

    :cond_521
    :goto_521
    if-eqz v8, :cond_526

    .line 184
    invoke-virtual {v6, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 185
    :cond_526
    new-instance v7, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 186
    invoke-virtual {v5}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v5, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 188
    invoke-virtual {v7, v8}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setNotDisplayedBySystem(Z)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    move-result-object v7

    .line 189
    invoke-virtual {v5, v15}, Landroid/app/appsearch/GenericDocument;->getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    invoke-virtual {v5, v14}, Landroid/app/appsearch/GenericDocument;->getPropertyBytesArray(Ljava/lang/String;)[[B

    move-result-object v5

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    array-length v10, v8

    array-length v11, v5

    if-ne v10, v11, :cond_55d

    move/from16 v10, v16

    .line 192
    :goto_54b
    array-length v11, v8

    if-ge v10, v11, :cond_55d

    .line 193
    new-instance v11, Landroid/app/appsearch/PackageIdentifier;

    aget-object v12, v8, v10

    aget-object v13, v5, v10

    invoke-direct {v11, v12, v13}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {v7, v11}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_54b

    .line 194
    :cond_55d
    invoke-virtual {v6}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_561
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_571

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    .line 195
    invoke-virtual {v7, v6}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToPermissions(Ljava/util/Set;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    goto :goto_561

    .line 196
    :cond_571
    invoke-virtual {v7}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->build()Landroid/app/appsearch/InternalVisibilityConfig;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_48e

    .line 197
    :cond_57c
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    const/4 v12, 0x2

    new-array v2, v12, [Landroid/app/appsearch/AppSearchSchema;

    sget-object v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->VISIBILITY_DOCUMENT_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    aput-object v3, v2, v16

    sget-object v3, Landroid/app/appsearch/VisibilityPermissionConfig;->SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    const/16 v22, 0x1

    aput-object v3, v2, v22

    .line 198
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 199
    sget-object v10, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 200
    sget-object v11, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v13, 0x2

    const/4 v14, 0x0

    .line 201
    const-string v7, "VS#Pkg"

    move/from16 v20, v12

    const/4 v12, 0x1

    move/from16 v2, v20

    const/4 v15, 0x0

    invoke-virtual/range {v6 .. v15}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v3

    .line 202
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v4

    if-eqz v4, :cond_610

    .line 203
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAndroidVOverlayDatabaseName:Ljava/lang/String;

    sget-object v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->ANDROID_V_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 204
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const/4 v13, 0x1

    const/4 v14, 0x0

    .line 205
    const-string v7, "VS#Pkg"

    const/4 v12, 0x1

    invoke-virtual/range {v6 .. v15}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v3

    move-object v11, v15

    .line 206
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    move-result v4

    if-eqz v4, :cond_606

    .line 207
    new-instance v9, Ljava/util/ArrayList;

    .line 208
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v9, v2}, Ljava/util/ArrayList;-><init>(I)V

    move/from16 v2, v16

    .line 209
    :goto_5ce
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5ef

    .line 210
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 211
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    invoke-virtual {v3}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    move-result-object v5

    check-cast v4, Landroid/util/ArrayMap;

    invoke-virtual {v4, v5, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->createVisibilityDocument(Landroid/app/appsearch/InternalVisibilityConfig;)Landroid/app/appsearch/GenericDocument;

    move-result-object v3

    .line 213
    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5ce

    .line 214
    :cond_5ef
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_605

    .line 215
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    const/4 v12, 0x0

    sget-object v13, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    const-string v7, "VS#Pkg"

    const/4 v10, 0x0

    move-object v15, v11

    const/4 v11, 0x0

    move-object v14, v15

    invoke-virtual/range {v6 .. v14}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    :cond_605
    return-void

    .line 216
    :cond_606
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 217
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 218
    :cond_610
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 219
    invoke-virtual {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final getVisibilitySchemaResponse(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse;
    .registers 5

    .line 1
    const-string v0, "VS#Pkg"

    .line 2
    .line 3
    invoke-static {v0, p1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    new-instance v0, Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 21
    .line 22
    invoke-direct {v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;-><init>()V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 26
    .line 27
    invoke-virtual {v1, p1}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    :goto_26
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    if-eqz v1, :cond_4c

    .line 44
    .line 45
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 50
    .line 51
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    .line 56
    .line 57
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getVersion()I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    invoke-virtual {v0, v1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setVersion(I)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 65
    .line 66
    .line 67
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/converter/SchemaToProtoConverter;->toAppSearchSchema(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)Landroid/app/appsearch/AppSearchSchema;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-virtual {v0, v1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->addSchema(Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 72
    .line 73
    .line 74
    goto :goto_26

    .line 75
    :catchall_4a
    move-exception p1

    .line 76
    goto :goto_5c

    .line 77
    :cond_4c
    invoke-virtual {v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->build()Landroid/app/appsearch/GetSchemaResponse;

    .line 78
    .line 79
    .line 80
    move-result-object p1
    :try_end_50
    .catchall {:try_start_13 .. :try_end_50} :catchall_4a

    .line 81
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 82
    .line 83
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 90
    .line 91
    .line 92
    return-object p1

    .line 93
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 94
    .line 95
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 96
    .line 97
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 102
    .line 103
    .line 104
    throw p1
.end method

.method public final queryVisibilityDocument(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15

    .line 1
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    filled-new-array {p2}, [Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    invoke-virtual {v0, p2}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    const/16 v0, 0x64

    .line 15
    .line 16
    invoke-virtual {p2, v0}, Landroid/app/appsearch/SearchSpec$Builder;->setResultCountPerPage(I)Landroid/app/appsearch/SearchSpec$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    const-string v3, ""

    .line 25
    .line 26
    const/4 v5, 0x0

    .line 27
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 28
    .line 29
    const-string v1, "VS#Pkg"

    .line 30
    .line 31
    const/4 v6, 0x0

    .line 32
    move-object v2, p1

    .line 33
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    new-instance p2, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    :goto_2d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-nez v1, :cond_5e

    .line 51
    .line 52
    const/4 v1, 0x0

    .line 53
    :goto_34
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    if-ge v1, v2, :cond_4a

    .line 58
    .line 59
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    check-cast v2, Landroid/app/appsearch/SearchResult;

    .line 64
    .line 65
    invoke-virtual {v2}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    add-int/lit8 v1, v1, 0x1

    .line 73
    .line 74
    goto :goto_34

    .line 75
    :cond_4a
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 76
    .line 77
    .line 78
    move-result-wide v8

    .line 79
    const/4 v10, 0x0

    .line 80
    move-object v11, v6

    .line 81
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 82
    .line 83
    const-string v7, "VS#Pkg"

    .line 84
    .line 85
    invoke-virtual/range {v6 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getNextPage(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    move-object v6, v11

    .line 90
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    goto :goto_2d

    .line 95
    :cond_5e
    return-object p2
.end method

.method public final removeVisibility(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 2
    .line 3
    const-string v1, " to remove."

    .line 4
    .line 5
    const-string v2, "AppSearchVisibilityStor"

    .line 6
    .line 7
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-eqz v3, :cond_6e

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    check-cast v3, Ljava/lang/String;

    .line 22
    .line 23
    iget-object v4, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 24
    .line 25
    check-cast v4, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    if-eqz v4, :cond_a

    .line 32
    .line 33
    const/4 v4, 0x6

    .line 34
    :try_start_21
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    .line 35
    .line 36
    const-string v6, ""

    .line 37
    .line 38
    invoke-virtual {v0, v5, v6, v3, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->remove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_28
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_21 .. :try_end_28} :catch_29

    .line 39
    .line 40
    .line 41
    goto :goto_44

    .line 42
    :catch_29
    move-exception v5

    .line 43
    invoke-virtual {v5}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    .line 44
    .line 45
    .line 46
    move-result v6

    .line 47
    if-ne v6, v4, :cond_6d

    .line 48
    .line 49
    new-instance v5, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string v6, "Cannot find visibility document for "

    .line 52
    .line 53
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    :goto_44
    :try_start_44
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAndroidVOverlayDatabaseName:Ljava/lang/String;

    .line 70
    .line 71
    const-string v6, "androidVOverlay"

    .line 72
    .line 73
    invoke-virtual {v0, v5, v6, v3, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->remove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_4b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_44 .. :try_end_4b} :catch_4c

    .line 74
    .line 75
    .line 76
    goto :goto_a

    .line 77
    :catch_4c
    move-exception v5

    .line 78
    invoke-virtual {v5}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    .line 79
    .line 80
    .line 81
    move-result v6

    .line 82
    if-ne v6, v4, :cond_6c

    .line 83
    .line 84
    sget-boolean v4, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 85
    .line 86
    if-eqz v4, :cond_a

    .line 87
    .line 88
    new-instance v4, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-string v5, "Cannot find Android V overlay document for "

    .line 91
    .line 92
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    goto :goto_a

    .line 109
    :cond_6c
    throw v5

    .line 110
    :cond_6d
    throw v5

    .line 111
    :cond_6e
    return-void
.end method

.method public final setVisibility(Ljava/util/List;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    new-instance v3, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v7, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    move v4, v2

    .line 15
    :goto_e
    move-object/from16 v0, p1

    .line 16
    .line 17
    check-cast v0, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    if-ge v4, v5, :cond_18b

    .line 24
    .line 25
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    move-object v5, v0

    .line 30
    check-cast v5, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 31
    .line 32
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 33
    .line 34
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v6

    .line 38
    check-cast v0, Landroid/util/ArrayMap;

    .line 39
    .line 40
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 45
    .line 46
    invoke-virtual {v5, v0}, Landroid/app/appsearch/InternalVisibilityConfig;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v6

    .line 50
    if-eqz v6, :cond_37

    .line 51
    .line 52
    move-object/from16 v12, p2

    .line 53
    .line 54
    goto/16 :goto_187

    .line 55
    .line 56
    :cond_37
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->createVisibilityDocument(Landroid/app/appsearch/InternalVisibilityConfig;)Landroid/app/appsearch/GenericDocument;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    invoke-virtual {v6}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibleToConfigs()Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object v8

    .line 75
    const-string v9, "androidVOverlay"

    .line 76
    .line 77
    if-nez v6, :cond_57

    .line 78
    .line 79
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    .line 80
    .line 81
    .line 82
    move-result v10

    .line 83
    if-eqz v10, :cond_57

    .line 84
    .line 85
    const/4 v6, 0x0

    .line 86
    goto/16 :goto_142

    .line 87
    .line 88
    :cond_57
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->newBuilder()Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto$Builder;

    .line 89
    .line 90
    .line 91
    move-result-object v10

    .line 92
    if-eqz v6, :cond_6b

    .line 93
    .line 94
    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->convertPackageIdentifierToProto(Landroid/app/appsearch/PackageIdentifier;)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 99
    .line 100
    .line 101
    iget-object v11, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 102
    .line 103
    check-cast v11, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 104
    .line 105
    invoke-static {v11, v6}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->-$$Nest$msetPubliclyVisibleTargetPackage(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;)V

    .line 106
    .line 107
    .line 108
    :cond_6b
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->newBuilder()Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto$Builder;

    .line 109
    .line 110
    .line 111
    move-result-object v6

    .line 112
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 113
    .line 114
    .line 115
    iget-object v11, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 116
    .line 117
    check-cast v11, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;

    .line 118
    .line 119
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    check-cast v10, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 124
    .line 125
    invoke-static {v11, v10}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->-$$Nest$msetVisibilityConfig(Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;)V

    .line 126
    .line 127
    .line 128
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    .line 129
    .line 130
    .line 131
    move-result v10

    .line 132
    if-nez v10, :cond_11a

    .line 133
    .line 134
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 135
    .line 136
    .line 137
    move-result-object v8

    .line 138
    :goto_89
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 139
    .line 140
    .line 141
    move-result v10

    .line 142
    if-eqz v10, :cond_11a

    .line 143
    .line 144
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v10

    .line 148
    check-cast v10, Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 149
    .line 150
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->newBuilder()Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto$Builder;

    .line 151
    .line 152
    .line 153
    move-result-object v11

    .line 154
    invoke-virtual {v10}, Landroid/app/appsearch/SchemaVisibilityConfig;->getAllowedPackages()Ljava/util/List;

    .line 155
    .line 156
    .line 157
    move-result-object v12

    .line 158
    move v13, v2

    .line 159
    :goto_9e
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 160
    .line 161
    .line 162
    move-result v14

    .line 163
    if-ge v13, v14, :cond_bb

    .line 164
    .line 165
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v14

    .line 169
    check-cast v14, Landroid/app/appsearch/PackageIdentifier;

    .line 170
    .line 171
    invoke-static {v14}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->convertPackageIdentifierToProto(Landroid/app/appsearch/PackageIdentifier;)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 172
    .line 173
    .line 174
    move-result-object v14

    .line 175
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 176
    .line 177
    .line 178
    iget-object v15, v11, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 179
    .line 180
    check-cast v15, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 181
    .line 182
    invoke-static {v15, v14}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->-$$Nest$maddVisibleToPackages(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;)V

    .line 183
    .line 184
    .line 185
    add-int/lit8 v13, v13, 0x1

    .line 186
    .line 187
    goto :goto_9e

    .line 188
    :cond_bb
    invoke-virtual {v10}, Landroid/app/appsearch/SchemaVisibilityConfig;->getRequiredPermissions()Ljava/util/Set;

    .line 189
    .line 190
    .line 191
    move-result-object v12

    .line 192
    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    .line 193
    .line 194
    .line 195
    move-result v13

    .line 196
    if-nez v13, :cond_f4

    .line 197
    .line 198
    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 199
    .line 200
    .line 201
    move-result-object v12

    .line 202
    :goto_c9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 203
    .line 204
    .line 205
    move-result v13

    .line 206
    if-eqz v13, :cond_f4

    .line 207
    .line 208
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 209
    .line 210
    .line 211
    move-result-object v13

    .line 212
    check-cast v13, Ljava/util/Set;

    .line 213
    .line 214
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;->newBuilder()Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto$Builder;

    .line 215
    .line 216
    .line 217
    move-result-object v14

    .line 218
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 219
    .line 220
    .line 221
    iget-object v15, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 222
    .line 223
    check-cast v15, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;

    .line 224
    .line 225
    invoke-static {v15, v13}, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;->-$$Nest$maddAllPermissions(Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;Ljava/lang/Iterable;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 229
    .line 230
    .line 231
    iget-object v13, v11, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 232
    .line 233
    check-cast v13, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 234
    .line 235
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 236
    .line 237
    .line 238
    move-result-object v14

    .line 239
    check-cast v14, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;

    .line 240
    .line 241
    invoke-static {v13, v14}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->-$$Nest$maddVisibleToPermissions(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;)V

    .line 242
    .line 243
    .line 244
    goto :goto_c9

    .line 245
    :cond_f4
    invoke-virtual {v10}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 246
    .line 247
    .line 248
    move-result-object v10

    .line 249
    if-eqz v10, :cond_108

    .line 250
    .line 251
    invoke-static {v10}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->convertPackageIdentifierToProto(Landroid/app/appsearch/PackageIdentifier;)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 252
    .line 253
    .line 254
    move-result-object v10

    .line 255
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 256
    .line 257
    .line 258
    iget-object v12, v11, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 259
    .line 260
    check-cast v12, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 261
    .line 262
    invoke-static {v12, v10}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->-$$Nest$msetPubliclyVisibleTargetPackage(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;)V

    .line 263
    .line 264
    .line 265
    :cond_108
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 266
    .line 267
    .line 268
    move-result-object v10

    .line 269
    check-cast v10, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 270
    .line 271
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 272
    .line 273
    .line 274
    iget-object v11, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 275
    .line 276
    check-cast v11, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;

    .line 277
    .line 278
    invoke-static {v11, v10}, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;->-$$Nest$maddVisibleToConfigs(Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;)V

    .line 279
    .line 280
    .line 281
    goto/16 :goto_89

    .line 282
    .line 283
    :cond_11a
    new-instance v8, Landroid/app/appsearch/GenericDocument$Builder;

    .line 284
    .line 285
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v10

    .line 289
    const-string v11, "AndroidVOverlayType"

    .line 290
    .line 291
    invoke-direct {v8, v9, v10, v11}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 295
    .line 296
    .line 297
    move-result-object v6

    .line 298
    check-cast v6, Lcom/android/server/appsearch/appsearch/proto/AndroidVOverlayProto;

    .line 299
    .line 300
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 301
    .line 302
    .line 303
    move-result-object v6

    .line 304
    filled-new-array {v6}, [[B

    .line 305
    .line 306
    .line 307
    move-result-object v6

    .line 308
    const-string v10, "visibilityProtoSerializeProperty"

    .line 309
    .line 310
    invoke-virtual {v8, v10, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 311
    .line 312
    .line 313
    move-result-object v6

    .line 314
    const-wide/16 v10, 0x0

    .line 315
    .line 316
    invoke-virtual {v6, v10, v11}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 317
    .line 318
    .line 319
    invoke-virtual {v6}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 320
    .line 321
    .line 322
    move-result-object v6

    .line 323
    :goto_142
    if-eqz v6, :cond_14a

    .line 324
    .line 325
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    .line 327
    .line 328
    :cond_147
    move-object/from16 v12, p2

    .line 329
    .line 330
    goto :goto_17c

    .line 331
    :cond_14a
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v6

    .line 335
    if-eqz v0, :cond_147

    .line 336
    .line 337
    invoke-virtual {v0}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 338
    .line 339
    .line 340
    move-result-object v8

    .line 341
    invoke-virtual {v8}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 342
    .line 343
    .line 344
    move-result-object v8

    .line 345
    if-nez v8, :cond_164

    .line 346
    .line 347
    invoke-virtual {v0}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibleToConfigs()Ljava/util/Set;

    .line 348
    .line 349
    .line 350
    move-result-object v0

    .line 351
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 352
    .line 353
    .line 354
    move-result v0

    .line 355
    if-nez v0, :cond_147

    .line 356
    .line 357
    :cond_164
    :try_start_164
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 358
    .line 359
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAndroidVOverlayDatabaseName:Ljava/lang/String;
    :try_end_168
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_164 .. :try_end_168} :catch_170

    .line 360
    .line 361
    move-object/from16 v12, p2

    .line 362
    .line 363
    :try_start_16a
    invoke-virtual {v0, v8, v9, v6, v12}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->remove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_16d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_16a .. :try_end_16d} :catch_16e

    .line 364
    .line 365
    .line 366
    goto :goto_17c

    .line 367
    :catch_16e
    move-exception v0

    .line 368
    goto :goto_173

    .line 369
    :catch_170
    move-exception v0

    .line 370
    move-object/from16 v12, p2

    .line 371
    .line 372
    :goto_173
    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    .line 373
    .line 374
    .line 375
    move-result v6

    .line 376
    const/4 v8, 0x6

    .line 377
    if-ne v6, v8, :cond_17b

    .line 378
    .line 379
    goto :goto_17c

    .line 380
    :cond_17b
    throw v0

    .line 381
    :goto_17c
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 382
    .line 383
    invoke-virtual {v5}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v6

    .line 387
    check-cast v0, Landroid/util/ArrayMap;

    .line 388
    .line 389
    invoke-virtual {v0, v6, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    :goto_187
    add-int/lit8 v4, v4, 0x1

    .line 393
    .line 394
    goto/16 :goto_e

    .line 395
    .line 396
    :cond_18b
    move-object/from16 v12, p2

    .line 397
    .line 398
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 399
    .line 400
    .line 401
    move-result v0

    .line 402
    if-nez v0, :cond_1ba

    .line 403
    .line 404
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 405
    .line 406
    .line 407
    move-result v0

    .line 408
    if-nez v0, :cond_1a7

    .line 409
    .line 410
    const/4 v10, 0x0

    .line 411
    sget-object v11, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 412
    .line 413
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 414
    .line 415
    const-string v5, "VS#Pkg"

    .line 416
    .line 417
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAndroidVOverlayDatabaseName:Ljava/lang/String;

    .line 418
    .line 419
    const/4 v8, 0x0

    .line 420
    const/4 v9, 0x0

    .line 421
    invoke-virtual/range {v4 .. v12}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 422
    .line 423
    .line 424
    :cond_1a7
    const/4 v6, 0x0

    .line 425
    sget-object v7, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->LITE:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 426
    .line 427
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 428
    .line 429
    const-string v2, "VS#Pkg"

    .line 430
    .line 431
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mDatabaseName:Ljava/lang/String;

    .line 432
    .line 433
    const/4 v4, 0x0

    .line 434
    const/4 v5, 0x0

    .line 435
    move-object v8, v2

    .line 436
    move-object v2, v1

    .line 437
    move-object v1, v8

    .line 438
    move-object/from16 v8, p2

    .line 439
    .line 440
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 441
    .line 442
    .line 443
    :cond_1ba
    return-void
.end method
