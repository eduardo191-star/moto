.class Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PrimaryDexUse"
.end annotation


# instance fields
.field mRecordByLoader:Ljava/util/Map;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1184
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/PrimaryDexUseProto;)V
    .registers 6

    .line 1198
    invoke-virtual {p1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->getRecordList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    .line 1199
    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    .line 1200
    invoke-virtual {v1, v0}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->fromProto(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V

    .line 1201
    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    .line 1202
    invoke-virtual {v0}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->getLoadingPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1203
    invoke-virtual {v0}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->getIsolatedProcess()Z

    move-result v0

    .line 1202
    invoke-static {v3, v0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    move-result-object v0

    .line 1201
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_33
    return-void
.end method

.method toProto(Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;)V
    .registers 5

    .line 1187
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1189
    invoke-static {}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->newBuilder()Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1190
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;->setLoadingPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1191
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->isolatedProcess()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;->setIsolatedProcess(Z)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    move-result-object v1

    .line 1192
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;

    invoke-virtual {v0, v1}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->toProto(Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;)V

    .line 1193
    invoke-virtual {p1, v1}, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;->addRecord(Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;)Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;

    goto :goto_a

    :cond_43
    return-void
.end method
