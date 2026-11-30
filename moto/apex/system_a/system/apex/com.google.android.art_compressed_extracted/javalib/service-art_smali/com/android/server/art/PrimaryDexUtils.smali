.class public abstract Lcom/android/server/art/PrimaryDexUtils;
.super Ljava/lang/Object;
.source "PrimaryDexUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;,
        Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;,
        Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;
    }
.end annotation


# static fields
.field private static final SHARED_LIBRARY_LOADER_TYPE:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$4UDtgdWv5_WKkplzFPBQ6h1ys5k(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
    .registers 1

    .line 101
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->build()Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$66rfi1zk3jjtodv3rqD_fE8Y_c8(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;
    .registers 1

    .line 75
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->buildDetailed()Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BSVW4pCacNzzEnSE6fPE-BZfY8w(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z
    .registers 1

    .line 76
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->hasCode()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$LyHFPIDV77MIbXgz5hNM81orzw8(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
    .registers 1

    .line 61
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->build()Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$S3BGQsrkkEOdK3lJtD760A3jcpU(Lcom/android/server/pm/pkg/SharedLibrary;)Z
    .registers 1

    .line 302
    invoke-interface {p0}, Lcom/android/server/pm/pkg/SharedLibrary;->isNative()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$Tf4FjnGYoJuYJZ-YrcPHZ-7R8Zo(Lcom/android/server/pm/pkg/SharedLibrary;)Ljava/lang/String;
    .registers 4

    .line 304
    sget-object v0, Lcom/android/server/art/PrimaryDexUtils;->SHARED_LIBRARY_LOADER_TYPE:Ljava/lang/String;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/SharedLibrary;->getAllCodePaths()Ljava/util/List;

    move-result-object v1

    .line 306
    invoke-interface {p0}, Lcom/android/server/pm/pkg/SharedLibrary;->getDependencies()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->encodeSharedLibraries(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    .line 304
    invoke-static {v0, v1, v2, p0}, Lcom/android/server/art/PrimaryDexUtils;->encodeClassLoader(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gsrB-b4F5_yW7mLs4teYY8XXcMs(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Z
    .registers 1

    .line 62
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->hasCode()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vNyEx0kK3UBExTFCqRbIW-rW-LM(Ljava/lang/String;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Z
    .registers 2

    .line 85
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 51
    const-class v0, Ldalvik/system/PathClassLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/PrimaryDexUtils;->SHARED_LIBRARY_LOADER_TYPE:Ljava/lang/String;

    return-void
.end method

.method public static buildOutputProfile(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;IIZZ)Lcom/android/server/art/OutputProfile;
    .registers 12

    .line 326
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/art/PrimaryDexUtils;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 328
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 327
    invoke-static/range {v0 .. v5}, Lcom/android/server/art/AidlUtils;->buildOutputProfileForPrimary(Ljava/lang/String;Ljava/lang/String;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method public static buildRefProfilePathAsInput(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 317
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/art/PrimaryDexUtils;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 319
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 318
    invoke-static {p0, p1}, Lcom/android/server/art/AidlUtils;->buildProfilePathForPrimaryRefAsInput(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method private static computeClassLoaderContexts(Ljava/util/List;)V
    .registers 6

    const/4 v0, 0x0

    .line 187
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    iget-object v1, v1, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    .line 188
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    iget-object v0, v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSharedLibrariesContext:Ljava/lang/String;

    .line 189
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 190
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 191
    iget-object v4, v3, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->isHasCode()Z

    move-result v4

    if-eqz v4, :cond_35

    const/4 v4, 0x0

    .line 192
    invoke-static {v1, v2, v4, v0}, Lcom/android/server/art/PrimaryDexUtils;->encodeClassLoader(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderContext:Ljava/lang/String;

    .line 201
    :cond_35
    iget-object v3, v3, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mRelativeDexPath:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_3b
    return-void
.end method

.method private static computeClassLoaderContextsIsolated(Ljava/util/List;)V
    .registers 6

    .line 223
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 224
    iget-object v1, v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->isHasCode()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 225
    iget-object v1, v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    .line 226
    invoke-static {v0}, Lcom/android/server/art/PrimaryDexUtils;->getParentContextRecursive(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSharedLibrariesContext:Ljava/lang/String;

    const/4 v4, 0x0

    .line 225
    invoke-static {v1, v4, v2, v3}, Lcom/android/server/art/PrimaryDexUtils;->encodeClassLoader(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderContext:Ljava/lang/String;

    goto :goto_4

    :cond_28
    return-void
.end method

.method private static encodeClassLoader(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->encodeClassLoaderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1f

    .line 263
    const-string v1, ":"

    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    goto :goto_21

    :cond_1f
    const-string p1, ""

    :goto_21
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 262
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_39

    .line 266
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    :cond_39
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_53

    .line 270
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, ";"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    :cond_53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static encodeClassLoaderName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_41

    .line 281
    const-class v0, Ldalvik/system/PathClassLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    const-class v0, Ldalvik/system/DexClassLoader;

    .line 282
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_41

    .line 284
    :cond_1b
    const-class v0, Ldalvik/system/DelegateLastClassLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 285
    const-string p0, "DLC"

    return-object p0

    .line 287
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported classLoaderName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 283
    :cond_41
    :goto_41
    const-string p0, "PCL"

    return-object p0
.end method

.method private static encodeSharedLibraries(Ljava/util/List;)Ljava/lang/String;
    .registers 4

    .line 298
    invoke-static {p0}, Lcom/android/server/art/Utils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 301
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda5;-><init>()V

    .line 302
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda6;-><init>()V

    .line 303
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, "{"

    const-string v1, "}"

    .line 307
    const-string v2, "#"

    invoke-static {v2, v0, v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static findDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/function/Predicate;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
    .registers 3

    .line 99
    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfoImpl(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p0

    .line 100
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda7;-><init>()V

    .line 101
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 102
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 103
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 104
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    return-object p0
.end method

.method public static getCurProfiles(Landroid/os/UserManager;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;
    .registers 4

    const/4 v0, 0x1

    .line 335
    invoke-virtual {p0, v0}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p0

    .line 334
    invoke-static {p0, p1, p2}, Lcom/android/server/art/PrimaryDexUtils;->getCurProfiles(Ljava/util/List;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getCurProfiles(Ljava/util/List;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;
    .registers 7

    .line 341
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 342
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 343
    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    .line 344
    invoke-interface {p1, v1}, Lcom/android/server/pm/pkg/PackageState;->getStateForUser(Landroid/os/UserHandle;)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object v1

    .line 345
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 347
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/art/PrimaryDexUtils;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 346
    invoke-static {v2, v1, v3}, Lcom/android/server/art/AidlUtils;->buildProfilePathForPrimaryCur(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_37
    return-object v0
.end method

.method public static getDetailedDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;
    .registers 2

    .line 73
    invoke-static {p0, p1}, Lcom/android/server/art/PrimaryDexUtils;->getDetailedDexInfoImpl(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p0

    .line 74
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda3;-><init>()V

    .line 75
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda4;

    invoke-direct {p1}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda4;-><init>()V

    .line 76
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 77
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getDetailedDexInfoImpl(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;
    .registers 11

    .line 121
    invoke-static {p1}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfoImpl(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 123
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 124
    iget-object v3, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getClassLoaderName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    .line 125
    new-instance v3, Ljava/io/File;

    iget-object v4, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mRelativeDexPath:Ljava/lang/String;

    .line 130
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getSharedLibraryDependencies()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->encodeSharedLibraries(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSharedLibrariesContext:Ljava/lang/String;

    .line 132
    invoke-static {p1}, Lcom/android/server/art/PrimaryDexUtils;->isIsolatedSplitLoading(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result p0

    const/4 p1, 0x1

    .line 134
    :goto_33
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_e3

    .line 135
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 136
    new-instance v4, Ljava/io/File;

    iget-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_bc

    .line 142
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mRelativeDexPath:Ljava/lang/String;

    if-eqz p0, :cond_b8

    .line 143
    iget-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->isHasCode()Z

    move-result v5

    if-eqz v5, :cond_b8

    .line 144
    iget-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getClassLoaderName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    .line 146
    iget-object v5, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getDependencies()Ljava/util/List;

    move-result-object v5

    .line 147
    invoke-static {v5}, Lcom/android/server/art/Utils;->isEmpty(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_b8

    .line 150
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    .line 151
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_86
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 152
    iget-object v8, v7, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-static {v8, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_86

    .line 153
    iput-object v7, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplitDependency:Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 158
    :cond_9c
    iget-object v2, v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplitDependency:Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    if-eqz v2, :cond_a1

    goto :goto_b8

    .line 159
    :cond_a1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Split dependency not found for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b8
    :goto_b8
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_33

    .line 138
    :cond_bc
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Split APK and base APK are in different directories: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " != "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e3
    if-eqz p0, :cond_e9

    .line 167
    invoke-static {v0}, Lcom/android/server/art/PrimaryDexUtils;->computeClassLoaderContextsIsolated(Ljava/util/List;)V

    return-object v0

    .line 169
    :cond_e9
    invoke-static {v0}, Lcom/android/server/art/PrimaryDexUtils;->computeClassLoaderContexts(Ljava/util/List;)V

    return-object v0
.end method

.method public static getDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;
    .registers 2

    .line 59
    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfoImpl(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p0

    .line 60
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda1;-><init>()V

    .line 61
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda2;-><init>()V

    .line 62
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 63
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getDexInfoBySplitName(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
    .registers 3

    .line 84
    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/art/PrimaryDexUtils$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-static {p0, v0}, Lcom/android/server/art/PrimaryDexUtils;->findDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/function/Predicate;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p0

    if-eqz p0, :cond_c

    return-object p0

    .line 87
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Split \'%s\' not found"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getDexInfoImpl(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;
    .registers 4

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 111
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    .line 112
    new-instance v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    invoke-direct {v2, v1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;-><init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_22
    return-object v0
.end method

.method public static getExternalProfiles(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;
    .registers 2

    .line 360
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AidlUtils;->buildProfilePathForPrebuilt(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object v0

    .line 361
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->buildProfilePathForDm(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    .line 360
    invoke-static {v0, p0}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getParentContextRecursive(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Ljava/lang/String;
    .registers 5

    .line 238
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplitDependency:Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 242
    :cond_6
    iget-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mContextForChildren:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 243
    iget-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mRelativeDexPath:Ljava/lang/String;

    .line 244
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 245
    invoke-static {p0}, Lcom/android/server/art/PrimaryDexUtils;->getParentContextRecursive(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSharedLibrariesContext:Ljava/lang/String;

    .line 244
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/art/PrimaryDexUtils;->encodeClassLoader(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mContextForChildren:Ljava/lang/String;

    .line 247
    :cond_1e
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mContextForChildren:Ljava/lang/String;

    return-object p0
.end method

.method public static getProfileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_5

    .line 355
    const-string p0, "primary"

    return-object p0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".split"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isIsolatedSplitLoading(Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 2

    .line 311
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->isIsolatedSplitLoading()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_12

    return v0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method
