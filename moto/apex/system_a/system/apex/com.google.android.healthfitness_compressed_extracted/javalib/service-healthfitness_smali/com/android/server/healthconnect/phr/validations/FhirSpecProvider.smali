.class public Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final FHIR_COMPLEX_TYPES_WITHOUT_CONFIG:Ljava/util/Set;

.field public static final FHIR_VERSION_R4B:Landroid/health/connect/datatypes/FhirVersion;

.field public static final R4B_CODEABLE_REFERENCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

.field public static final R4B_RATIO_RANGE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;


# instance fields
.field public final mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

.field public final mPrimitiveTypes:Ljava/util/Set;

.field public final mResourceTypeIntToFhirSpecMap:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 1
    const-string v0, "4.3.0"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_VERSION_R4B:Landroid/health/connect/datatypes/FhirVersion;

    .line 8
    .line 9
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 19
    .line 20
    .line 21
    sget-object v3, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_STRING:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 22
    .line 23
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 31
    .line 32
    const-string v4, "id"

    .line 33
    .line 34
    invoke-virtual {v0, v4, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    const/4 v5, 0x1

    .line 42
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 43
    .line 44
    .line 45
    sget-object v6, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_EXTENSION:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 46
    .line 47
    invoke-virtual {v1, v6}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 55
    .line 56
    const-string v7, "extension"

    .line 57
    .line 58
    invoke-virtual {v0, v7, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 66
    .line 67
    .line 68
    sget-object v8, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_QUANTITY:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 69
    .line 70
    invoke-virtual {v1, v8}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 78
    .line 79
    const-string v9, "lowNumerator"

    .line 80
    .line 81
    invoke-virtual {v0, v9, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 82
    .line 83
    .line 84
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v1, v8}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 99
    .line 100
    const-string v9, "highNumerator"

    .line 101
    .line 102
    invoke-virtual {v0, v9, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 103
    .line 104
    .line 105
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, v8}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 120
    .line 121
    const-string v8, "denominator"

    .line 122
    .line 123
    invoke-virtual {v0, v8, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 131
    .line 132
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->R4B_RATIO_RANGE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 133
    .line 134
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 153
    .line 154
    invoke-virtual {v0, v4, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 155
    .line 156
    .line 157
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1, v6}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 172
    .line 173
    invoke-virtual {v0, v7, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 174
    .line 175
    .line 176
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 177
    .line 178
    .line 179
    move-result-object v1

    .line 180
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 181
    .line 182
    .line 183
    sget-object v3, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_CODEABLE_CONCEPT:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 184
    .line 185
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 189
    .line 190
    .line 191
    move-result-object v1

    .line 192
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 193
    .line 194
    const-string v3, "concept"

    .line 195
    .line 196
    invoke-virtual {v0, v3, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 197
    .line 198
    .line 199
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 200
    .line 201
    .line 202
    move-result-object v1

    .line 203
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 204
    .line 205
    .line 206
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_REFERENCE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 207
    .line 208
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    check-cast v1, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 216
    .line 217
    const-string v2, "reference"

    .line 218
    .line 219
    invoke-virtual {v0, v2, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 227
    .line 228
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->R4B_CODEABLE_REFERENCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 229
    .line 230
    sget-object v0, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_RESOURCE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 231
    .line 232
    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_COMPLEX_TYPES_WITHOUT_CONFIG:Ljava/util/Set;

    .line 237
    .line 238
    return-void
.end method

.method public constructor <init>(Lcom/android/server/healthconnect/proto/FhirResourceSpec;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mResourceTypeIntToFhirSpecMap:Ljava/util/Map;

    .line 10
    .line 11
    new-instance v0, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

    .line 17
    .line 18
    new-instance v0, Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mPrimitiveTypes:Ljava/util/Set;

    .line 24
    .line 25
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->getResourceTypeToConfigMap()Ljava/util/Map;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-instance v1, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticLambda1;

    .line 30
    .line 31
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p0, v1, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 35
    .line 36
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 37
    .line 38
    .line 39
    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->getFhirDataTypeConfigsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-eqz v0, :cond_8d

    .line 55
    .line 56
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 61
    .line 62
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->getFhirType()Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->getKind()Lcom/android/server/healthconnect/proto/Kind;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    const/4 v3, 0x2

    .line 75
    if-eq v2, v3, :cond_87

    .line 76
    .line 77
    const/4 v3, 0x3

    .line 78
    const/4 v4, 0x0

    .line 79
    if-ne v2, v3, :cond_79

    .line 80
    .line 81
    sget-object v2, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_COMPLEX_TYPES_WITHOUT_CONFIG:Ljava/util/Set;

    .line 82
    .line 83
    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    if-eqz v2, :cond_59

    .line 88
    .line 89
    goto :goto_31

    .line 90
    :cond_59
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->hasFhirComplexTypeConfig()Z

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    if-eqz v2, :cond_6b

    .line 95
    .line 96
    iget-object v2, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

    .line 97
    .line 98
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->getFhirComplexTypeConfig()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    check-cast v2, Landroid/util/ArrayMap;

    .line 103
    .line 104
    invoke-virtual {v2, v1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    goto :goto_31

    .line 108
    :cond_6b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->getKind()Lcom/android/server/healthconnect/proto/Kind;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    const-string p1, "Missing config for data type: "

    .line 117
    .line 118
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw v4

    .line 122
    :cond_79
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/FhirDataType;->getKind()Lcom/android/server/healthconnect/proto/Kind;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    const-string p1, "Unexpected type kind: "

    .line 131
    .line 132
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    throw v4

    .line 136
    :cond_87
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mPrimitiveTypes:Ljava/util/Set;

    .line 137
    .line 138
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    goto :goto_31

    .line 142
    :cond_8d
    iget-object p1, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

    .line 143
    .line 144
    sget-object v0, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_CODEABLE_REFERENCE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 145
    .line 146
    sget-object v1, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->R4B_CODEABLE_REFERENCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 147
    .line 148
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

    .line 152
    .line 153
    sget-object p1, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_RATIO_RANGE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 154
    .line 155
    sget-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->R4B_RATIO_RANGE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 156
    .line 157
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    return-void
.end method


# virtual methods
.method public final getFhirResourceTypeConfig(I)Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;
    .registers 3

    .line 1
    invoke-static {p1}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mResourceTypeIntToFhirSpecMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast p0, Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 17
    .line 18
    if-eqz p0, :cond_14

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_14
    const-string p0, "Could not find config for resource type "

    .line 22
    .line 23
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0
.end method

.method public final synthetic lambda$new$0(Ljava/lang/Integer;Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0xf

    .line 6
    .line 7
    if-ne v0, v1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-static {v0}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mResourceTypeIntToFhirSpecMap:Ljava/util/Map;

    .line 18
    .line 19
    check-cast p0, Landroid/util/ArrayMap;

    .line 20
    .line 21
    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    return-void
.end method
