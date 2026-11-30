.class Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PackageDexUse"
.end annotation


# instance fields
.field mPrimaryDexUseByDexFile:Ljava/util/Map;

.field mSecondaryDexUseByDexFile:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$a_ysS-B4sASBqnKFWbdkSZy8W2A(Ljava/util/function/BiFunction;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1177
    invoke-interface {p0, p1, p2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 1129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1134
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    .line 1140
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/PackageDexUseProto;Ljava/util/function/Function;Ljava/util/function/BiFunction;)V
    .registers 9

    .line 1158
    invoke-virtual {p1}, Lcom/android/server/art/proto/PackageDexUseProto;->getPrimaryDexUseList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/proto/PrimaryDexUseProto;

    .line 1159
    new-instance v3, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    invoke-direct {v3, v2}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    .line 1160
    invoke-virtual {v3, v1}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->fromProto(Lcom/android/server/art/proto/PrimaryDexUseProto;)V

    .line 1161
    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    .line 1162
    invoke-virtual {v1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->getDexFile()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1161
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 1164
    :cond_2b
    invoke-virtual {p1}, Lcom/android/server/art/proto/PackageDexUseProto;->getSecondaryDexUseList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    .line 1165
    invoke-virtual {v0}, Lcom/android/server/art/proto/SecondaryDexUseProto;->getDexFile()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1168
    invoke-interface {p2, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_53

    .line 1170
    invoke-static {v3}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    goto :goto_33

    .line 1174
    :cond_53
    new-instance v3, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    invoke-direct {v3, v2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    .line 1175
    new-instance v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;

    invoke-direct {v4, p3, v1}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/BiFunction;Ljava/lang/String;)V

    invoke-virtual {v3, v0, v4}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->fromProto(Lcom/android/server/art/proto/SecondaryDexUseProto;Ljava/util/function/Function;)V

    .line 1178
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_33

    :cond_66
    return-void
.end method

.method toProto(Lcom/android/server/art/proto/PackageDexUseProto$Builder;)V
    .registers 6

    .line 1143
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1144
    invoke-static {}, Lcom/android/server/art/proto/PrimaryDexUseProto;->newBuilder()Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;->setDexFile(Ljava/lang/String;)Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;

    move-result-object v2

    .line 1145
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    invoke-virtual {v1, v2}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->toProto(Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;)V

    .line 1146
    invoke-virtual {p1, v2}, Lcom/android/server/art/proto/PackageDexUseProto$Builder;->addPrimaryDexUse(Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    goto :goto_a

    .line 1148
    :cond_31
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1149
    invoke-static {}, Lcom/android/server/art/proto/SecondaryDexUseProto;->newBuilder()Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;->setDexFile(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    move-result-object v1

    .line 1150
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    invoke-virtual {v0, v1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->toProto(Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;)V

    .line 1151
    invoke-virtual {p1, v1}, Lcom/android/server/art/proto/PackageDexUseProto$Builder;->addSecondaryDexUse(Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    goto :goto_3b

    :cond_62
    return-void
.end method
