.class public Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;
.super Ljava/lang/Object;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubDirectories"
.end annotation


# static fields
.field static final INTERNAL_SUBDIRS:Landroid/util/ArraySet;


# instance fields
.field private final mBaseDir:Ljava/lang/String;

.field private mHasUnknownSubDirs:Z

.field private final mInternalSubDirs:Landroid/util/ArrayMap;

.field private final mSdkSubDirs:Landroid/util/ArrayMap;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 548
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "shared"

    const-string v2, "sandbox"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 549
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->INTERNAL_SUBDIRS:Landroid/util/ArraySet;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .registers 8

    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 554
    iput-boolean v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mHasUnknownSubDirs:Z

    .line 560
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mBaseDir:Ljava/lang/String;

    .line 561
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    .line 562
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    .line 564
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 565
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_22

    goto :goto_65

    :cond_22
    move v1, v0

    .line 569
    :goto_23
    array-length v2, p1

    if-ge v1, v2, :cond_65

    .line 570
    aget-object v2, p1, v1

    .line 571
    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3d

    .line 572
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 573
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    aget-object v3, v3, v0

    invoke-virtual {v4, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_62

    .line 574
    :cond_3d
    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_51

    .line 575
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 576
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    aget-object v3, v3, v0

    invoke-virtual {v4, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_62

    .line 577
    :cond_51
    const-string v3, "shared"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 578
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    invoke-virtual {v2, v3, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_62

    :cond_5f
    const/4 v2, 0x1

    .line 580
    iput-boolean v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mHasUnknownSubDirs:Z

    :goto_62
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_65
    :goto_65
    return-void
.end method

.method private getOrGenerateInternalSubDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 658
    const-string v0, "shared"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    .line 661
    :cond_9
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_15

    return-object p0

    .line 663
    :cond_15
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getRandomString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOrGenerateSdkSubDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 652
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    .line 654
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "@"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getRandomString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getRandomString()Ljava/lang/String;
    .registers 2

    .line 668
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/16 v1, 0x10

    .line 669
    new-array v1, v1, [B

    .line 670
    invoke-virtual {v0, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    const/16 v0, 0xa

    .line 671
    invoke-static {v1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public generateSubDirNames(Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 624
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 627
    :goto_7
    sget-object v3, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->INTERNAL_SUBDIRS:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->size()I

    move-result v4

    if-ge v2, v4, :cond_1f

    .line 628
    invoke-virtual {v3, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 629
    invoke-direct {p0, v3}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getOrGenerateInternalSubDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 630
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 634
    :cond_1f
    :goto_1f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 635
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 636
    invoke-direct {p0, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getOrGenerateSdkSubDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 637
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_35
    return-object v0
.end method

.method public getInternalSubDir(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .line 602
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1d

    if-nez p2, :cond_e

    goto :goto_1d

    .line 604
    :cond_e
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mBaseDir:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1d
    :goto_1d
    return-object p1
.end method

.method public getSdkNames()Ljava/util/ArrayList;
    .registers 4

    .line 644
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 645
    :goto_6
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 646
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    return-object v0
.end method

.method public getSdkSubDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 588
    invoke-virtual {p0, p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .line 594
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1d

    if-nez p2, :cond_e

    goto :goto_1d

    .line 596
    :cond_e
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mBaseDir:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1d
    :goto_1d
    return-object p1
.end method

.method public isValid(Ljava/util/Set;)Z
    .registers 4

    .line 612
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mSdkSubDirs:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 613
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mInternalSubDirs:Landroid/util/ArrayMap;

    .line 614
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    sget-object v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->INTERNAL_SUBDIRS:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz p1, :cond_20

    if-eqz v0, :cond_20

    .line 615
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->mHasUnknownSubDirs:Z

    if-nez p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method
