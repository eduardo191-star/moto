.class Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SecondaryDexLocationManager"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheKey;,
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;
    }
.end annotation


# instance fields
.field private mCache:Ljava/util/Map;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 1324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1325
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;->mCache:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getLocations(Lcom/android/server/pm/pkg/PackageState;Landroid/os/UserHandle;)Ljava/util/List;
    .registers 7

    .line 1329
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    if-nez v0, :cond_9

    .line 1331
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 1334
    :cond_9
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getStorageUuid()Ljava/util/UUID;

    move-result-object v0

    .line 1335
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 1337
    invoke-static {p1, p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheKey;->create(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheKey;

    move-result-object v1

    .line 1338
    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;->mCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;

    if-eqz v2, :cond_2e

    .line 1339
    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 1340
    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 1343
    :cond_2e
    invoke-static {v0, p2, p1}, Landroid/os/Environment;->getDataCePackageDirectoryForUser(Ljava/util/UUID;Landroid/os/UserHandle;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1345
    invoke-static {v0, p2, p1}, Landroid/os/Environment;->getDataDePackageDirectoryForUser(Ljava/util/UUID;Landroid/os/UserHandle;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 1347
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 1348
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;->mCache:Ljava/util/Map;

    new-instance p2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;

    const/4 v2, 0x0

    invoke-direct {p2, p1, v0, v2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;-><init>(Ljava/util/List;Ljava/util/UUID;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    invoke-interface {p0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method
