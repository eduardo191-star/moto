.class public Lcom/android/server/art/DexUseManagerLocal;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/DexUseManagerLocal$Injector;,
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;,
        Lcom/android/server/art/DexUseManagerLocal$DexUse;,
        Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;,
        Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;,
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;,
        Lcom/android/server/art/DexUseManagerLocal$DexLoader;,
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;,
        Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;,
        Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;,
        Lcom/android/server/art/DexUseManagerLocal$FindResult;,
        Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;
    }
.end annotation


# static fields
.field public static final INTERVAL_MS:J = 0x3a98L

.field public static final MAX_CLASS_LOADER_CONTEXT_LENGTH:I = 0x2710

.field public static final MAX_PATH_LENGTH:I = 0x1000

.field private static sInstance:Lcom/android/server/art/DexUseManagerLocal;

.field private static final sLock:Ljava/lang/Object;


# instance fields
.field private final mDebouncer:Lcom/android/server/art/Debouncer;

.field private mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

.field private final mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

.field private mLastCommittedRevision:I

.field private final mLock:Ljava/lang/Object;

.field private final mRecentDexFilesToPackageNames:Landroid/util/LruCache;

.field private mRevision:I

.field private mSecondaryDexLocationManager:Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;


# direct methods
.method public static synthetic $r8$lambda$0sC8xn0BdeQAeN2nroOmqVGLb-0(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;)Ljava/lang/Long;
    .registers 3

    .line 316
    iget-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mLastUsedAtMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$373bgWxb7GxhgRPA6oMc7VyMTqk(Lcom/android/server/art/DexUseManagerLocal;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/DexUseManagerLocal;->lambda$checkForAllPackages$9(Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$46cT2_NBnaP0Wh37h-9FTzWSneo(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/DexUseManagerLocal;->lambda$addSecondaryDexUse$14(Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9NrqrQHF5lnkAwOx98KSFDZc5sE(Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;)Ljava/util/stream/Stream;
    .registers 1

    .line 307
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9ctEjUBMZF1i7qaDx07GPzcVeqk(Lcom/android/server/art/DexUseManagerLocal;ZZLjava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/DexUseManagerLocal;->lambda$getSecondaryDexInfoImpl$7(ZZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ClRkSLCYrCcBFnfY_jt2ew2n7wQ(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;)Ljava/lang/String;
    .registers 1

    .line 393
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CnH00kKJZK5c0Zarvwd5xIVdY98(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;
    .registers 2

    .line 858
    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    return-object p0
.end method

.method public static synthetic $r8$lambda$EtR-sS-9pasX2rS1WgKCuHmJwRk(Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;
    .registers 2

    .line 666
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method public static synthetic $r8$lambda$F8BBpBjjEhd5Yd2UKCmXl-jOxPE(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;)Lcom/android/server/art/model/DexContainerFileUseInfo;
    .registers 4

    .line 216
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->userHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 217
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->loaders()Ljava/util/Set;

    move-result-object p0

    .line 218
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda24;

    invoke-direct {v2}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda24;-><init>()V

    .line 219
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 220
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 216
    invoke-static {v0, v1, p0}, Lcom/android/server/art/model/DexContainerFileUseInfo;->create(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;)Lcom/android/server/art/model/DexContainerFileUseInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Kvek7jwXTjVHPJzufTCh89fyM8Y(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;)Ljava/lang/String;
    .registers 1

    .line 369
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$O_Krq9bFkk0tAipME7NtvNWXovA(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;
    .registers 2

    .line 699
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method public static synthetic $r8$lambda$Pplnnzt2II1du99BQw8e2EzpCYQ(Lcom/android/server/art/DexUseManagerLocal;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->save()V

    return-void
.end method

.method public static synthetic $r8$lambda$SWcga_vNYfFysGO7MqZY9vfAjSk(Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;
    .registers 2

    .line 857
    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    return-object p0
.end method

.method public static synthetic $r8$lambda$UwrH32Y5slVq53L_I_Vyc7kvpk8(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;
    .registers 2

    .line 669
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method public static synthetic $r8$lambda$a9_iPperMFFCS66BBR6rQaIknI8(Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;
    .registers 2

    .line 664
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method public static synthetic $r8$lambda$cJZ6YPcnyh3qPPeOWhHWbTQmx8Q(Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;
    .registers 2

    .line 682
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method public static synthetic $r8$lambda$fBgPjp_lRet9bT1LN5IjuAkJvSc(Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Z
    .registers 2

    .line 779
    invoke-static {p1, p0}, Lcom/android/server/art/DexUseManagerLocal;->isLoaderOtherApp(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$gBPsLBZRty2iX1CUfWLzYqMoEC4(Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;)Ljava/lang/Long;
    .registers 3

    .line 308
    iget-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->mLastUsedAtMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gyG6uaacB1-JqduLY17PFXmOJlU(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;)Ljava/util/stream/Stream;
    .registers 1

    .line 315
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ntV2FJBj9swPknRFHhsxq4kc2Nc(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;)Ljava/lang/String;
    .registers 1

    .line 859
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$uK9_F1zXfwVtl8w6PC3Xqq7Ju7U(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 1

    .line 219
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msave(Lcom/android/server/art/DexUseManagerLocal;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->save()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 127
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/art/DexUseManagerLocal;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 180
    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/art/DexUseManagerLocal$Injector;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/DexUseManagerLocal;-><init>(Lcom/android/server/art/DexUseManagerLocal$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/DexUseManagerLocal$Injector;)V
    .registers 6

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    .line 144
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 146
    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    .line 147
    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLastCommittedRevision:I

    .line 148
    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mSecondaryDexLocationManager:Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;

    .line 186
    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    .line 187
    new-instance v0, Lcom/android/server/art/Debouncer;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/art/DexUseManagerLocal$Injector;)V

    const-wide/16 v2, 0x3a98

    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/art/Debouncer;-><init>(JLjava/util/function/Supplier;)V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDebouncer:Lcom/android/server/art/Debouncer;

    .line 188
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->load()V

    return-void
.end method

.method private addPrimaryDexUse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJ)V
    .registers 10

    .line 661
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 662
    :try_start_3
    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object v1, v1, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    new-instance v2, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda5;-><init>()V

    .line 664
    invoke-interface {v1, p1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda6;-><init>()V

    .line 666
    invoke-interface {p1, p2, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    .line 668
    invoke-static {p3, p4}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    move-result-object p2

    new-instance p3, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda7;

    invoke-direct {p3}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda7;-><init>()V

    .line 667
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;

    .line 670
    iput-wide p5, p1, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->mLastUsedAtMs:J

    .line 671
    iget p1, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    .line 672
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_3d

    .line 673
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->maybeSaveAsync()V

    return-void

    :catchall_3d
    move-exception p0

    .line 672
    :try_start_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p0
.end method

.method private addSecondaryDexUse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)V
    .registers 12

    .line 679
    invoke-static {p3, p4}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    move-result-object p3

    .line 680
    iget-object p4, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter p4

    .line 681
    :try_start_7
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object v0, v0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    .line 683
    iget-object v1, v0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    new-instance v2, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;)V

    .line 684
    invoke-interface {v1, p2, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    if-nez p1, :cond_29

    .line 694
    monitor-exit p4

    return-void

    :catchall_27
    move-exception p0

    goto :goto_4f

    .line 696
    :cond_29
    iget-object p2, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p2

    iput-object p2, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mUserHandle:Landroid/os/UserHandle;

    .line 697
    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    new-instance p2, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda16;

    invoke-direct {p2}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda16;-><init>()V

    .line 698
    invoke-interface {p1, p3, p2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    .line 700
    iput-object p5, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    .line 701
    iput-object p6, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    .line 702
    iput-wide p7, p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mLastUsedAtMs:J

    .line 703
    iget p1, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    .line 704
    monitor-exit p4
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_27

    .line 705
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->maybeSaveAsync()V

    return-void

    .line 704
    :goto_4f
    :try_start_4f
    monitor-exit p4
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_27

    throw p0
.end method

.method private checkForAllPackages(Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 8

    .line 504
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    .line 505
    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v0

    .line 506
    :try_start_a
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v1

    .line 507
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 509
    new-instance v3, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v2, v1, p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/art/DexUseManagerLocal;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V

    .line 528
    iget-object v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    invoke-virtual {v4, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_30

    .line 530
    invoke-interface {v3, v4}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/DexUseManagerLocal$FindResult;
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_2e

    if-eqz v4, :cond_30

    .line 561
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    return-object v4

    :catchall_2e
    move-exception p0

    goto :goto_94

    .line 536
    :cond_30
    :try_start_30
    iget-object v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    .line 537
    invoke-virtual {v4}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v4

    check-cast v4, Ljava/util/SequencedMap;

    .line 541
    invoke-interface {v4}, Ljava/util/SequencedMap;->sequencedValues()Ljava/util/SequencedCollection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/SequencedCollection;->reversed()Ljava/util/SequencedCollection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/SequencedCollection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_44
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 542
    invoke-interface {v3, v5}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/DexUseManagerLocal$FindResult;
    :try_end_56
    .catchall {:try_start_30 .. :try_end_56} :catchall_2e

    if-eqz v5, :cond_44

    .line 561
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    return-object v5

    .line 550
    :cond_5c
    :try_start_5c
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_64
    :goto_64
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageState;

    .line 551
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    goto :goto_64

    :cond_7b
    const/4 v4, 0x0

    .line 555
    invoke-direct {p0, v3, p1, v4}, Lcom/android/server/art/DexUseManagerLocal;->checkForPackage(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object v4

    if-eqz v4, :cond_64

    .line 557
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8b
    .catchall {:try_start_5c .. :try_end_8b} :catchall_2e

    .line 561
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    return-object v4

    :cond_8f
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    const/4 p0, 0x0

    return-object p0

    :goto_94
    if-eqz v0, :cond_9e

    .line 504
    :try_start_96
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_9a

    goto :goto_9e

    :catchall_9a
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9e
    :goto_9e
    throw p0
.end method

.method private checkForPackage(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 6

    .line 569
    invoke-static {p1, p2}, Lcom/android/server/art/DexUseManagerLocal;->isOwningPackageForPrimaryDex(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 570
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;

    const/4 p2, 0x1

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1, v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0

    :cond_12
    if-eqz p3, :cond_1f

    .line 574
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getSharedLibraryDependencies()Ljava/util/List;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/android/server/art/DexUseManagerLocal;->checkForSharedLibraries(Ljava/util/List;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p3

    if-eqz p3, :cond_1f

    return-object p3

    .line 579
    :cond_1f
    iget-object p3, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter p3

    .line 580
    :try_start_22
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/DexUseManagerLocal;->isOwningPackageForSecondaryDexLocked(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 581
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1, v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    monitor-exit p3

    return-object p0

    :catchall_34
    move-exception p0

    goto :goto_4b

    .line 583
    :cond_36
    monitor-exit p3
    :try_end_37
    .catchall {:try_start_22 .. :try_end_37} :catchall_34

    .line 584
    invoke-direct {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->getPackageCodeDir(Lcom/android/server/pm/pkg/PackageState;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4a

    .line 585
    invoke-static {p2, p0}, Lcom/android/server/art/Utils;->pathStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 587
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;

    const/4 p1, 0x0

    invoke-direct {p0, p1, v1, v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0

    :cond_4a
    return-object v1

    .line 583
    :goto_4b
    :try_start_4b
    monitor-exit p3
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_34

    throw p0
.end method

.method private static checkForSharedLibraries(Ljava/util/List;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 5

    .line 623
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/pkg/SharedLibrary;

    .line 624
    invoke-interface {v0}, Lcom/android/server/pm/pkg/SharedLibrary;->isNative()Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_4

    .line 627
    :cond_18
    invoke-interface {v0}, Lcom/android/server/pm/pkg/SharedLibrary;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 628
    invoke-interface {v0}, Lcom/android/server/pm/pkg/SharedLibrary;->getType()I

    move-result p0

    if-nez p0, :cond_2f

    .line 631
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;

    const/4 p1, 0x0

    invoke-direct {p0, p1, v1, v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0

    .line 633
    :cond_2f
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;

    const/4 p1, 0x1

    invoke-interface {v0}, Lcom/android/server/pm/pkg/SharedLibrary;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0

    .line 635
    :cond_3a
    invoke-interface {v0}, Lcom/android/server/pm/pkg/SharedLibrary;->getDependencies()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/art/DexUseManagerLocal;->checkForSharedLibraries(Ljava/util/List;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    :cond_45
    return-object v1
.end method

.method private cleanupPrimaryDexUsesLocked(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V
    .registers 13

    .line 925
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 926
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 927
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/lang/String;

    .line 928
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    .line 930
    invoke-interface {p3, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    goto :goto_8

    .line 936
    :cond_28
    invoke-interface {p3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_3e

    .line 940
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 941
    iget v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_8

    .line 945
    :cond_3e
    iget-object v3, v0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    move-object v2, p0

    move-object v4, p2

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/art/DexUseManagerLocal;->cleanupRecordsLocked(Ljava/util/Map;Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V

    .line 948
    iget-object p0, v0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_57

    .line 949
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 950
    iget p0, v2, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v2, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    :cond_57
    move-object p0, v2

    move-object p2, v4

    move-object p4, v6

    goto :goto_8

    :cond_5b
    return-void
.end method

.method private cleanupRecordsLocked(Ljava/util/Map;Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 995
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 996
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 997
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    .line 999
    invoke-virtual {v1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 1001
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 1002
    iget v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_8

    :cond_2e
    const/4 v2, 0x2

    if-ne p3, v2, :cond_41

    .line 1007
    invoke-static {v1, p4}, Lcom/android/server/art/DexUseManagerLocal;->isLoaderOtherApp(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 1010
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 1011
    iget v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_8

    .line 1015
    :cond_41
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    if-eqz v1, :cond_8

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    .line 1016
    iget-object v1, v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    const-string v2, "=UnsupportedClassLoaderContext="

    if-eq v1, v2, :cond_8

    .line 1017
    invoke-direct {p0, p5, v1}, Lcom/android/server/art/DexUseManagerLocal;->hasAllClcDexFiles(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 1018
    iput-object v2, v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    goto :goto_8

    :cond_5a
    return-void
.end method

.method private cleanupSecondaryDexUsesLocked(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V
    .registers 13

    .line 961
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 962
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 963
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/lang/String;

    .line 964
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    .line 966
    invoke-interface {p3, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    goto :goto_8

    .line 972
    :cond_28
    invoke-interface {p3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_3e

    .line 976
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 977
    iget v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_8

    .line 981
    :cond_3e
    iget-object v3, v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    move-object v2, p0

    move-object v4, p2

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/art/DexUseManagerLocal;->cleanupRecordsLocked(Ljava/util/Map;Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V

    .line 984
    iget-object p0, v0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_57

    .line 985
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 986
    iget p0, v2, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v2, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    :cond_57
    move-object p0, v2

    move-object p2, v4

    move-object p4, v6

    goto :goto_8

    :cond_5b
    return-void
.end method

.method public static createInstance(Landroid/content/Context;)Lcom/android/server/art/DexUseManagerLocal;
    .registers 3

    .line 170
    sget-object v0, Lcom/android/server/art/DexUseManagerLocal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 171
    :try_start_3
    sget-object v1, Lcom/android/server/art/DexUseManagerLocal;->sInstance:Lcom/android/server/art/DexUseManagerLocal;

    if-nez v1, :cond_12

    .line 174
    new-instance v1, Lcom/android/server/art/DexUseManagerLocal;

    invoke-direct {v1, p0}, Lcom/android/server/art/DexUseManagerLocal;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/server/art/DexUseManagerLocal;->sInstance:Lcom/android/server/art/DexUseManagerLocal;

    .line 175
    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception p0

    goto :goto_1a

    .line 172
    :cond_12
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "DexUseManagerLocal is already created"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 176
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_10

    throw p0
.end method

.method private findOwningPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 5

    .line 470
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p2

    const/4 v0, 0x1

    .line 472
    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/art/DexUseManagerLocal;->checkForPackage(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p2

    if-eqz p2, :cond_c

    return-object p2

    .line 478
    :cond_c
    invoke-direct {p0, p3}, Lcom/android/server/art/DexUseManagerLocal;->checkForAllPackages(Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 479
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$FindResult;->type()I

    move-result p2

    if-eqz p2, :cond_23

    .line 480
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p1

    if-eqz p1, :cond_23

    return-object p0

    :cond_23
    const/4 p0, 0x0

    return-object p0
.end method

.method private getDexFileVisibility(Ljava/lang/String;)I
    .registers 4

    .line 832
    :try_start_0
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->getDexFileVisibility(Ljava/lang/String;)I

    move-result p0
    :try_end_a
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_a} :catch_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p0

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to get visibility of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getPackageCodeDir(Lcom/android/server/pm/pkg/PackageState;)Ljava/lang/String;
    .registers 5

    .line 645
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return-object p1

    .line 649
    :cond_8
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    .line 650
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_13

    return-object p1

    :cond_13
    const/4 p1, 0x0

    .line 653
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 654
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_29

    move v2, v1

    goto :goto_2a

    :cond_29
    move v2, p1

    .line 655
    :goto_2a
    invoke-static {v2}, Lcom/android/server/art/Utils;->check(Z)V

    add-int/2addr v0, v1

    .line 656
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSecondaryDexInfoImpl(Ljava/lang/String;ZZZ)Ljava/util/List;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 335
    iget-object v3, v0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 336
    :try_start_9
    iget-object v4, v0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object v4, v4, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    .line 337
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    if-nez v4, :cond_1c

    .line 339
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v3

    return-object v0

    :catchall_19
    move-exception v0

    goto/16 :goto_f4

    .line 341
    :cond_1c
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 342
    iget-object v4, v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ee

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 343
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .line 344
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    const/4 v7, 0x1

    if-eqz v2, :cond_4d

    .line 347
    invoke-direct {v0, v8}, Lcom/android/server/art/DexUseManagerLocal;->getDexFileVisibility(Ljava/lang/String;)I

    move-result v9

    move v14, v9

    goto :goto_4e

    :cond_4d
    move v14, v7

    :goto_4e
    if-nez v14, :cond_53

    if-eqz p3, :cond_53

    goto :goto_2b

    :cond_53
    const/4 v9, 0x0

    if-eq v14, v7, :cond_6f

    if-nez p3, :cond_59

    goto :goto_6f

    .line 359
    :cond_59
    invoke-static {v1, v9}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    move-result-object v10

    .line 360
    iget-object v11, v6, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {v11, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    if-eqz v11, :cond_6c

    .line 361
    invoke-static {v10, v11}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v10

    goto :goto_71

    :cond_6c
    sget-object v10, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    goto :goto_71

    .line 356
    :cond_6f
    :goto_6f
    iget-object v10, v6, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mRecordByLoader:Ljava/util/Map;

    .line 363
    :goto_71
    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_78

    goto :goto_2b

    .line 367
    :cond_78
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v11

    .line 368
    invoke-interface {v11}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v11

    new-instance v12, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda8;

    invoke-direct {v12}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda8;-><init>()V

    .line 369
    invoke-interface {v11, v12}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v11

    new-instance v12, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;

    move/from16 v15, p4

    invoke-direct {v12, v0, v2, v15, v8}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/art/DexUseManagerLocal;ZZLjava/lang/String;)V

    .line 370
    invoke-interface {v11, v12}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v11

    .line 375
    invoke-interface {v11}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object v11

    .line 376
    invoke-interface {v11}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v11

    .line 378
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-nez v12, :cond_a5

    .line 379
    const-string v7, "=UnsupportedClassLoaderContext="

    goto :goto_b4

    .line 380
    :cond_a5
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-ne v12, v7, :cond_b2

    .line 381
    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_b4

    .line 385
    :cond_b2
    const-string v7, "=VaryingClassLoaderContexts="

    .line 391
    :goto_b4
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    .line 392
    invoke-interface {v9}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v9

    new-instance v11, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda10;

    invoke-direct {v11}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda10;-><init>()V

    .line 393
    invoke-interface {v9, v11}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v9

    .line 394
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ljava/util/Set;

    .line 395
    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v12

    .line 396
    iget-object v9, v6, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;->mUserHandle:Landroid/os/UserHandle;

    .line 397
    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v6, v9

    check-cast v6, Landroid/os/UserHandle;

    .line 398
    invoke-static {v12, v1}, Lcom/android/server/art/DexUseManagerLocal;->isUsedByOtherApps(Ljava/util/Set;Ljava/lang/String;)Z

    move-result v13

    move-object v10, v7

    .line 396
    invoke-static/range {v8 .. v14}, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;->create(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;ZI)Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2b

    .line 400
    :cond_ee
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    monitor-exit v3

    return-object v0

    .line 401
    :goto_f4
    monitor-exit v3
    :try_end_f5
    .catchall {:try_start_9 .. :try_end_f5} :catchall_19

    throw v0
.end method

.method private hasAllClcDexFiles(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 841
    :try_start_0
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/art/IArtd;->hasAllClcDexFiles(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_a} :catch_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p0

    .line 843
    const-string v0, "Failed to check dex file existence of CLC \'%s\' for \'%s"

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->formatted([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static isLoaderOtherApp(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Ljava/lang/String;)Z
    .registers 3

    .line 794
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->isolatedProcess()Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private static isOwningPackageForPrimaryDex(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z
    .registers 5

    .line 594
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 598
    :cond_8
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    move v1, v0

    .line 599
    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 600
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_28
    return v0
.end method

.method private isOwningPackageForSecondaryDexLocked(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z
    .registers 5

    .line 610
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 611
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mSecondaryDexLocationManager:Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;->getLocations(Lcom/android/server/pm/pkg/PackageState;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    move v0, p1

    .line 612
    :goto_e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 613
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/android/server/art/Utils;->pathStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_25
    return p1
.end method

.method private static isUsedByOtherApps(Ljava/util/Set;Ljava/lang/String;)Z
    .registers 3

    .line 779
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$addSecondaryDexUse$14(Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;
    .registers 4

    .line 685
    iget-object p1, p1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    .line 686
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getMaxSecondaryDexFilesPerOwner()I

    move-result p0

    const/4 p3, 0x0

    if-lt p1, p0, :cond_24

    .line 687
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Not recording too many secondary dex use entries for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;)V

    return-object p3

    .line 691
    :cond_24
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    invoke-direct {p0, p3}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    return-object p0
.end method

.method private synthetic lambda$checkForAllPackages$9(Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;
    .registers 7

    .line 510
    invoke-interface {p1, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 513
    :cond_8
    invoke-interface {p1, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 514
    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/pm/pkg/PackageState;

    if-nez p1, :cond_19

    .line 516
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    invoke-virtual {p0, p3}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_19
    const/4 p2, 0x1

    .line 520
    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/art/DexUseManagerLocal;->checkForPackage(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p1

    if-eqz p1, :cond_26

    .line 522
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mRecentDexFilesToPackageNames:Landroid/util/LruCache;

    invoke-virtual {p0, p3, p4}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_26
    return-object v1
.end method

.method private synthetic lambda$getSecondaryDexInfoImpl$7(ZZLjava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 371
    const-string v0, "=UnsupportedClassLoaderContext="

    invoke-virtual {p4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    if-eqz p1, :cond_12

    if-eqz p2, :cond_12

    .line 374
    invoke-direct {p0, p3, p4}, Lcom/android/server/art/DexUseManagerLocal;->hasAllClcDexFiles(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    :cond_12
    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private load()V
    .registers 5

    const/4 v0, 0x0

    .line 759
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_c} :catch_20

    .line 760
    :try_start_c
    invoke-static {v1}, Lcom/android/server/art/proto/DexUseProto;->parseFrom(Ljava/io/InputStream;)Lcom/android/server/art/proto/DexUseProto;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_16

    .line 761
    :try_start_10
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_14

    goto :goto_27

    :catch_14
    move-exception v1

    goto :goto_22

    :catchall_16
    move-exception v2

    .line 759
    :try_start_17
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception v1

    :try_start_1c
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v2
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_20} :catch_20

    :catch_20
    move-exception v1

    move-object v2, v0

    .line 763
    :goto_22
    const-string v3, "Failed to load dex use data"

    invoke-static {v3, v1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 765
    :goto_27
    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 766
    :try_start_2a
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    if-nez v3, :cond_49

    .line 769
    new-instance v3, Lcom/android/server/art/DexUseManagerLocal$DexUse;

    invoke-direct {v3, v0}, Lcom/android/server/art/DexUseManagerLocal$DexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    iput-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    if-eqz v2, :cond_47

    .line 771
    new-instance p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda22;

    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda22;-><init>()V

    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda23;-><init>()V

    invoke-virtual {v3, v2, p0, v0}, Lcom/android/server/art/DexUseManagerLocal$DexUse;->fromProto(Lcom/android/server/art/proto/DexUseProto;Ljava/util/function/Function;Ljava/util/function/BiFunction;)V

    goto :goto_47

    :catchall_45
    move-exception p0

    goto :goto_51

    .line 774
    :cond_47
    :goto_47
    monitor-exit v1

    return-void

    .line 767
    :cond_49
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Load has already been attempted"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 774
    :goto_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_2a .. :try_end_52} :catchall_45

    throw p0
.end method

.method private maybeSaveAsync()V
    .registers 3

    .line 752
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->isPreReboot()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 753
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDebouncer:Lcom/android/server/art/Debouncer;

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/DexUseManagerLocal;)V

    invoke-virtual {v0, v1}, Lcom/android/server/art/Debouncer;->maybeRunAsync(Ljava/lang/Runnable;)V

    return-void
.end method

.method private save()V
    .registers 10

    .line 718
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->isPreReboot()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 719
    invoke-static {}, Lcom/android/server/art/proto/DexUseProto;->newBuilder()Lcom/android/server/art/proto/DexUseProto$Builder;

    move-result-object v0

    .line 721
    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 722
    :try_start_12
    iget v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    iget v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mLastCommittedRevision:I

    if-gt v3, v4, :cond_1d

    .line 723
    monitor-exit v2

    return-void

    :catchall_1a
    move-exception p0

    goto/16 :goto_97

    .line 725
    :cond_1d
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    invoke-virtual {v3, v0}, Lcom/android/server/art/DexUseManagerLocal$DexUse;->toProto(Lcom/android/server/art/proto/DexUseProto$Builder;)V

    .line 726
    iget v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    .line 727
    monitor-exit v2
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_1a

    .line 728
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v4}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getFilename()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 731
    :try_start_31
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v5, v4, v6}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 732
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_46} :catch_7e
    .catchall {:try_start_31 .. :try_end_46} :catchall_7c

    .line 733
    :try_start_46
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/DexUseProto;

    invoke-virtual {v0, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->writeTo(Ljava/io/OutputStream;)V
    :try_end_4f
    .catchall {:try_start_46 .. :try_end_4f} :catchall_80

    .line 734
    :try_start_4f
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 735
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_55} :catch_7e
    .catchall {:try_start_4f .. :try_end_55} :catchall_7c

    .line 738
    :try_start_55
    iget v5, p0, Lcom/android/server/art/DexUseManagerLocal;->mLastCommittedRevision:I

    if-le v3, v5, :cond_75

    .line 739
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/nio/file/CopyOption;

    sget-object v7, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    sget-object v7, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v7, v6, v1

    invoke-static {v5, v2, v6}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 741
    iput v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mLastCommittedRevision:I

    goto :goto_75

    :catchall_73
    move-exception p0

    goto :goto_7a

    .line 743
    :cond_75
    :goto_75
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_55 .. :try_end_76} :catchall_73

    .line 747
    invoke-static {v4}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    return-void

    .line 743
    :goto_7a
    :try_start_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_73

    :try_start_7b
    throw p0
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_7c} :catch_7e
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7c

    :catchall_7c
    move-exception p0

    goto :goto_93

    :catch_7e
    move-exception p0

    goto :goto_8a

    :catchall_80
    move-exception p0

    .line 732
    :try_start_81
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    goto :goto_89

    :catchall_85
    move-exception v0

    :try_start_86
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_89
    throw p0
    :try_end_8a
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_8a} :catch_7e
    .catchall {:try_start_86 .. :try_end_8a} :catchall_7c

    .line 745
    :goto_8a
    :try_start_8a
    const-string v0, "Failed to save dex use data"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8f
    .catchall {:try_start_8a .. :try_end_8f} :catchall_7c

    .line 747
    invoke-static {v4}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    return-void

    :goto_93
    invoke-static {v4}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    .line 748
    throw p0

    .line 727
    :goto_97
    :try_start_97
    monitor-exit v2
    :try_end_98
    .catchall {:try_start_97 .. :try_end_98} :catchall_1a

    throw p0
.end method

.method private validateInputs(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5

    .line 800
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_66

    .line 804
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_65

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 805
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 806
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 807
    invoke-static {p2}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 808
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x1000

    if-gt p3, v0, :cond_5d

    .line 812
    invoke-static {p2}, Lcom/android/server/art/ArtJni;->validateDexPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_57

    .line 816
    invoke-static {p1}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 817
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x2710

    if-gt p3, v0, :cond_4f

    .line 821
    invoke-static {p2, p1}, Lcom/android/server/art/ArtJni;->validateClassLoaderContext(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_49

    goto :goto_e

    .line 823
    :cond_49
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 818
    :cond_4f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Class loader context too long - exceeds 10000 chars"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 814
    :cond_57
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 809
    :cond_5d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Dex path too long - exceeds 4096 chars"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_65
    return-void

    .line 801
    :cond_66
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Nothing to record"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public cleanup()V
    .registers 9

    const/4 v0, 0x0

    .line 877
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 870
    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getAllPackageNames()Ljava/util/Set;

    move-result-object v1

    .line 871
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 874
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 875
    :try_start_13
    iget-object v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object v4, v4, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_62

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    .line 876
    iget-object v6, v5, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_35
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_48

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 877
    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    :catchall_45
    move-exception p0

    goto/16 :goto_ed

    .line 879
    :cond_48
    iget-object v5, v5, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_52
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 880
    invoke-interface {v2, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    .line 883
    :cond_62
    monitor-exit v3
    :try_end_63
    .catchall {:try_start_13 .. :try_end_63} :catchall_45

    .line 885
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 886
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/android/server/art/DexUseManagerLocal;->getDexFileVisibility(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6b

    .line 889
    :cond_89
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 890
    :try_start_8c
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object v3, v3, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 891
    :cond_98
    :goto_98
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e6

    .line 892
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 893
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 894
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    .line 896
    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c2

    .line 898
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 899
    iget v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_98

    :catchall_c0
    move-exception p0

    goto :goto_eb

    .line 903
    :cond_c2
    iget-object v6, v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    invoke-direct {p0, v6, v1, v2, v5}, Lcom/android/server/art/DexUseManagerLocal;->cleanupPrimaryDexUsesLocked(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V

    .line 906
    iget-object v6, v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    invoke-direct {p0, v6, v1, v2, v5}, Lcom/android/server/art/DexUseManagerLocal;->cleanupSecondaryDexUsesLocked(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V

    .line 909
    iget-object v5, v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_98

    iget-object v4, v4, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    .line 910
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_98

    .line 911
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 912
    iget v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/android/server/art/DexUseManagerLocal;->mRevision:I

    goto :goto_98

    .line 915
    :cond_e6
    monitor-exit v0
    :try_end_e7
    .catchall {:try_start_8c .. :try_end_e7} :catchall_c0

    .line 917
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal;->maybeSaveAsync()V

    return-void

    .line 915
    :goto_eb
    :try_start_eb
    monitor-exit v0
    :try_end_ec
    .catchall {:try_start_eb .. :try_end_ec} :catchall_c0

    throw p0

    .line 883
    :goto_ed
    :try_start_ed
    monitor-exit v3
    :try_end_ee
    .catchall {:try_start_ed .. :try_end_ee} :catchall_45

    throw p0
.end method

.method public dump()Ljava/lang/String;
    .registers 3

    .line 710
    invoke-static {}, Lcom/android/server/art/proto/DexUseProto;->newBuilder()Lcom/android/server/art/proto/DexUseProto$Builder;

    move-result-object v0

    .line 711
    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 712
    :try_start_7
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    invoke-virtual {p0, v0}, Lcom/android/server/art/DexUseManagerLocal$DexUse;->toProto(Lcom/android/server/art/proto/DexUseProto$Builder;)V

    .line 713
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_18

    .line 714
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/DexUseProto;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_18
    move-exception p0

    .line 713
    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public getCheckedSecondaryDexInfo(Ljava/lang/String;ZZ)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZ)",
            "Ljava/util/List<",
            "Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 287
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/art/DexUseManagerLocal;->getSecondaryDexInfoImpl(Ljava/lang/String;ZZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getPackageLastUsedAtMillis(Ljava/lang/String;)J
    .registers 6

    const-wide/16 v0, 0x0

    .line 310
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 297
    iget-object v3, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 298
    :try_start_9
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    .line 299
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    if-nez p0, :cond_19

    .line 301
    monitor-exit v3

    return-wide v0

    :catchall_17
    move-exception p0

    goto :goto_7d

    .line 303
    :cond_19
    iget-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    .line 304
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    .line 305
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda17;-><init>()V

    .line 306
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda18;-><init>()V

    .line 308
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;-><init>()V

    .line 309
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p1

    .line 310
    invoke-virtual {p1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 311
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mSecondaryDexUseByDexFile:Ljava/util/Map;

    .line 312
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    .line 313
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda20;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda20;-><init>()V

    .line 314
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda21;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda21;-><init>()V

    .line 316
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;-><init>()V

    .line 317
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    .line 318
    invoke-virtual {p0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    .line 319
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    monitor-exit v3

    return-wide p0

    .line 320
    :goto_7d
    monitor-exit v3
    :try_end_7e
    .catchall {:try_start_9 .. :try_end_7e} :catchall_17

    throw p0
.end method

.method public getPrimaryDexLoaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/android/server/art/DexUseManagerLocal$DexLoader;",
            ">;"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 233
    :try_start_3
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    .line 234
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    if-nez p0, :cond_15

    .line 236
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_2f

    .line 238
    :cond_15
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->mPrimaryDexUseByDexFile:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;

    if-nez p0, :cond_23

    .line 240
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    monitor-exit v0

    return-object p0

    .line 242
    :cond_23
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUse;->mRecordByLoader:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 243
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_13

    throw p0
.end method

.method public getSecondaryClassLoaderContext(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 5

    .line 854
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 855
    :try_start_3
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal;->mDexUse:Lcom/android/server/art/DexUseManagerLocal$DexUse;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    .line 856
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda11;

    invoke-direct {p1, p2}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 857
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda12;

    invoke-direct {p1, p3}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)V

    .line 858
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda13;-><init>()V

    .line 859
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 860
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    :catchall_35
    move-exception p0

    .line 861
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_35

    throw p0
.end method

.method public getSecondaryDexContainerFileUseInfo(Ljava/lang/String;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexContainerFileUseInfo;",
            ">;"
        }
    .end annotation

    .line 213
    invoke-virtual {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->getSecondaryDexInfo(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 214
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda2;-><init>()V

    .line 215
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 221
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSecondaryDexInfo(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "+",
            "Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 267
    invoke-direct {p0, p1, v0, v0, v0}, Lcom/android/server/art/DexUseManagerLocal;->getSecondaryDexInfoImpl(Ljava/lang/String;ZZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public isPrimaryDexUsedByOtherApps(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 253
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/DexUseManagerLocal;->getPrimaryDexLoaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->isUsedByOtherApps(Ljava/util/Set;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public notifyDexContainersLoaded(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/Map;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 427
    const-string v0, "android"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_7f

    .line 431
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/DexUseManagerLocal;->validateInputs(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/Map;)V

    .line 435
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/DexUseManagerLocal$Injector;->isIsolatedUid(I)Z

    move-result v6

    .line 436
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getCurrentTimeMillis()J

    move-result-wide v7

    .line 438
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_25
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 439
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 440
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 441
    invoke-direct {p0, p1, p2, v4}, Lcom/android/server/art/DexUseManagerLocal;->findOwningPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object v1

    if-nez v1, :cond_4c

    goto :goto_25

    .line 446
    :cond_4c
    invoke-virtual {v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;->type()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_73

    const/4 v3, 0x2

    if-eq v2, v3, :cond_59

    move-object v2, p0

    move-object v5, p2

    goto :goto_7c

    .line 453
    :cond_59
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v2

    .line 455
    invoke-static {v2}, Lcom/android/server/art/Utils;->getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;

    move-result-object v2

    .line 456
    invoke-virtual {v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName()Ljava/lang/String;

    move-result-object v3

    .line 457
    invoke-virtual {v2}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v1

    move-object v2, p0

    move-object v5, p2

    move-wide v9, v7

    move-object v7, v0

    move-object v8, v1

    .line 456
    invoke-direct/range {v2 .. v10}, Lcom/android/server/art/DexUseManagerLocal;->addSecondaryDexUse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)V

    move-wide v7, v9

    goto :goto_7c

    :cond_73
    move-object v2, p0

    move-object v5, p2

    .line 448
    invoke-virtual {v1}, Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct/range {v2 .. v8}, Lcom/android/server/art/DexUseManagerLocal;->addPrimaryDexUse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJ)V

    :goto_7c
    move-object p0, v2

    move-object p2, v5

    goto :goto_25

    :cond_7f
    :goto_7f
    return-void
.end method

.method public systemReady()V
    .registers 4

    .line 193
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->isPreReboot()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 194
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal;->systemReady()V

    .line 197
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal;->mInjector:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$1;

    invoke-direct {v1, p0}, Lcom/android/server/art/DexUseManagerLocal$1;-><init>(Lcom/android/server/art/DexUseManagerLocal;)V

    new-instance p0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.ACTION_SHUTDOWN"

    invoke-direct {p0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method
