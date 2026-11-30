.class Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SecondaryDexUse"
.end annotation


# instance fields
.field mRecordByLoader:Ljava/util/Map;

.field mUserHandle:Landroid/os/UserHandle;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1210
    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mUserHandle:Landroid/os/UserHandle;

    .line 1211
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/SecondaryDexUseProto;Ljava/util/function/Function;)V
    .registers 8

    .line 1227
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->hasUserId()Z

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 1228
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->getUserId()Lcom/android/server/art/proto/Int32Value;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/proto/Int32Value;->getValue()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mUserHandle:Landroid/os/UserHandle;

    .line 1229
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->getRecordList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    .line 1232
    invoke-virtual {v1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getClassLoaderContext()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1231
    invoke-interface {p2, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_3d

    .line 1234
    invoke-static {v2}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    goto :goto_1d

    .line 1238
    :cond_3d
    new-instance v2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    .line 1239
    invoke-virtual {v2, v1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->fromProto(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V

    .line 1241
    iget-object v3, v2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    invoke-static {v3}, Lcom/android/server/art/Utils;->isNativeAbi(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_62

    .line 1243
    iget-object v1, v2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    .line 1245
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->getDexFile()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 1243
    const-string v2, "Ignoring secondary dex use record with non-native ABI \'%s\' for \'%s\'"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    goto :goto_1d

    .line 1249
    :cond_62
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    .line 1250
    invoke-virtual {v1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getLoadingPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1251
    invoke-virtual {v1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getIsolatedProcess()Z

    move-result v1

    .line 1250
    invoke-static {v4, v1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    move-result-object v1

    .line 1249
    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_78
    return-void
.end method

.method toProto(Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;)V
    .registers 5

    .line 1214
    invoke-static {}, Lcom/android/server/art/proto/Int32Value;->newBuilder()Lcom/android/server/art/proto/Int32Value$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/Int32Value$Builder;->setValue(I)Lcom/android/server/art/proto/Int32Value$Builder;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;->setUserId(Lcom/android/server/art/proto/Int32Value$Builder;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    .line 1215
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1217
    invoke-static {}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->newBuilder()Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1218
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;->setLoadingPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1219
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->isolatedProcess()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;->setIsolatedProcess(Z)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1220
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    invoke-virtual {v0, v1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->toProto(Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;)V

    .line 1221
    invoke-virtual {p1, v1}, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;->addRecord(Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    goto :goto_1b

    :cond_54
    return-void
.end method
