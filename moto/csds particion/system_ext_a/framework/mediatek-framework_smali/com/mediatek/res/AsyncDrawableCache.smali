.class Lcom/mediatek/res/AsyncDrawableCache;
.super Ljava/lang/Object;
.source "AsyncDrawableCache.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "AsyncDrawableCache"

.field private static blacklist isDEBUG:Z = false

.field private static blacklist isPreloaded:Z = false

.field private static blacklist lock:Ljava/lang/Object; = null

.field private static blacklist mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache; = null

.field private static final blacklist sClearCacheTime:J = 0x2710L

.field private static final blacklist sDefResolution:Ljava/lang/String; = "720"

.field private static final blacklist sDrawableCache:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Long;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sFeatureConfig:Ljava/lang/String; = null

.field private static final blacklist sPerfName:Ljava/lang/String; = "perf_img_scale"

.field private static blacklist sPreloadList:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sResolution:Ljava/lang/String; = null

.field private static final blacklist sResolutionEnableProp:Ljava/lang/String; = "ro.vendor.pref_scale_enable_cfg"

.field private static blacklist sResolutionList:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mclearCache(Lcom/mediatek/res/AsyncDrawableCache;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/res/AsyncDrawableCache;->clearCache()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfputisPreloaded(Z)V
    .registers 1

    sput-boolean p0, Lcom/mediatek/res/AsyncDrawableCache;->isPreloaded:Z

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 57
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    .line 59
    new-instance v1, Lcom/mediatek/res/AsyncDrawableCache$1;

    invoke-direct {v1}, Lcom/mediatek/res/AsyncDrawableCache$1;-><init>()V

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sPreloadList:Ljava/util/ArrayList;

    .line 66
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache;

    .line 69
    const-string v1, "ro.vendor.pref_scale_enable_cfg"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sFeatureConfig:Ljava/lang/String;

    .line 71
    const-string v1, "720"

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sResolution:Ljava/lang/String;

    .line 72
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    .line 74
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sResolutionList:Landroid/util/ArrayMap;

    .line 77
    sput-boolean v0, Lcom/mediatek/res/AsyncDrawableCache;->isPreloaded:Z

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/res/AsyncDrawableCache;->lock:Ljava/lang/Object;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 4

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->sResolutionList:Landroid/util/ArrayMap;

    const v1, 0x4b000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "480"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->sResolutionList:Landroid/util/ArrayMap;

    const v1, 0xe1000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "720"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->sResolutionList:Landroid/util/ArrayMap;

    const v1, 0x1fa400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "1080"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    return-void
.end method

.method private blacklist clearCache()V
    .registers 4

    .line 283
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    if-eqz v0, :cond_19

    .line 284
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-eqz v0, :cond_19

    .line 285
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 286
    :try_start_f
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 287
    monitor-exit v0

    goto :goto_19

    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_16

    throw v1

    .line 290
    :cond_19
    :goto_19
    sget-boolean v0, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v0, :cond_3b

    .line 291
    const-string v0, "AsyncDrawableCache"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clearCache, cache size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_3b
    return-void
.end method

.method private blacklist clearCacheAfterPreload()V
    .registers 5

    .line 296
    sget-boolean v0, Lcom/mediatek/res/AsyncDrawableCache;->isPreloaded:Z

    if-eqz v0, :cond_13

    .line 297
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 298
    .local v0, "timer":Ljava/util/Timer;
    new-instance v1, Lcom/mediatek/res/AsyncDrawableCache$2;

    invoke-direct {v1, p0}, Lcom/mediatek/res/AsyncDrawableCache$2;-><init>(Lcom/mediatek/res/AsyncDrawableCache;)V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 306
    .end local v0    # "timer":Ljava/util/Timer;
    :cond_13
    return-void
.end method

.method static blacklist getInstance()Lcom/mediatek/res/AsyncDrawableCache;
    .registers 2

    .line 88
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache;

    if-nez v0, :cond_17

    .line 89
    const-class v0, Lcom/mediatek/res/AsyncDrawableCache;

    monitor-enter v0

    .line 90
    :try_start_7
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache;

    if-nez v1, :cond_12

    .line 91
    new-instance v1, Lcom/mediatek/res/AsyncDrawableCache;

    invoke-direct {v1}, Lcom/mediatek/res/AsyncDrawableCache;-><init>()V

    sput-object v1, Lcom/mediatek/res/AsyncDrawableCache;->mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache;

    .line 93
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 95
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/res/AsyncDrawableCache;->mAsyncDrawableCache:Lcom/mediatek/res/AsyncDrawableCache;

    return-object v0
.end method

.method private blacklist isEnableFeature()Z
    .registers 5

    .line 257
    const/4 v0, 0x0

    .line 259
    .local v0, "isEnable":Z
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sFeatureConfig:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    .line 260
    const/4 v0, 0x0

    .line 261
    sput-boolean v2, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    goto :goto_2c

    .line 262
    :cond_10
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sFeatureConfig:Ljava/lang/String;

    const-string v3, "1"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 263
    const/4 v0, 0x1

    .line 264
    sput-boolean v2, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    goto :goto_2c

    .line 265
    :cond_1e
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sFeatureConfig:Ljava/lang/String;

    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 266
    const/4 v0, 0x1

    .line 267
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    .line 270
    :cond_2c
    :goto_2c
    return v0
.end method

.method private blacklist isUserUnlocked(Landroid/content/Context;)Z
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 274
    const-string v0, "user"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 275
    .local v0, "userManager":Landroid/os/UserManager;
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v1

    if-nez v1, :cond_10

    .line 276
    const/4 v1, 0x0

    return v1

    .line 279
    :cond_10
    const/4 v1, 0x1

    return v1
.end method

.method static synthetic blacklist lambda$preloadRes$0(Landroid/content/SharedPreferences;Landroid/content/Context;)V
    .registers 11
    .param p0, "prefs"    # Landroid/content/SharedPreferences;
    .param p1, "context"    # Landroid/content/Context;

    .line 126
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 127
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "AsyncDrawableCache"

    if-eqz v2, :cond_78

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 128
    .local v2, "stringEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 129
    .local v4, "key":Ljava/lang/String;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 131
    .local v5, "value":I
    sget-boolean v6, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v6, :cond_56

    .line 132
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "resource="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", res obj="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 133
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getImpl()Landroid/content/res/ResourcesImpl;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 132
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    :cond_56
    :try_start_56
    invoke-virtual {p1, v5}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_59
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_56 .. :try_end_59} :catch_5a

    .line 139
    goto :goto_77

    .line 137
    :catch_5a
    move-exception v6

    .line 138
    .local v6, "e":Landroid/content/res/Resources$NotFoundException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "can not found res: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", maybe dynamic res id."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    .end local v2    # "stringEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "value":I
    .end local v6    # "e":Landroid/content/res/Resources$NotFoundException;
    :goto_77
    goto :goto_c

    .line 141
    :cond_78
    sget-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v1, :cond_81

    .line 142
    const-string v1, "preloadRes, end of preloadRes"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_81
    return-void
.end method

.method private blacklist needCacheDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 7
    .param p1, "dr"    # Landroid/graphics/drawable/Drawable;

    .line 218
    const/4 v0, 0x0

    .line 221
    .local v0, "needCache":Z
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->sResolutionList:Landroid/util/ArrayMap;

    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->sResolution:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 222
    .local v1, "scaleResolution":Ljava/lang/Integer;
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v3

    mul-int/2addr v2, v3

    .line 223
    .local v2, "drResolution":I
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lt v2, v3, :cond_41

    .line 224
    sget-boolean v3, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v3, :cond_40

    .line 225
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "computeResolution, drResolution:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", scaleResolution:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AsyncDrawableCache"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :cond_40
    const/4 v0, 0x1

    .line 230
    :cond_41
    return v0
.end method

.method private blacklist storeDrawableId(ILandroid/content/Context;)V
    .registers 8
    .param p1, "origResId"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 234
    const-string v0, "AsyncDrawableCache"

    if-nez p2, :cond_21

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "storeDrawableId got the context is null, id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cannot save"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    return-void

    .line 240
    :cond_21
    invoke-direct {p0, p2}, Lcom/mediatek/res/AsyncDrawableCache;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 241
    return-void

    .line 244
    :cond_28
    const-string v1, "perf_img_scale"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 246
    .local v1, "prefs":Landroid/content/SharedPreferences;
    if-eqz v1, :cond_63

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_63

    .line 247
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 248
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 249
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 250
    sget-boolean v3, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v3, :cond_63

    .line 251
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "storeDrawableId, id:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    .end local v2    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_63
    return-void
.end method


# virtual methods
.method blacklist getCachedDrawable(Landroid/content/res/Resources;JI)Landroid/graphics/drawable/Drawable;
    .registers 10
    .param p1, "wrapper"    # Landroid/content/res/Resources;
    .param p2, "key"    # J
    .param p4, "origId"    # I

    .line 157
    invoke-direct {p0}, Lcom/mediatek/res/AsyncDrawableCache;->isEnableFeature()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 158
    return-object v1

    .line 161
    :cond_8
    const/4 v0, 0x0

    .line 162
    .local v0, "boostCache":Landroid/graphics/drawable/Drawable$ConstantState;
    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 163
    :try_start_c
    sget-object v3, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable$ConstantState;

    move-object v0, v3

    .line 164
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_c .. :try_end_1a} :catchall_22

    .line 166
    if-eqz v0, :cond_21

    .line 167
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    return-object v1

    .line 170
    :cond_21
    return-object v1

    .line 164
    :catchall_22
    move-exception v1

    :try_start_23
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v1
.end method

.method blacklist preloadRes(Landroid/content/Context;Landroid/content/res/Resources;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "res"    # Landroid/content/res/Resources;

    .line 107
    invoke-direct {p0}, Lcom/mediatek/res/AsyncDrawableCache;->isEnableFeature()Z

    move-result v0

    if-nez v0, :cond_7

    .line 108
    return-void

    .line 111
    :cond_7
    invoke-virtual {p0, p1}, Lcom/mediatek/res/AsyncDrawableCache;->skipPreload(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 112
    return-void

    .line 115
    :cond_e
    invoke-direct {p0, p1}, Lcom/mediatek/res/AsyncDrawableCache;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 116
    return-void

    .line 119
    :cond_15
    const-string v0, "perf_img_scale"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 120
    .local v0, "prefs":Landroid/content/SharedPreferences;
    if-eqz v0, :cond_38

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_29

    goto :goto_38

    .line 124
    :cond_29
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isPreloaded:Z

    .line 125
    new-instance v1, Lcom/mediatek/res/AsyncDrawableCache$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/mediatek/res/AsyncDrawableCache$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;Landroid/content/Context;)V

    invoke-static {v1}, Landroid/os/AsyncTask;->execute(Ljava/lang/Runnable;)V

    .line 146
    invoke-direct {p0}, Lcom/mediatek/res/AsyncDrawableCache;->clearCacheAfterPreload()V

    .line 147
    return-void

    .line 121
    :cond_38
    :goto_38
    return-void
.end method

.method blacklist putCacheList(JLandroid/graphics/drawable/Drawable;ILandroid/content/Context;)V
    .registers 11
    .param p1, "key"    # J
    .param p3, "dr"    # Landroid/graphics/drawable/Drawable;
    .param p4, "origResId"    # I
    .param p5, "context"    # Landroid/content/Context;

    .line 181
    invoke-direct {p0}, Lcom/mediatek/res/AsyncDrawableCache;->isEnableFeature()Z

    move-result v0

    if-nez v0, :cond_7

    .line 182
    return-void

    .line 185
    :cond_7
    invoke-virtual {p0, p5}, Lcom/mediatek/res/AsyncDrawableCache;->skipPreload(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 186
    return-void

    .line 189
    :cond_e
    invoke-virtual {p5}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    const-string v1, "system"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac

    .line 190
    invoke-virtual {p5}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_ac

    .line 194
    :cond_28
    const/4 v0, 0x0

    .line 195
    .local v0, "boostCache":Landroid/graphics/drawable/Drawable$ConstantState;
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 196
    :try_start_2c
    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable$ConstantState;

    move-object v0, v2

    .line 197
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_2c .. :try_end_3a} :catchall_a9

    .line 198
    if-nez v0, :cond_a8

    if-eqz p5, :cond_a8

    .line 199
    invoke-direct {p0, p3}, Lcom/mediatek/res/AsyncDrawableCache;->needCacheDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_a8

    .line 200
    sget-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isPreloaded:Z

    if-eqz v1, :cond_7f

    .line 201
    sget-object v1, Lcom/mediatek/res/AsyncDrawableCache;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 202
    :try_start_4b
    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_7c

    .line 204
    sget-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v1, :cond_7f

    .line 205
    const-string v1, "AsyncDrawableCache"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "putCacheList, put cache, size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/mediatek/res/AsyncDrawableCache;->sDrawableCache:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7f

    .line 203
    :catchall_7c
    move-exception v2

    :try_start_7d
    monitor-exit v1
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7c

    throw v2

    .line 209
    :cond_7f
    :goto_7f
    sget-boolean v1, Lcom/mediatek/res/AsyncDrawableCache;->isDEBUG:Z

    if-eqz v1, :cond_a5

    .line 210
    const-string v1, "AsyncDrawableCache"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "putCacheList, key:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", origResId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :cond_a5
    invoke-direct {p0, p4, p5}, Lcom/mediatek/res/AsyncDrawableCache;->storeDrawableId(ILandroid/content/Context;)V

    .line 215
    :cond_a8
    return-void

    .line 197
    :catchall_a9
    move-exception v2

    :try_start_aa
    monitor-exit v1
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_a9

    throw v2

    .line 191
    .end local v0    # "boostCache":Landroid/graphics/drawable/Drawable$ConstantState;
    :cond_ac
    :goto_ac
    return-void
.end method

.method blacklist skipPreload(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 99
    const/4 v0, 0x1

    if-nez p1, :cond_4

    .line 100
    return v0

    .line 102
    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 103
    .local v1, "pkg":Ljava/lang/String;
    if-eqz v1, :cond_14

    sget-object v2, Lcom/mediatek/res/AsyncDrawableCache;->sPreloadList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :cond_14
    :goto_14
    return v0
.end method
