.class public abstract Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final ANDROID_V_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

.field public static final DEPRECATED_PUBLIC_ACL_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

.field public static final VISIBILITY_DOCUMENT_SCHEMA:Landroid/app/appsearch/AppSearchSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 2
    .line 3
    const-string v1, "VisibilityType"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 9
    .line 10
    const-string v2, "notPlatformSurfaceable"

    .line 11
    .line 12
    invoke-direct {v1, v2}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 v2, 0x2

    .line 16
    invoke-virtual {v1, v2}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 29
    .line 30
    const-string v3, "packageName"

    .line 31
    .line 32
    invoke-direct {v1, v3}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const/4 v3, 0x1

    .line 36
    invoke-virtual {v1, v3}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 49
    .line 50
    const-string v4, "sha256Cert"

    .line 51
    .line 52
    invoke-direct {v1, v4}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1, v3}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 68
    .line 69
    const-string v4, "permission"

    .line 70
    .line 71
    const-string v5, "VisibilityPermissionType"

    .line 72
    .line 73
    invoke-direct {v1, v4, v5}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, v3}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    sput-object v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->VISIBILITY_DOCUMENT_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 93
    .line 94
    new-instance v0, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 95
    .line 96
    const-string v1, "AndroidVOverlayType"

    .line 97
    .line 98
    invoke-direct {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 102
    .line 103
    const-string v3, "visibilityProtoSerializeProperty"

    .line 104
    .line 105
    invoke-direct {v1, v3}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v1, v2}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    sput-object v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->ANDROID_V_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 125
    .line 126
    new-instance v0, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 127
    .line 128
    const-string v1, "PublicAclOverlayType"

    .line 129
    .line 130
    invoke-direct {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 134
    .line 135
    const-string v3, "publiclyVisibleTargetPackage"

    .line 136
    .line 137
    invoke-direct {v1, v3}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v1, v2}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    new-instance v1, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 153
    .line 154
    const-string v3, "publiclyVisibleTargetPackageSha256Cert"

    .line 155
    .line 156
    invoke-direct {v1, v3}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v1, v2}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    sput-object v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityToDocumentConverter;->DEPRECATED_PUBLIC_ACL_OVERLAY_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 176
    .line 177
    return-void
.end method

.method public static convertPackageIdentifierToProto(Landroid/app/appsearch/PackageIdentifier;)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;
    .registers 4

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->newBuilder()Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10
    .line 11
    .line 12
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 13
    .line 14
    check-cast v2, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 15
    .line 16
    invoke-static {v2, v1}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->-$$Nest$msetPackageName(Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Landroid/app/appsearch/PackageIdentifier;->getSha256Certificate()[B

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const/4 v1, 0x0

    .line 24
    array-length v2, p0

    .line 25
    invoke-static {p0, v1, v2}, Lcom/android/server/appsearch/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 30
    .line 31
    .line 32
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 33
    .line 34
    check-cast v1, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 35
    .line 36
    invoke-static {v1, p0}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->-$$Nest$msetPackageSha256Cert(Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;Lcom/android/server/appsearch/protobuf/ByteString;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 44
    .line 45
    return-object p0
.end method

.method public static convertVisibilityConfigFromProto(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;)Landroid/app/appsearch/SchemaVisibilityConfig;
    .registers 8

    .line 1
    new-instance v0, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->getVisibleToPackagesList()Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const/4 v2, 0x0

    .line 11
    move v3, v2

    .line 12
    :goto_b
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    if-ge v3, v4, :cond_2c

    .line 17
    .line 18
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->getVisibleToPackages(I)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    new-instance v5, Landroid/app/appsearch/PackageIdentifier;

    .line 23
    .line 24
    invoke-virtual {v4}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->getPackageName()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    invoke-virtual {v4}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->getPackageSha256Cert()Lcom/android/server/appsearch/protobuf/ByteString;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/ByteString;->toByteArray()[B

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    invoke-direct {v5, v6, v4}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v5}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->addAllowedPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    .line 40
    .line 41
    .line 42
    add-int/lit8 v3, v3, 0x1

    .line 43
    .line 44
    goto :goto_b

    .line 45
    :cond_2c
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->getVisibleToPermissionsList()Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    :goto_30
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-ge v2, v3, :cond_4b

    .line 54
    .line 55
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    check-cast v3, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;

    .line 60
    .line 61
    new-instance v4, Landroid/util/ArraySet;

    .line 62
    .line 63
    invoke-virtual {v3}, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;->getPermissionsList()Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    invoke-direct {v4, v3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v4}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->addRequiredPermissions(Ljava/util/Set;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    .line 71
    .line 72
    .line 73
    add-int/lit8 v2, v2, 0x1

    .line 74
    .line 75
    goto :goto_30

    .line 76
    :cond_4b
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->hasPubliclyVisibleTargetPackage()Z

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    if-eqz v1, :cond_69

    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->getPubliclyVisibleTargetPackage()Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    new-instance v1, Landroid/app/appsearch/PackageIdentifier;

    .line 87
    .line 88
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->getPackageName()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->getPackageSha256Cert()Lcom/android/server/appsearch/protobuf/ByteString;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->toByteArray()[B

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-direct {v1, v2, p0}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->setPubliclyVisibleTargetPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SchemaVisibilityConfig$Builder;

    .line 104
    .line 105
    .line 106
    :cond_69
    invoke-virtual {v0}, Landroid/app/appsearch/SchemaVisibilityConfig$Builder;->build()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    return-object p0
.end method

.method public static createVisibilityDocument(Landroid/app/appsearch/InternalVisibilityConfig;)Landroid/app/appsearch/GenericDocument;
    .registers 9

    .line 1
    new-instance v0, Landroid/app/appsearch/GenericDocument$Builder;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const-string v2, "VisibilityType"

    .line 8
    .line 9
    const-string v3, ""

    .line 10
    .line 11
    invoke-direct {v0, v3, v1, v2}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/app/appsearch/InternalVisibilityConfig;->isNotDisplayedBySystem()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x1

    .line 19
    new-array v3, v2, [Z

    .line 20
    .line 21
    const/4 v4, 0x0

    .line 22
    aput-boolean v1, v3, v4

    .line 23
    .line 24
    const-string v1, "notPlatformSurfaceable"

    .line 25
    .line 26
    invoke-virtual {v0, v1, v3}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0}, Landroid/app/appsearch/SchemaVisibilityConfig;->getAllowedPackages()Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    new-array v3, v3, [Ljava/lang/String;

    .line 42
    .line 43
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    const/4 v6, 0x2

    .line 48
    new-array v6, v6, [I

    .line 49
    .line 50
    const/16 v7, 0x20

    .line 51
    .line 52
    aput v7, v6, v2

    .line 53
    .line 54
    aput v5, v6, v4

    .line 55
    .line 56
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 57
    .line 58
    invoke-static {v2, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    check-cast v2, [[B

    .line 63
    .line 64
    move v5, v4

    .line 65
    :goto_40
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    if-ge v5, v6, :cond_61

    .line 70
    .line 71
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    check-cast v6, Landroid/app/appsearch/PackageIdentifier;

    .line 76
    .line 77
    invoke-virtual {v6}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v6

    .line 81
    aput-object v6, v3, v5

    .line 82
    .line 83
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v6

    .line 87
    check-cast v6, Landroid/app/appsearch/PackageIdentifier;

    .line 88
    .line 89
    invoke-virtual {v6}, Landroid/app/appsearch/PackageIdentifier;->getSha256Certificate()[B

    .line 90
    .line 91
    .line 92
    move-result-object v6

    .line 93
    aput-object v6, v2, v5

    .line 94
    .line 95
    add-int/lit8 v5, v5, 0x1

    .line 96
    .line 97
    goto :goto_40

    .line 98
    :cond_61
    const-string v1, "packageName"

    .line 99
    .line 100
    invoke-virtual {v0, v1, v3}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 101
    .line 102
    .line 103
    const-string v1, "sha256Cert"

    .line 104
    .line 105
    invoke-virtual {v0, v1, v2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0}, Landroid/app/appsearch/SchemaVisibilityConfig;->getRequiredPermissions()Ljava/util/Set;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    .line 113
    .line 114
    .line 115
    move-result v1

    .line 116
    if-nez v1, :cond_9f

    .line 117
    .line 118
    invoke-interface {p0}, Ljava/util/Set;->size()I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    new-array v1, v1, [Landroid/app/appsearch/GenericDocument;

    .line 123
    .line 124
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    :goto_7f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 129
    .line 130
    .line 131
    move-result v2

    .line 132
    if-eqz v2, :cond_9a

    .line 133
    .line 134
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    check-cast v2, Ljava/util/Set;

    .line 139
    .line 140
    new-instance v3, Landroid/app/appsearch/VisibilityPermissionConfig;

    .line 141
    .line 142
    invoke-direct {v3, v2}, Landroid/app/appsearch/VisibilityPermissionConfig;-><init>(Ljava/util/Set;)V

    .line 143
    .line 144
    .line 145
    add-int/lit8 v2, v4, 0x1

    .line 146
    .line 147
    invoke-virtual {v3}, Landroid/app/appsearch/VisibilityPermissionConfig;->toGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    aput-object v3, v1, v4

    .line 152
    .line 153
    move v4, v2

    .line 154
    goto :goto_7f

    .line 155
    :cond_9a
    const-string p0, "permission"

    .line 156
    .line 157
    invoke-virtual {v0, p0, v1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 158
    .line 159
    .line 160
    :cond_9f
    const-wide/16 v1, 0x0

    .line 161
    .line 162
    invoke-virtual {v0, v1, v2}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    return-object p0
.end method
