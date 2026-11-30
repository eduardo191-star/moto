.class public Lcom/android/server/art/ArtFileManager;
.super Ljava/lang/Object;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtFileManager$Injector;,
        Lcom/android/server/art/ArtFileManager$Options;,
        Lcom/android/server/art/ArtFileManager$WritableArtifactLists;,
        Lcom/android/server/art/ArtFileManager$UsableArtifactLists;,
        Lcom/android/server/art/ArtFileManager$ProfileLists;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/ArtFileManager$Injector;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 63
    new-instance v0, Lcom/android/server/art/ArtFileManager$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/art/ArtFileManager$Injector;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/ArtFileManager;-><init>(Lcom/android/server/art/ArtFileManager$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/ArtFileManager$Injector;)V
    .registers 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    return-void
.end method

.method private getSecondaryDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;
    .registers 4

    .line 253
    invoke-virtual {p2}, Lcom/android/server/art/ArtFileManager$Options;->excludeForObsoleteDexesAndLoaders()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p2}, Lcom/android/server/art/ArtFileManager$Options;->excludeObsoleteClcs()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1c

    .line 257
    :cond_d
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->getSecondaryDexInfo(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 254
    :cond_1c
    :goto_1c
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-virtual {p2}, Lcom/android/server/art/ArtFileManager$Options;->excludeForObsoleteDexesAndLoaders()Z

    move-result v0

    .line 256
    invoke-virtual {p2}, Lcom/android/server/art/ArtFileManager$Options;->excludeObsoleteClcs()Z

    move-result p2

    .line 254
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/art/DexUseManagerLocal;->getCheckedSecondaryDexInfo(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getDexAndAbis(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;
    .registers 9

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-virtual {p4}, Lcom/android/server/art/ArtFileManager$Options;->forPrimaryDex()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 77
    invoke-static {p2, p3}, Lcom/android/server/art/PrimaryDexUtils;->getDetailedDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_13
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    .line 80
    iget-object v2, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    .line 81
    invoke-virtual {v2}, Lcom/android/server/art/ArtFileManager$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v3

    .line 80
    invoke-static {v2, p1, p2, v3}, Lcom/android/server/art/Utils;->getUsedPrimaryDexAbis(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 85
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/Utils$Abi;

    .line 86
    invoke-static {v1, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_31

    .line 90
    :cond_45
    invoke-virtual {p4}, Lcom/android/server/art/ArtFileManager$Options;->forSecondaryDex()Z

    move-result p1

    if-eqz p1, :cond_98

    .line 91
    invoke-direct {p0, p2, p4}, Lcom/android/server/art/ArtFileManager;->getSecondaryDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;

    move-result-object p1

    .line 92
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_53
    :goto_53
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_98

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;

    .line 93
    iget-object p4, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {p4}, Lcom/android/server/art/ArtFileManager$Injector;->isSystemOrRootOrShell()Z

    move-result p4

    if-nez p4, :cond_78

    iget-object p4, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    .line 94
    invoke-virtual {p4}, Lcom/android/server/art/ArtFileManager$Injector;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p4

    invoke-virtual {p3}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->userHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_78

    goto :goto_53

    .line 97
    :cond_78
    invoke-virtual {p3}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->abiNames()Ljava/util/Set;

    move-result-object p4

    invoke-static {p4, p2}, Lcom/android/server/art/Utils;->getAllAbisForNames(Ljava/util/Set;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_84
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/Utils$Abi;

    .line 98
    invoke-static {p3, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_84

    :cond_98
    return-object v0
.end method

.method public getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;
    .registers 8

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 221
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 223
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Options;->forPrimaryDex()Z

    move-result v2

    if-eqz v2, :cond_50

    .line 224
    invoke-static {p2}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_18
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    .line 225
    invoke-static {p1, v2}, Lcom/android/server/art/PrimaryDexUtils;->buildRefProfilePathAsInput(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    iget-object v3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtFileManager$Injector;->isSystemOrRootOrShell()Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 227
    iget-object v3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    .line 228
    invoke-virtual {v3}, Lcom/android/server/art/ArtFileManager$Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v3

    .line 227
    invoke-static {v3, p1, v2}, Lcom/android/server/art/PrimaryDexUtils;->getCurProfiles(Landroid/os/UserManager;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object v2

    goto :goto_4c

    .line 229
    :cond_3e
    iget-object v3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    .line 230
    invoke-virtual {v3}, Lcom/android/server/art/ArtFileManager$Injector;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 229
    invoke-static {v3, p1, v2}, Lcom/android/server/art/PrimaryDexUtils;->getCurProfiles(Ljava/util/List;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object v2

    .line 226
    :goto_4c
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_18

    .line 234
    :cond_50
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Options;->forSecondaryDex()Z

    move-result p2

    if-eqz p2, :cond_9a

    .line 235
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/ArtFileManager;->getSecondaryDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;

    move-result-object p1

    .line 236
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;

    .line 237
    iget-object p3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Injector;->isSystemOrRootOrShell()Z

    move-result p3

    if-nez p3, :cond_83

    iget-object p3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    .line 238
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Injector;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->userHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_83

    goto :goto_5e

    .line 242
    :cond_83
    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/art/AidlUtils;->buildProfilePathForSecondaryRefAsInput(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p3

    .line 241
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/art/AidlUtils;->buildProfilePathForSecondaryCur(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 247
    :cond_9a
    new-instance p0, Lcom/android/server/art/ArtFileManager$ProfileLists;

    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtFileManager$ProfileLists;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method public getUsableArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/art/ArtFileManager$UsableArtifactLists;
    .registers 16

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 150
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 151
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 153
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    const/4 v5, 0x1

    .line 154
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 155
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 156
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeObsoleteClcs(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 157
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 158
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v4

    .line 159
    invoke-virtual {p0, p1, p2, p3, v4}, Lcom/android/server/art/ArtFileManager;->getDexAndAbis(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_35
    :goto_35
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_e9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/util/Pair;

    .line 160
    iget-object v4, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/art/model/DetailedDexInfo;

    .line 161
    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/art/Utils$Abi;

    .line 163
    :try_start_49
    iget-object v6, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/ArtFileManager$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v6

    .line 164
    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v9

    .line 163
    invoke-interface {v6, v7, v8, v9}, Lcom/android/server/art/IArtd;->getDexoptStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/GetDexoptStatusResult;

    move-result-object v6

    .line 165
    iget v7, v6, Lcom/android/server/art/GetDexoptStatusResult;->artifactsLocation:I

    const/4 v8, 0x0

    if-eq v7, v5, :cond_85

    const/4 v9, 0x2

    if-ne v7, v9, :cond_68

    goto :goto_85

    :cond_68
    const/4 v9, 0x4

    if-eq v7, v9, :cond_6e

    const/4 v10, 0x5

    if-ne v7, v10, :cond_a5

    .line 179
    :cond_6e
    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v10

    iget v11, v6, Lcom/android/server/art/GetDexoptStatusResult;->artifactsLocation:I

    if-ne v11, v9, :cond_7b

    move v8, v5

    .line 178
    :cond_7b
    invoke-static {v7, v10, v8}, Lcom/android/server/art/AidlUtils;->buildSecureDexMetadataWithCompanionPaths(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a5

    :catch_83
    move-exception v6

    goto :goto_ca

    .line 168
    :cond_85
    :goto_85
    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v9

    iget v10, v6, Lcom/android/server/art/GetDexoptStatusResult;->artifactsLocation:I

    if-ne v10, v5, :cond_92

    move v8, v5

    :cond_92
    invoke-static {v7, v9, v8}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object v7

    .line 170
    iget-boolean v8, v6, Lcom/android/server/art/GetDexoptStatusResult;->isBackedByVdexOnly:Z

    if-eqz v8, :cond_a2

    .line 172
    invoke-static {v7}, Lcom/android/server/art/VdexPath;->artifactsPath(Lcom/android/server/art/ArtifactsPath;)Lcom/android/server/art/VdexPath;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a5

    .line 174
    :cond_a2
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    :cond_a5
    :goto_a5
    iget v7, v6, Lcom/android/server/art/GetDexoptStatusResult;->artifactsLocation:I

    if-eqz v7, :cond_35

    .line 185
    instance-of v7, v4, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    if-eqz v7, :cond_35

    iget-object v6, v6, Lcom/android/server/art/GetDexoptStatusResult;->compilerFilter:Ljava/lang/String;

    .line 186
    invoke-static {v6}, Ldalvik/system/DexFile;->isOptimizedCompilerFilter(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_35

    .line 201
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8

    .line 200
    invoke-static {v6, v7, v8}, Lcom/android/server/art/AidlUtils;->buildRuntimeArtifactsPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/RuntimeArtifactsPath;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c8
    .catch Landroid/os/ServiceSpecificException; {:try_start_49 .. :try_end_c8} :catch_83

    goto/16 :goto_35

    .line 208
    :goto_ca
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object p3

    .line 209
    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v7, v8, p3, v4}, [Ljava/lang/Object;

    move-result-object p3

    .line 205
    const-string v4, "Failed to get dexopt status [packageName = %s, dexPath = %s, isa = %s, classLoaderContext = %s]"

    invoke-static {v4, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v6}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_35

    .line 214
    :cond_e9
    new-instance p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method public getWritableArtifacts(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$WritableArtifactLists;
    .registers 13

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 113
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 114
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 116
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Options;->forPrimaryDex()Z

    move-result v3

    if-eqz v3, :cond_79

    .line 117
    iget-object v3, p0, Lcom/android/server/art/ArtFileManager;->mInjector:Lcom/android/server/art/ArtFileManager$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtFileManager$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/android/server/art/Utils;->isInDalvikCache(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/IArtd;)Z

    move-result v3

    .line 118
    invoke-static {p2}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_27
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_79

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    .line 119
    invoke-static {p1}, Lcom/android/server/art/Utils;->getAllPrimaryDexAbis(Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/art/Utils$Abi;

    .line 121
    invoke-virtual {v4}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8

    .line 120
    invoke-static {v7, v8, v3}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    invoke-virtual {v4}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8

    .line 123
    invoke-static {v7, v8, v3}, Lcom/android/server/art/AidlUtils;->buildSecureDexMetadataWithCompanionPaths(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v6

    .line 126
    invoke-static {v7, v8, v6}, Lcom/android/server/art/AidlUtils;->buildRuntimeArtifactsPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/RuntimeArtifactsPath;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 132
    :cond_79
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Options;->forSecondaryDex()Z

    move-result p2

    if-eqz p2, :cond_bc

    .line 133
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/ArtFileManager;->getSecondaryDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_87
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_bc

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;

    .line 134
    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->abiNames()Ljava/util/Set;

    move-result-object p3

    invoke-static {p3, p1}, Lcom/android/server/art/Utils;->getAllAbisForNames(Ljava/util/Set;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_9f
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/Utils$Abi;

    .line 136
    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 135
    invoke-static {v4, v3, v5}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9f

    .line 141
    :cond_bc
    new-instance p0, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method
