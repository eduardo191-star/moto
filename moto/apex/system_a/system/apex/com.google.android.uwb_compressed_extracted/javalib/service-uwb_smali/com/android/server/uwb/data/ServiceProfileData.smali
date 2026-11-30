.class public Lcom/android/server/uwb/data/ServiceProfileData;
.super Ljava/lang/Object;
.source "ServiceProfileData.java"

# interfaces
.implements Lcom/android/server/uwb/UwbConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;


# direct methods
.method public static synthetic $r8$lambda$46Q6kMC4oI2RVw_xsD54__s3eEo(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;[B)V
    .registers 2

    .line 184
    invoke-static {p1}, Lcom/android/x/uwb/com/google/protobuf/ByteString;->copyFrom([B)Lcom/android/x/uwb/com/google/protobuf/ByteString;

    move-result-object p1

    .line 183
    invoke-virtual {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setSecureBlob(Lcom/android/x/uwb/com/google/protobuf/ByteString;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$C4nCaHZAq2L5UEfqDXOoKyk_OPk(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;Lcom/android/server/uwb/util/ObjectIdentifier;)V
    .registers 2

    .line 180
    iget-object p1, p1, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    .line 181
    invoke-static {p1}, Lcom/android/x/uwb/com/google/protobuf/ByteString;->copyFrom([B)Lcom/android/x/uwb/com/google/protobuf/ByteString;

    move-result-object p1

    .line 180
    invoke-virtual {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setServiceAdfOid(Lcom/android/x/uwb/com/google/protobuf/ByteString;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/data/ServiceProfileData$DataSource;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/server/uwb/data/ServiceProfileData;->mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;

    return-void
.end method


# virtual methods
.method public deserializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V
    .registers 4

    if-eqz p1, :cond_1a

    .line 195
    invoke-virtual {p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->hasVersion()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1a

    .line 200
    :cond_9
    invoke-virtual {p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 202
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/data/ServiceProfileData;->deserializeDataVersion1(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V

    return-void

    .line 205
    :cond_14
    const-string p0, "Unknown Uwb config store version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 196
    :cond_1a
    :goto_1a
    const-string p0, "ServiceProfileData"

    const-string p1, "No data stored"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public deserializeDataVersion1(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V
    .registers 9

    .line 213
    invoke-virtual {p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->getServiceConfigList()Ljava/util/List;

    move-result-object p1

    .line 214
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 215
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    .line 216
    new-instance v2, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 217
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getServiceInstanceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    .line 218
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getUid()I

    move-result v4

    .line 219
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 220
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getServiceId()I

    move-result v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;-><init>(Ljava/util/UUID;ILjava/lang/String;I)V

    .line 221
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getServiceAppletId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->setServiceAppletId(I)V

    .line 222
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getAdfStatus()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->setAdfStatus(I)V

    .line 225
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getServiceAdfOid()Lcom/android/x/uwb/com/google/protobuf/ByteString;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/uwb/util/ObjectIdentifier;->fromBytes([B)Lcom/android/server/uwb/util/ObjectIdentifier;

    move-result-object v3

    .line 224
    invoke-virtual {v2, v3}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->setServiceAdfOid(Lcom/android/server/uwb/util/ObjectIdentifier;)V

    .line 228
    invoke-virtual {v1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->getSecureBlob()Lcom/android/x/uwb/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v1

    .line 227
    invoke-virtual {v2, v1}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->setSecureBlob([B)V

    .line 229
    iget-object v1, v2, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceInstanceID:Ljava/util/UUID;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 231
    :cond_60
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData;->mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;

    invoke-interface {p0, v0}, Lcom/android/server/uwb/data/ServiceProfileData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 246
    const-string p0, "ServiceProfileData"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 241
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData;->mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;

    invoke-interface {p0}, Lcom/android/server/uwb/data/ServiceProfileData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 236
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData;->mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;

    invoke-interface {p0}, Lcom/android/server/uwb/data/ServiceProfileData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;)V
    .registers 6

    .line 168
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData;->mDataSource:Lcom/android/server/uwb/data/ServiceProfileData$DataSource;

    invoke-interface {p0}, Lcom/android/server/uwb/data/ServiceProfileData$DataSource;->toSerialize()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 170
    invoke-static {}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->newBuilder()Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    move-result-object v1

    .line 171
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 172
    iget-object v2, v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceInstanceID:Ljava/util/UUID;

    .line 173
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 172
    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setServiceInstanceId(Ljava/lang/String;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 174
    iget-object v2, v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setPackageName(Ljava/lang/String;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 175
    iget v2, v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->uid:I

    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setUid(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 176
    iget v2, v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceID:I

    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setServiceId(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 177
    invoke-virtual {v0}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->getServiceAppletId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setServiceAppletId(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 178
    invoke-virtual {v0}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->getAdfStatus()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;->setAdfStatus(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    .line 179
    invoke-virtual {v0}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->getServiceAdfOid()Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda0;-><init>(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;)V

    invoke-virtual {v2, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 182
    invoke-virtual {v0}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->getSecureBlob()Ljava/util/Optional;

    move-result-object v0

    new-instance v2, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda1;-><init>(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 185
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-virtual {p1, v0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;->addServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;

    goto :goto_e

    :cond_6c
    return-void
.end method
