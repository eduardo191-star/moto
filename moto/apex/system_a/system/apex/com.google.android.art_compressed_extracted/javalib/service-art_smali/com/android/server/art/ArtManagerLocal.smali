.class public final Lcom/android/server/art/ArtManagerLocal;
.super Ljava/lang/Object;
.source "ArtManagerLocal.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtManagerLocal$Injector;,
        Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;,
        Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;,
        Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;,
        Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;,
        Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;
    }
.end annotation


# static fields
.field private static final CLASSPATHS_FOR_BOOT_IMAGE_PROFILE:[Ljava/lang/String;

.field public static final DOWNGRADE_THRESHOLD_ABOVE_LOW_BYTES:J = 0x1dcd6500L


# instance fields
.field private mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field private final mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

.field private mShouldCommitPreRebootStagedFiles:Z

.field private mShouldRunPostUnattendedRebootJob:Z

.field private final mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

.field private mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;


# direct methods
.method public static synthetic $r8$lambda$5aYTVt0OlT3c-HD0ep7NaRa1a3A(JLandroid/util/Pair;)Z
    .registers 5

    .line 1569
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p0, v0, p0

    if-lez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$8yHSVygoUAQ6Feok3VHVw0p_nhw(Ljava/lang/String;)Z
    .registers 2

    .line 1020
    const-string v0, "unattended"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$9qp3wRcX45lHnLE6TLVvHQWAtH8(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/pkg/PackageState;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->lambda$getDefaultPackages$12(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$BWnuwEZXVzfXH2HsIJJ2N5VgT8k(Landroid/util/Pair;)Lcom/android/server/pm/pkg/PackageState;
    .registers 1

    .line 1573
    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/pkg/PackageState;

    return-object p0
.end method

.method public static synthetic $r8$lambda$CROUkL_CG2IPS_Hah9Pl8l4FMJY(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 914
    invoke-static {p0}, Lcom/android/server/art/Constants;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EypK-T9D6H9QTnveccCRrqW_0WY(Ljava/lang/String;)Ljava/util/stream/Stream;
    .registers 2

    .line 916
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$H1z4oEPeBBVl61y02eUkLy6ddF4(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)Z
    .registers 2

    .line 1498
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getActualCompilerFilter()Ljava/lang/String;

    move-result-object v0

    .line 1497
    invoke-static {v0}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1499
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getStatus()I

    move-result p0

    const/16 v0, 0xa

    if-ne p0, v0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$Kn4JIZVMJfqbsWkYB-yiGtW0fls(JLandroid/util/Pair;)Z
    .registers 5

    .line 1570
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p0, v0, p0

    if-gtz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$M8bRYuRC-cdm7R-UxF43xWN46-o(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Ljava/lang/String;
    .registers 1

    .line 1501
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OneU__JjHqovhl0kw4smmCplikY(Ljava/util/Set;Ljava/lang/String;)Z
    .registers 2

    .line 1447
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$XIeLWTzvIloRpVf2N937QiYJfCQ(Landroid/apphibernation/AppHibernationManager;Lcom/android/server/pm/pkg/PackageState;)Z
    .registers 2

    .line 1525
    invoke-static {p1, p0}, Lcom/android/server/art/Utils;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Xu0vtHI2-nRHXSUVcvYWPKptK3k(Landroid/util/Pair;)J
    .registers 3

    .line 1571
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    neg-long v0, v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$Y24opnt31H-ZtPzP2Gp-DgmNsV0(Lcom/android/server/art/ArtManagerLocal;Ljava/util/List;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageState;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/ArtManagerLocal;->lambda$snapshotBootImageProfile$1(Ljava/util/List;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_sgBsDT_-8chDFvYmn2fm-6qcN8(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V
    .registers 12

    .line 517
    invoke-virtual {p0}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;->onBatchDexoptStart(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kNx0pke6avkHG0-MqksZ24YRF9Q(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z
    .registers 2

    .line 1494
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    .line 1495
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda14;-><init>()V

    .line 1496
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$l8-EE2xRHexpEsidKnof8AQyQKc(Landroid/util/Pair;)J
    .registers 3

    .line 1572
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$nTZ8JxmHyxIyF0TyYok3HqIbMBY(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/pkg/PackageState;)Landroid/util/Pair;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->lambda$filterAndSortByLastActiveTime$13(Lcom/android/server/pm/pkg/PackageState;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vuwVVnemhgJHpiJ6-HcO0ktaoBo(Landroid/app/ActivityManager$RunningAppProcessInfo;Landroid/app/ActivityManager$RunningAppProcessInfo;)Z
    .registers 2

    .line 1389
    iget p1, p1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iget p0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$yac_eJZ6V7MEIVoHyuALvF8mUFE(Ljava/lang/String;)Z
    .registers 1

    .line 915
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/art/ArtManagerLocal;)Lcom/android/server/art/ArtManagerLocal$Injector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldCommitPreRebootStagedFiles(Lcom/android/server/art/ArtManagerLocal;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldRunPostUnattendedRebootJob(Lcom/android/server/art/ArtManagerLocal;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldRunPostUnattendedRebootJobLock(Lcom/android/server/art/ArtManagerLocal;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStatsAfterRebootSession(Lcom/android/server/art/ArtManagerLocal;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmShouldRunPostUnattendedRebootJob(Lcom/android/server/art/ArtManagerLocal;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStatsAfterRebootSession(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcommitPreRebootStagedFiles(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->commitPreRebootStagedFiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 134
    const-string v0, "SYSTEMSERVERCLASSPATH"

    const-string v1, "STANDALONE_SYSTEMSERVER_JARS"

    const-string v2, "BOOTCLASSPATH"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ArtManagerLocal;->CLASSPATHS_FOR_BOOT_IMAGE_PROFILE:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    .line 143
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    .line 145
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    .line 154
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 158
    new-instance v0, Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    .line 143
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    .line 145
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    .line 154
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 173
    new-instance v0, Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/ArtManagerLocal$Injector;-><init>(Lcom/android/server/art/ArtManagerLocal;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/ArtManagerLocal$Injector;)V
    .registers 3

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    .line 143
    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    .line 145
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    .line 154
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 179
    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    return-void
.end method

.method private commitPreRebootStagedFiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Z)V
    .registers 9

    .line 1311
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_e0

    .line 1315
    :try_start_6
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cf

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/pkg/PackageState;

    const/4 v2, 0x0

    .line 1316
    invoke-static {v1, v2}, Lcom/android/server/art/Utils;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result v2

    if-nez v2, :cond_26

    goto :goto_12

    .line 1320
    :cond_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "commitPreRebootStagedFiles "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_38

    const-string v3, "secondary"

    goto :goto_3a

    :catchall_35
    move-exception p0

    goto/16 :goto_d5

    :cond_38
    const-string v3, "primary"

    :goto_3a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1321
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1320
    invoke-static {v2}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    .line 1323
    invoke-static {v1}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 1324
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v3

    xor-int/lit8 v4, p2, 0x1

    .line 1325
    invoke-virtual {v3, v4}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v3

    .line 1326
    invoke-virtual {v3, p2}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v3

    const/4 v4, 0x1

    .line 1327
    invoke-virtual {v3, v4}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v3

    .line 1328
    invoke-virtual {v3}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v3

    .line 1329
    iget-object v4, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1330
    invoke-virtual {v4}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v4

    .line 1331
    invoke-virtual {v4, v1, v2, v3}, Lcom/android/server/art/ArtFileManager;->getWritableArtifacts(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$WritableArtifactLists;

    move-result-object v4

    .line 1332
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;->artifacts()Ljava/util/List;

    move-result-object v4

    .line 1333
    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v5

    .line 1334
    invoke-virtual {v5, v1, v2, v3}, Lcom/android/server/art/ArtFileManager;->getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;

    move-result-object v2

    .line 1335
    invoke-virtual {v2}, Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles()Ljava/util/List;

    move-result-object v2

    .line 1336
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda15;

    invoke-direct {v3}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda15;-><init>()V

    .line 1337
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 1338
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v2
    :try_end_98
    .catchall {:try_start_6 .. :try_end_98} :catchall_35

    .line 1348
    :try_start_98
    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v3

    invoke-interface {v3, v4, v2}, Lcom/android/server/art/IArtd;->commitPreRebootStagedFiles(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1349
    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    .line 1350
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1349
    invoke-virtual {v2, v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordPackageWithArtifacts(Ljava/lang/String;)V
    :try_end_ad
    .catch Landroid/os/ServiceSpecificException; {:try_start_98 .. :try_end_ad} :catch_af
    .catchall {:try_start_98 .. :try_end_ad} :catchall_35

    goto/16 :goto_12

    :catch_af
    move-exception v2

    .line 1353
    :try_start_b0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to commit Pre-reboot staged files for package \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1354
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1353
    invoke-static {v1, v2}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_cd
    .catchall {:try_start_b0 .. :try_end_cd} :catchall_35

    goto/16 :goto_12

    :cond_cf
    if-eqz v0, :cond_e4

    .line 1358
    :try_start_d1
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_d4
    .catch Landroid/os/RemoteException; {:try_start_d1 .. :try_end_d4} :catch_e0

    goto :goto_e4

    :goto_d5
    if-eqz v0, :cond_df

    .line 1311
    :try_start_d7
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_db

    goto :goto_df

    :catchall_db
    move-exception p1

    :try_start_dc
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_df
    :goto_df
    throw p0
    :try_end_e0
    .catch Landroid/os/RemoteException; {:try_start_dc .. :try_end_e0} :catch_e0

    :catch_e0
    move-exception p0

    .line 1359
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :cond_e4
    :goto_e4
    return-void
.end method

.method private filterAndSortByLastActiveTime(Ljava/util/stream/Stream;ZZ)Ljava/util/stream/Stream;
    .registers 8

    .line 1560
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-string v1, "pm.dexopt.downgrade_after_inactive_days"

    const v2, 0x7fffffff

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    .line 1562
    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/ArtManagerLocal$Injector;->getCurrentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 1564
    new-instance v0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    .line 1565
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    if-eqz p2, :cond_28

    .line 1569
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda17;

    invoke-direct {p1, v2, v3}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda17;-><init>(J)V

    goto :goto_2d

    .line 1570
    :cond_28
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda18;

    invoke-direct {p1, v2, v3}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda18;-><init>(J)V

    .line 1569
    :goto_2d
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    if-eqz p3, :cond_3d

    .line 1571
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda19;

    invoke-direct {p1}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda19;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object p1

    goto :goto_46

    .line 1572
    :cond_3d
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda20;

    invoke-direct {p1}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda20;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object p1

    .line 1571
    :goto_46
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda21;

    invoke-direct {p1}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda21;-><init>()V

    .line 1573
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private getDefaultPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Ljava/util/List;
    .registers 7

    .line 1520
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;

    move-result-object v0

    .line 1524
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda11;-><init>(Landroid/apphibernation/AppHibernationManager;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1527
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_6e

    goto :goto_49

    :sswitch_29
    const-string v0, "inactive"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_32

    goto :goto_49

    :cond_32
    const/4 v3, 0x2

    goto :goto_49

    :sswitch_34
    const-string v0, "first-boot"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3d

    goto :goto_49

    :cond_3d
    move v3, v2

    goto :goto_49

    :sswitch_3f
    const-string v0, "boot-after-mainline-update"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_48

    goto :goto_49

    :cond_48
    move v3, v1

    :goto_49
    packed-switch v3, :pswitch_data_7c

    .line 1547
    invoke-direct {p0, p1, v2, v2}, Lcom/android/server/art/ArtManagerLocal;->filterAndSortByLastActiveTime(Ljava/util/stream/Stream;ZZ)Ljava/util/stream/Stream;

    move-result-object p1

    goto :goto_5f

    .line 1534
    :pswitch_51
    invoke-direct {p0, p1, v1, v1}, Lcom/android/server/art/ArtManagerLocal;->filterAndSortByLastActiveTime(Ljava/util/stream/Stream;ZZ)Ljava/util/stream/Stream;

    move-result-object p1

    goto :goto_5f

    .line 1529
    :pswitch_56
    new-instance p2, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1551
    :goto_5f
    :pswitch_5f
    new-instance p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda13;

    invoke-direct {p0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda13;-><init>()V

    invoke-interface {p1, p0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_6e
    .sparse-switch
        -0x47de9523 -> :sswitch_3f
        -0xc5e4811 -> :sswitch_34
        0x1785c6b -> :sswitch_29
    .end sparse-switch

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_56
        :pswitch_5f
        :pswitch_51
    .end packed-switch
.end method

.method private synthetic lambda$filterAndSortByLastActiveTime$13(Lcom/android/server/pm/pkg/PackageState;)Landroid/util/Pair;
    .registers 4

    .line 1566
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1568
    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    .line 1567
    invoke-static {p1, v0, p0}, Lcom/android/server/art/Utils;->getPackageLastActiveTime(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/DexUseManagerLocal;Landroid/os/UserManager;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 1566
    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDefaultPackages$12(Lcom/android/server/pm/pkg/PackageState;)Z
    .registers 4

    .line 1530
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->isSystemUiPackage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1531
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/ArtManagerLocal$Injector;->isLauncherPackage(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$snapshotBootImageProfile$1(Ljava/util/List;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageState;)V
    .registers 6

    const/4 p2, 0x0

    .line 900
    invoke-static {p3, p2}, Lcom/android/server/art/Utils;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result p2

    if-eqz p2, :cond_29

    .line 901
    invoke-static {p3}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p2

    .line 902
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object p0

    .line 903
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v0

    .line 902
    invoke-virtual {p0, p3, p2, v0}, Lcom/android/server/art/ArtFileManager;->getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;

    move-result-object p0

    .line 904
    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$ProfileLists;->allProfiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_29
    return-void
.end method

.method private maybeDexoptPackagesSupplementaryPass(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/model/DexoptResult;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;
    .registers 18

    .line 1482
    invoke-virtual {p3}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    const/16 v1, 0x100

    and-int/2addr v0, v1

    if-eqz v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 1491
    :cond_b
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object p2

    .line 1492
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda4;-><init>()V

    .line 1493
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda5;-><init>()V

    .line 1501
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1502
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v4

    .line 1504
    invoke-virtual {p3}, Lcom/android/server/art/model/DexoptParams;->toBuilder()Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p2

    .line 1505
    invoke-virtual {p2, v1, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p2

    .line 1507
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v5

    .line 1509
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Dexopting "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " packages with reason="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1510
    invoke-virtual {v5}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " (supplementary pass)"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1509
    invoke-static {p2}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 1511
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexoptHelper()Lcom/android/server/art/DexoptHelper;

    move-result-object v2

    move-object v3, p1

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/art/DexoptHelper;->dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p0

    return-object p0
.end method

.method private maybeDowngradePackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/Set;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;
    .registers 16

    .line 1444
    invoke-direct {p0}, Lcom/android/server/art/ArtManagerLocal;->shouldDowngrade()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1445
    const-string v0, "inactive"

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/ArtManagerLocal;->getDefaultPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1446
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda3;

    invoke-direct {v2, p2}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda3;-><init>(Ljava/util/Set;)V

    .line 1447
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1448
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v3

    .line 1449
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_59

    .line 1450
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Storage is low. Downgrading "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " inactive packages"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 1451
    new-instance p2, Lcom/android/server/art/model/DexoptParams$Builder;

    invoke-direct {p2, v0}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    .line 1452
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v4

    .line 1453
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexoptHelper()Lcom/android/server/art/DexoptHelper;

    move-result-object v1

    move-object v2, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/art/DexoptHelper;->dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p0

    return-object p0

    .line 1456
    :cond_59
    const-string p0, "Storage is low, but downgrading is disabled or there\'s nothing to downgrade"

    invoke-static {p0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    :cond_5e
    const/4 p0, 0x0

    return-object p0
.end method

.method private mergeProfilesAndGetFd(Ljava/util/List;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;
    .registers 12

    .line 1584
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    const/4 v3, 0x0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-interface/range {v1 .. v6}, Lcom/android/server/art/IArtd;->mergeProfiles(Ljava/util/List;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Z

    move-result p1
    :try_end_f
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_f} :catch_65
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_f} :catch_6d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_6d

    if-eqz p1, :cond_17

    .line 1593
    :try_start_11
    iget-object p2, v4, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    iget-object p2, p2, Lcom/android/server/art/ProfilePath$TmpProfilePath;->tmpPath:Ljava/lang/String;

    const/4 p3, 0x0

    goto :goto_32

    .line 1598
    :cond_17
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1599
    invoke-virtual {p2}, Lcom/android/server/art/ArtManagerLocal$Injector;->getTempDir()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    new-array p4, p3, [Ljava/lang/String;

    invoke-static {p2, p4}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p2

    const-string p4, "empty"

    const-string v0, ".tmp"

    new-array p3, p3, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p2, p4, v0, p3}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p3

    .line 1600
    invoke-interface {p3}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_32} :catch_6d
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_32} :catch_6d

    .line 1604
    :goto_32
    :try_start_32
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    invoke-static {p4, v0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p2
    :try_end_3d
    .catch Ljava/io/FileNotFoundException; {:try_start_32 .. :try_end_3d} :catch_53
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_3d} :catch_6d
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3d} :catch_6d

    if-eqz p1, :cond_4f

    .line 1613
    :try_start_3f
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    iget-object p1, v4, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    invoke-static {p1}, Lcom/android/server/art/ProfilePath;->tmpProfilePath(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    return-object p2

    .line 1615
    :cond_4f
    invoke-static {p3}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    return-object p2

    :catch_53
    move-exception v0

    move-object p0, v0

    .line 1606
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, "Failed to open profile snapshot \'%s\'"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 1607
    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_65
    move-exception v0

    move-object p0, v0

    .line 1587
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;

    invoke-direct {p1, p0}, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_6d} :catch_6d
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_6d} :catch_6d

    :catch_6d
    move-exception v0

    move-object p0, v0

    .line 1620
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;

    invoke-direct {p1, p0}, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private shouldDowngrade()Z
    .registers 6

    const/4 v0, 0x0

    .line 1466
    :try_start_1
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getStorageManager()Landroid/os/storage/StorageManager;

    move-result-object p0

    sget-object v1, Landroid/os/storage/StorageManager;->UUID_DEFAULT:Ljava/util/UUID;

    invoke-virtual {p0, v1}, Landroid/os/storage/StorageManager;->getAllocatableBytes(Ljava/util/UUID;)J

    move-result-wide v1
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_d} :catch_17

    const-wide/32 v3, 0x1dcd6500

    cmp-long p0, v1, v3

    if-gez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0

    :catch_17
    move-exception p0

    .line 1469
    const-string v1, "Failed to check storage. Assuming storage not low"

    invoke-static {v1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private snapshotOrDumpAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;
    .registers 15

    .line 814
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v1
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_e1

    .line 815
    :try_start_6
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v2

    .line 816
    invoke-static {v2}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p1

    .line 817
    invoke-static {p1, p3}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfoBySplitName(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object v3

    .line 818
    invoke-virtual {v3}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/art/AidlUtils;->buildDexMetadataPath(Ljava/lang/String;)Lcom/android/server/art/DexMetadataPath;

    move-result-object p1

    .line 819
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexMetadataHelper()Lcom/android/server/art/DexMetadataHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/server/art/DexMetadataHelper;->getDexMetadataInfo(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    move-result-object p1

    .line 821
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 824
    iget-object p3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p3}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p3

    .line 825
    invoke-virtual {v3}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    .line 826
    invoke-static {v2, v3}, Lcom/android/server/art/PrimaryDexUtils;->buildRefProfilePathAsInput(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object v8

    .line 827
    invoke-static {v3}, Lcom/android/server/art/PrimaryDexUtils;->getExternalProfiles(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object v9

    .line 828
    invoke-virtual {p1}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/proto/DexMetadataConfig;->getEnableEmbeddedProfile()Z

    move-result p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v4, 0x3e8

    const/16 v5, 0x3e8

    .line 829
    invoke-static/range {v2 .. v7}, Lcom/android/server/art/PrimaryDexUtils;->buildOutputProfile(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object v4

    move-object v5, v0

    move-object v6, v8

    move-object v7, v9

    move v8, p1

    move-object v9, v4

    move-object v4, p3

    .line 824
    invoke-static/range {v4 .. v9}, Lcom/android/server/art/Utils;->getOrInitReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Lcom/android/server/art/ProfilePath;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p1

    .line 831
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->externalProfileErrors()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_7d

    .line 832
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error occurred when initializing from external profiles: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 833
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->externalProfileErrors()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 832
    invoke-static {p3}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    goto :goto_7d

    :catchall_7a
    move-exception v0

    move-object p0, v0

    goto :goto_d5

    .line 836
    :cond_7d
    :goto_7d
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->profile()Lcom/android/server/art/ProfilePath;

    move-result-object p1

    if-eqz p1, :cond_86

    .line 839
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 842
    :cond_86
    iget-object p3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 843
    invoke-virtual {p3}, Lcom/android/server/art/ArtManagerLocal$Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p3

    invoke-static {p3, v2, v3}, Lcom/android/server/art/PrimaryDexUtils;->getCurProfiles(Landroid/os/UserManager;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object p3

    .line 842
    invoke-interface {p2, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v4, 0x3e8

    const/16 v5, 0x3e8

    .line 847
    invoke-static/range {v2 .. v7}, Lcom/android/server/art/PrimaryDexUtils;->buildOutputProfile(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object p3
    :try_end_9d
    .catchall {:try_start_6 .. :try_end_9d} :catchall_7a

    const/4 v2, 0x5

    .line 851
    :try_start_9e
    invoke-virtual {v3}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p2, p3, v0, p4}, Lcom/android/server/art/ArtManagerLocal;->mergeProfilesAndGetFd(Ljava/util/List;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2
    :try_end_aa
    .catchall {:try_start_9e .. :try_end_aa} :catchall_c1

    if-eqz p1, :cond_bb

    .line 853
    :try_start_ac
    invoke-virtual {p1}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result p3

    if-ne p3, v2, :cond_bb

    .line 854
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V
    :try_end_bb
    .catchall {:try_start_ac .. :try_end_bb} :catchall_7a

    :cond_bb
    if-eqz v1, :cond_c0

    .line 857
    :try_start_bd
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_c0
    .catch Landroid/os/RemoteException; {:try_start_bd .. :try_end_c0} :catch_e1

    :cond_c0
    return-object p2

    :catchall_c1
    move-exception v0

    move-object p2, v0

    if-eqz p1, :cond_d4

    .line 853
    :try_start_c5
    invoke-virtual {p1}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result p3

    if-ne p3, v2, :cond_d4

    .line 854
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    .line 856
    :cond_d4
    throw p2
    :try_end_d5
    .catchall {:try_start_c5 .. :try_end_d5} :catchall_7a

    :goto_d5
    if-eqz v1, :cond_e0

    .line 814
    :try_start_d7
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_db

    goto :goto_e0

    :catchall_db
    move-exception v0

    move-object p1, v0

    :try_start_dd
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e0
    :goto_e0
    throw p0
    :try_end_e1
    .catch Landroid/os/RemoteException; {:try_start_dd .. :try_end_e1} :catch_e1

    :catch_e1
    move-exception v0

    move-object p0, v0

    .line 858
    new-instance p1, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;

    invoke-direct {p1, p0}, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public addDexoptDoneCallback(ZLjava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V
    .registers 4

    .line 753
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/model/Config;->addDexoptDoneCallback(ZLjava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V

    return-void
.end method

.method public cancelBackgroundDexoptJob()V
    .registers 1

    .line 736
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob;->cancel()V

    return-void
.end method

.method public cleanup(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)J
    .registers 16

    .line 1235
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    const-wide/16 v1, 0x0

    .line 1236
    :try_start_b
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v3
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_11} :catch_105
    .catchall {:try_start_b .. :try_end_11} :catchall_102

    .line 1237
    :try_start_11
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/DexUseManagerLocal;->cleanup()V

    .line 1251
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1252
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1253
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1254
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1255
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1257
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3f
    :goto_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v10, 0x1

    if-eqz v4, :cond_b3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/pkg/PackageState;

    const/4 v11, 0x0

    .line 1258
    invoke-static {v4, v11}, Lcom/android/server/art/Utils;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result v11

    if-nez v11, :cond_54

    goto :goto_3f

    .line 1261
    :cond_54
    invoke-static {v4}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v11

    .line 1262
    iget-object v12, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v12}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v12

    .line 1263
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v13

    .line 1264
    invoke-virtual {v13, v10}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v13

    .line 1265
    invoke-virtual {v13, v10}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v13

    .line 1266
    invoke-virtual {v13, v10}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v10

    .line 1267
    invoke-virtual {v10}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v10

    .line 1262
    invoke-virtual {v12, v4, v11, v10}, Lcom/android/server/art/ArtFileManager;->getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;

    move-result-object v10

    .line 1268
    invoke-virtual {v10}, Lcom/android/server/art/ArtFileManager$ProfileLists;->allProfiles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1269
    iget-object v10, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1270
    invoke-virtual {v10}, Lcom/android/server/art/ArtManagerLocal$Injector;->getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;

    move-result-object v10

    .line 1269
    invoke-static {v4, v10}, Lcom/android/server/art/Utils;->shouldSkipDexoptDueToHibernation(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result v10

    if-nez v10, :cond_3f

    .line 1271
    iget-object v10, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1272
    invoke-virtual {v10}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v10

    invoke-virtual {v10, p1, v4, v11}, Lcom/android/server/art/ArtFileManager;->getUsableArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/art/ArtFileManager$UsableArtifactLists;

    move-result-object v4

    .line 1274
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts()Ljava/util/List;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1275
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1276
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1277
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts()Ljava/util/List;

    move-result-object v4

    invoke-interface {v9, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_3f

    :catchall_b0
    move-exception v0

    move-object p1, v0

    goto :goto_112

    .line 1281
    :cond_b3
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_f1

    .line 1282
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1283
    invoke-virtual {p1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/PreRebootDexoptJob;->checkStagedFilesAge()Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;

    move-result-object p1

    if-eqz p1, :cond_cd

    .line 1284
    invoke-virtual {p1}, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired()Z

    move-result v4

    if-nez v4, :cond_cd

    goto :goto_f2

    .line 1287
    :cond_cd
    new-instance v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    iget-object v10, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1288
    invoke-virtual {v10}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v4, v10}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 1289
    invoke-virtual {v4, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->setExpectFound(Z)V

    if-eqz p1, :cond_e9

    .line 1292
    invoke-virtual {p1}, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age()Ljava/time/Duration;

    move-result-object p1

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v10

    goto :goto_ea

    :cond_e9
    move-wide v10, v1

    :goto_ea
    const/4 p1, 0x4

    .line 1290
    invoke-virtual {v4, p1, v10, v11}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 1294
    invoke-virtual {v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->reportAsync()V

    :cond_f1
    move v10, v0

    .line 1297
    :goto_f2
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v4

    invoke-interface/range {v4 .. v10}, Lcom/android/server/art/IArtd;->cleanup(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)J

    move-result-wide v4
    :try_end_fc
    .catchall {:try_start_11 .. :try_end_fc} :catchall_b0

    if-eqz v3, :cond_108

    .line 1299
    :try_start_fe
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_101
    .catch Landroid/os/RemoteException; {:try_start_fe .. :try_end_101} :catch_105
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_108

    :catchall_102
    move-exception v0

    move-object p1, v0

    goto :goto_12a

    :catch_105
    move-exception v0

    move-object p1, v0

    goto :goto_11d

    .line 1303
    :cond_108
    :goto_108
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-wide v4

    :goto_112
    if-eqz v3, :cond_11c

    .line 1236
    :try_start_114
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_117
    .catchall {:try_start_114 .. :try_end_117} :catchall_118

    goto :goto_11c

    :catchall_118
    move-exception v0

    :try_start_119
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11c
    :goto_11c
    throw p1
    :try_end_11d
    .catch Landroid/os/RemoteException; {:try_start_119 .. :try_end_11d} :catch_105
    .catchall {:try_start_119 .. :try_end_11d} :catchall_102

    .line 1300
    :goto_11d
    :try_start_11d
    invoke-static {p1}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V
    :try_end_120
    .catchall {:try_start_11d .. :try_end_120} :catchall_102

    .line 1303
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-wide v1

    :goto_12a
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1304
    throw p1
.end method

.method public clearAdjustCompilerFilterCallback()V
    .registers 1

    .line 1222
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/Config;->clearAdjustCompilerFilterCallback()V

    return-void
.end method

.method public clearAppProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V
    .registers 7

    .line 340
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p1

    .line 341
    invoke-static {p1}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p2

    .line 343
    :try_start_8
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_e} :catch_5a

    .line 347
    :try_start_e
    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v1

    .line 348
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v2

    const/4 v3, 0x1

    .line 349
    invoke-virtual {v2, v3}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v2

    .line 350
    invoke-virtual {v2, v3}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v2

    .line 351
    invoke-virtual {v2}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v2

    .line 347
    invoke-virtual {v1, p1, p2, v2}, Lcom/android/server/art/ArtFileManager;->getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;

    move-result-object p1

    .line 352
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$ProfileLists;->allProfiles()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/ProfilePath;

    .line 353
    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-interface {v1, p2}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V
    :try_end_46
    .catchall {:try_start_e .. :try_end_46} :catchall_47

    goto :goto_31

    :catchall_47
    move-exception p0

    goto :goto_4f

    :cond_49
    if-eqz v0, :cond_4e

    .line 355
    :try_start_4b
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_4e} :catch_5a

    :cond_4e
    return-void

    :goto_4f
    if-eqz v0, :cond_59

    .line 343
    :try_start_51
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_59

    :catchall_55
    move-exception p1

    :try_start_56
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_59
    :goto_59
    throw p0
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_5a} :catch_5a

    :catch_5a
    move-exception p0

    .line 356
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    return-void
.end method

.method public clearBatchDexoptStartCallback()V
    .registers 1

    .line 607
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/Config;->clearBatchDexoptStartCallback()V

    return-void
.end method

.method public clearScheduleBackgroundDexoptJobCallback()V
    .registers 1

    .line 680
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/Config;->clearScheduleBackgroundDexoptJobCallback()V

    return-void
.end method

.method public deleteDexoptArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DeleteResult;
    .registers 10

    .line 224
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p1

    .line 225
    invoke-static {p1}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p2

    const-wide/16 v0, 0x0

    .line 227
    :try_start_a
    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v2
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_10} :catch_98

    .line 229
    :try_start_10
    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 230
    invoke-virtual {v3}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v3

    .line 231
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    const/4 v5, 0x1

    .line 232
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 233
    invoke-virtual {v4, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v4

    .line 234
    invoke-virtual {v4}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v4

    .line 230
    invoke-virtual {v3, p1, p2, v4}, Lcom/android/server/art/ArtFileManager;->getWritableArtifacts(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$WritableArtifactLists;

    move-result-object p1

    .line 235
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;->artifacts()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-wide v3, v0

    :goto_34
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/ArtifactsPath;

    .line 236
    iget-object v6, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v6

    invoke-interface {v6, v5}, Lcom/android/server/art/IArtd;->deleteArtifacts(Lcom/android/server/art/ArtifactsPath;)J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_34

    :catchall_4c
    move-exception p0

    goto :goto_9b

    .line 238
    :cond_4e
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;->runtimeArtifacts()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_56
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/RuntimeArtifactsPath;

    .line 239
    iget-object v6, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v6

    invoke-interface {v6, v5}, Lcom/android/server/art/IArtd;->deleteRuntimeArtifacts(Lcom/android/server/art/RuntimeArtifactsPath;)J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_56

    .line 241
    :cond_6e
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$WritableArtifactLists;->sdmFiles()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_76
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    .line 242
    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v5

    invoke-interface {v5, p2}, Lcom/android/server/art/IArtd;->deleteSdmSdcFiles(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_76

    .line 244
    :cond_8e
    invoke-static {v3, v4}, Lcom/android/server/art/model/DeleteResult;->create(J)Lcom/android/server/art/model/DeleteResult;

    move-result-object p0
    :try_end_92
    .catchall {:try_start_10 .. :try_end_92} :catchall_4c

    if-eqz v2, :cond_9a

    .line 245
    :try_start_94
    invoke-virtual {v2}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_97
    .catch Landroid/os/RemoteException; {:try_start_94 .. :try_end_97} :catch_98

    return-object p0

    :catch_98
    move-exception p0

    goto :goto_a6

    :cond_9a
    return-object p0

    :goto_9b
    if-eqz v2, :cond_a5

    .line 227
    :try_start_9d
    invoke-virtual {v2}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_a1

    goto :goto_a5

    :catchall_a1
    move-exception p1

    :try_start_a2
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a5
    :goto_a5
    throw p0
    :try_end_a6
    .catch Landroid/os/RemoteException; {:try_start_a2 .. :try_end_a6} :catch_98

    .line 246
    :goto_a6
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 247
    invoke-static {v0, v1}, Lcom/android/server/art/model/DeleteResult;->create(J)Lcom/android/server/art/model/DeleteResult;

    move-result-object p0

    return-object p0
.end method

.method public dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Lcom/android/server/art/model/DexoptParams;)Lcom/android/server/art/model/DexoptResult;
    .registers 5

    .line 379
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    .line 380
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;
    .registers 13

    .line 393
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 394
    :try_start_9
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_2b

    .line 395
    :try_start_f
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexoptHelper()Lcom/android/server/art/DexoptHelper;

    move-result-object v2

    .line 396
    invoke-static {p2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v7, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;

    invoke-direct {v7}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;-><init>()V

    move-object v3, p1

    move-object v5, p3

    move-object v6, p4

    .line 395
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/art/DexoptHelper;->dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p1
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_38

    if-eqz v1, :cond_2e

    .line 397
    :try_start_27
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2e

    :catchall_2b
    move-exception v0

    move-object p1, v0

    goto :goto_46

    .line 398
    :cond_2e
    :goto_2e
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-object p1

    :catchall_38
    move-exception v0

    move-object p1, v0

    if-eqz v1, :cond_45

    .line 394
    :try_start_3c
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_45

    :catchall_40
    move-exception v0

    move-object p2, v0

    :try_start_42
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_45
    :goto_45
    throw p1
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_2b

    .line 398
    :goto_46
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 399
    throw p1
.end method

.method public dexoptPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;)Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;",
            "Ljava/lang/String;",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/art/model/OperationProgress;",
            ">;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/art/model/DexoptResult;",
            ">;"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 498
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackagesWithParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;Lcom/android/server/art/model/BatchDexoptParams;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public dexoptPackagesWithParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;Lcom/android/server/art/model/BatchDexoptParams;)Ljava/util/Map;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;",
            "Ljava/lang/String;",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/art/model/OperationProgress;",
            ">;>;",
            "Lcom/android/server/art/model/BatchDexoptParams;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/art/model/DexoptResult;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v8, p5

    const/4 v2, 0x2

    .line 572
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v2, 0x1

    .line 565
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v2, 0x0

    .line 555
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 543
    const-string v12, "bg-dexopt"

    if-nez p6, :cond_1f

    .line 544
    invoke-virtual/range {p0 .. p3}, Lcom/android/server/art/ArtManagerLocal;->getBatchDexoptParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object v2

    move-object v13, v2

    goto :goto_21

    :cond_1f
    move-object/from16 v13, p6

    .line 547
    :goto_21
    invoke-static {v0}, Lcom/android/server/art/ReasonMapping;->getConcurrencyForReason(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v19

    .line 548
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 549
    iget-object v2, v1, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 550
    :try_start_37
    iget-object v2, v1, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v22
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_102

    .line 551
    :try_start_3d
    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v23, 0x0

    if-eqz v2, :cond_7e

    .line 552
    new-instance v3, Ljava/util/HashSet;

    .line 553
    invoke-virtual {v13}, Lcom/android/server/art/model/BatchDexoptParams;->getPackages()Ljava/util/List;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    if-eqz v8, :cond_64

    .line 555
    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/function/Consumer;
    :try_end_56
    .catchall {:try_start_3d .. :try_end_56} :catchall_60

    move-object v7, v2

    move-object/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v5, v19

    move-object/from16 v2, p1

    goto :goto_6e

    :catchall_60
    move-exception v0

    :goto_61
    move-object v2, v0

    goto/16 :goto_111

    :cond_64
    move-object/from16 v7, v23

    move-object/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v5, v19

    .line 552
    :goto_6e
    :try_start_6e
    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/ArtManagerLocal;->maybeDowngradePackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/Set;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v3
    :try_end_72
    .catchall {:try_start_6e .. :try_end_72} :catchall_7a

    move-object/from16 v19, v5

    if-eqz v3, :cond_7e

    .line 558
    :try_start_76
    invoke-interface {v14, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7e

    :catchall_7a
    move-exception v0

    move-object/from16 v19, v5

    goto :goto_61

    .line 561
    :cond_7e
    :goto_7e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Dexopting "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/android/server/art/model/BatchDexoptParams;->getPackages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " packages with reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 562
    iget-object v2, v1, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexoptHelper()Lcom/android/server/art/DexoptHelper;

    move-result-object v2

    .line 563
    invoke-virtual {v13}, Lcom/android/server/art/model/BatchDexoptParams;->getPackages()Ljava/util/List;

    move-result-object v16

    invoke-virtual {v13}, Lcom/android/server/art/model/BatchDexoptParams;->getDexoptParams()Lcom/android/server/art/model/DexoptParams;

    move-result-object v17

    if-eqz v8, :cond_c3

    .line 565
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/function/Consumer;

    move-object/from16 v21, v3

    :goto_ba
    move-object/from16 v15, p1

    move-object/from16 v18, p3

    move-object/from16 v20, p4

    move-object v11, v14

    move-object v14, v2

    goto :goto_c6

    :cond_c3
    move-object/from16 v21, v23

    goto :goto_ba

    .line 562
    :goto_c6
    invoke-virtual/range {v14 .. v21}, Lcom/android/server/art/DexoptHelper;->dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v3

    .line 566
    invoke-interface {v11, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fc

    .line 569
    invoke-virtual {v13}, Lcom/android/server/art/model/BatchDexoptParams;->getDexoptParams()Lcom/android/server/art/model/DexoptParams;

    move-result-object v4

    if-eqz v8, :cond_e1

    .line 572
    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Ljava/util/function/Consumer;
    :try_end_e1
    .catchall {:try_start_76 .. :try_end_e1} :catchall_60

    :cond_e1
    move-object/from16 v2, p1

    move-object/from16 v5, p3

    move-object/from16 v7, p4

    move-object/from16 v6, v19

    move-object/from16 v8, v23

    .line 568
    :try_start_eb
    invoke-direct/range {v1 .. v8}, Lcom/android/server/art/ArtManagerLocal;->maybeDexoptPackagesSupplementaryPass(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/model/DexoptResult;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v0
    :try_end_ef
    .catchall {:try_start_eb .. :try_end_ef} :catchall_f7

    move-object/from16 v19, v6

    if-eqz v0, :cond_fc

    .line 575
    :try_start_f3
    invoke-interface {v11, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f6
    .catchall {:try_start_f3 .. :try_end_f6} :catchall_60

    goto :goto_fc

    :catchall_f7
    move-exception v0

    move-object/from16 v19, v6

    goto/16 :goto_61

    :cond_fc
    :goto_fc
    if-eqz v22, :cond_104

    .line 579
    :try_start_fe
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_104

    :catchall_102
    move-exception v0

    goto :goto_11c

    .line 580
    :cond_104
    :goto_104
    iget-object v0, v1, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 581
    invoke-interface/range {v19 .. v19}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-object v11

    :goto_111
    if-eqz v22, :cond_11b

    .line 550
    :try_start_113
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_116
    .catchall {:try_start_113 .. :try_end_116} :catchall_117

    goto :goto_11b

    :catchall_117
    move-exception v0

    :try_start_118
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11b
    :goto_11b
    throw v2
    :try_end_11c
    .catchall {:try_start_118 .. :try_end_11c} :catchall_102

    .line 580
    :goto_11c
    iget-object v1, v1, Lcom/android/server/art/ArtManagerLocal;->mCleanupLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 581
    invoke-interface/range {v19 .. v19}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 582
    throw v0
.end method

.method public dump(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 5

    .line 1125
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v0

    .line 1126
    :try_start_6
    new-instance v1, Lcom/android/server/art/DumpHelper;

    invoke-direct {v1, p0}, Lcom/android/server/art/DumpHelper;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    invoke-virtual {v1, p1, p2}, Lcom/android/server/art/DumpHelper;->dump(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_14

    if-eqz v0, :cond_13

    .line 1127
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V

    :cond_13
    return-void

    :catchall_14
    move-exception p0

    if-eqz v0, :cond_1f

    .line 1125
    :try_start_17
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f
    :goto_1f
    throw p0
.end method

.method public dumpAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;Z)Landroid/os/ParcelFileDescriptor;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;
        }
    .end annotation

    .line 802
    new-instance v0, Lcom/android/server/art/MergeProfileOptions;

    invoke-direct {v0}, Lcom/android/server/art/MergeProfileOptions;-><init>()V

    xor-int/lit8 v1, p4, 0x1

    .line 803
    iput-boolean v1, v0, Lcom/android/server/art/MergeProfileOptions;->dumpOnly:Z

    .line 804
    iput-boolean p4, v0, Lcom/android/server/art/MergeProfileOptions;->dumpClassesAndMethods:Z

    .line 805
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/art/ArtManagerLocal;->snapshotOrDumpAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public dumpPackage(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V
    .registers 6

    .line 1142
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v0

    .line 1143
    :try_start_6
    new-instance v1, Lcom/android/server/art/DumpHelper;

    invoke-direct {v1, p0}, Lcom/android/server/art/DumpHelper;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    .line 1144
    invoke-static {p2, p3}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p0

    .line 1143
    invoke-virtual {v1, p1, p2, p0}, Lcom/android/server/art/DumpHelper;->dumpPackage(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_18

    if-eqz v0, :cond_17

    .line 1145
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V

    :cond_17
    return-void

    :catchall_18
    move-exception p0

    if-eqz v0, :cond_23

    .line 1142
    :try_start_1b
    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    :goto_23
    throw p0
.end method

.method public flushProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Z
    .registers 11

    .line 1373
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p1

    .line 1374
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1375
    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getActivityManager()Landroid/app/ActivityManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/art/Utils;->getRunningProcessInfoForPackage(Landroid/app/ActivityManager;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object v0

    .line 1377
    :try_start_e
    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v1
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_14} :catch_a8

    .line 1379
    :try_start_14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x1

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 1380
    iget v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    .line 1381
    invoke-static {v4}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    const/4 v5, 0x0

    .line 1382
    invoke-static {v5}, Lcom/android/server/art/PrimaryDexUtils;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1380
    invoke-static {v4, p2, v5}, Lcom/android/server/art/AidlUtils;->buildPrimaryCurProfilePath(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    move-result-object v4

    .line 1383
    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1384
    invoke-virtual {v5}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v5

    iget v6, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-interface {v5, v4, v6}, Lcom/android/server/art/IArtd;->initProfileSaveNotification(Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;I)Lcom/android/server/art/IArtdNotification;

    move-result-object v4

    .line 1387
    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/ArtManagerLocal$Injector;->getActivityManager()Landroid/app/ActivityManager;

    move-result-object v5

    invoke-static {v5, p1}, Lcom/android/server/art/Utils;->getRunningProcessInfoForPackage(Landroid/app/ActivityManager;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object v5

    .line 1388
    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda2;

    invoke-direct {v6, v3}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda2;-><init>(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 1389
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v5
    :try_end_5b
    .catchall {:try_start_14 .. :try_end_5b} :catchall_6f

    if-nez v5, :cond_5e

    goto :goto_19

    .line 1396
    :cond_5e
    :try_start_5e
    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    iget v6, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    sget v7, Landroid/system/OsConstants;->SIGUSR1:I

    invoke-virtual {v5, v6, v7}, Lcom/android/server/art/ArtManagerLocal$Injector;->kill(II)V

    const/16 v5, 0x3e8

    .line 1397
    invoke-interface {v4, v5}, Lcom/android/server/art/IArtdNotification;->wait(I)Z

    move-result v3
    :try_end_6d
    .catch Landroid/system/ErrnoException; {:try_start_5e .. :try_end_6d} :catch_71
    .catch Landroid/os/ServiceSpecificException; {:try_start_5e .. :try_end_6d} :catch_71
    .catchall {:try_start_5e .. :try_end_6d} :catchall_6f

    and-int/2addr v2, v3

    goto :goto_19

    :catchall_6f
    move-exception p0

    goto :goto_9d

    :catch_71
    move-exception v4

    .line 1399
    :try_start_72
    instance-of v5, v4, Landroid/system/ErrnoException;

    if-eqz v5, :cond_80

    move-object v5, v4

    check-cast v5, Landroid/system/ErrnoException;

    .line 1400
    iget v5, v5, Landroid/system/ErrnoException;->errno:I

    sget v6, Landroid/system/OsConstants;->ESRCH:I

    if-ne v5, v6, :cond_80

    goto :goto_19

    .line 1404
    :cond_80
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to flush profile on pid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_96
    .catchall {:try_start_72 .. :try_end_96} :catchall_6f

    goto :goto_19

    :cond_97
    if-eqz v1, :cond_9c

    .line 1408
    :try_start_99
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_9c
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_9c} :catch_a8

    :cond_9c
    return v2

    :goto_9d
    if-eqz v1, :cond_a7

    .line 1377
    :try_start_9f
    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a3

    goto :goto_a7

    :catchall_a3
    move-exception p1

    :try_start_a4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a7
    :goto_a7
    throw p0
    :try_end_a8
    .catch Landroid/os/RemoteException; {:try_start_a4 .. :try_end_a8} :catch_a8

    :catch_a8
    move-exception p0

    .line 1409
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getArtManagedFileStats(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/ArtManagedFileStats;
    .registers 21

    move-object/from16 v0, p0

    .line 1159
    invoke-static/range {p1 .. p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v1

    .line 1160
    invoke-static {v1}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 1162
    :try_start_a
    iget-object v3, v0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v3
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_10} :catch_ff

    .line 1166
    :try_start_10
    iget-object v4, v0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v4}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v4

    .line 1168
    iget-object v5, v0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 1169
    invoke-virtual {v5}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v5, v6, v1, v2}, Lcom/android/server/art/ArtFileManager;->getUsableArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/art/ArtFileManager$UsableArtifactLists;

    move-result-object v5

    .line 1170
    invoke-virtual {v5}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide/16 v7, 0x0

    move-wide v9, v7

    :goto_2d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_43

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/art/ArtifactsPath;

    .line 1171
    invoke-interface {v4, v11}, Lcom/android/server/art/IArtd;->getArtifactsSize(Lcom/android/server/art/ArtifactsPath;)J

    move-result-wide v11

    add-long/2addr v9, v11

    goto :goto_2d

    :catchall_3f
    move-exception v0

    move-object v1, v0

    goto/16 :goto_f4

    .line 1173
    :cond_43
    invoke-virtual {v5}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/art/VdexPath;

    .line 1174
    invoke-interface {v4, v11}, Lcom/android/server/art/IArtd;->getVdexFileSize(Lcom/android/server/art/VdexPath;)J

    move-result-wide v11

    add-long/2addr v9, v11

    goto :goto_4b

    .line 1176
    :cond_5d
    invoke-virtual {v5}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_65
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_77

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/art/RuntimeArtifactsPath;

    .line 1177
    invoke-interface {v4, v11}, Lcom/android/server/art/IArtd;->getRuntimeArtifactsSize(Lcom/android/server/art/RuntimeArtifactsPath;)J

    move-result-wide v11

    add-long/2addr v9, v11

    goto :goto_65

    .line 1179
    :cond_77
    invoke-virtual {v5}, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-wide v12, v9

    :goto_80
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_92

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    .line 1181
    invoke-interface {v4, v6}, Lcom/android/server/art/IArtd;->getSdmFileSize(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)J

    move-result-wide v9

    add-long/2addr v12, v9

    goto :goto_80

    .line 1184
    :cond_92
    iget-object v0, v0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v0

    .line 1185
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v5

    const/4 v6, 0x1

    .line 1186
    invoke-virtual {v5, v6}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v5

    .line 1187
    invoke-virtual {v5, v6}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v5

    .line 1188
    invoke-virtual {v5, v6}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v5

    .line 1189
    invoke-virtual {v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object v5

    .line 1184
    invoke-virtual {v0, v1, v2, v5}, Lcom/android/server/art/ArtFileManager;->getProfiles(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Lcom/android/server/art/ArtFileManager$ProfileLists;

    move-result-object v0

    .line 1190
    invoke-virtual {v0}, Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-wide v14, v7

    :goto_ba
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/ProfilePath;

    .line 1191
    invoke-interface {v4, v2}, Lcom/android/server/art/IArtd;->getProfileSize(Lcom/android/server/art/ProfilePath;)J

    move-result-wide v5

    add-long/2addr v14, v5

    goto :goto_ba

    .line 1193
    :cond_cc
    invoke-virtual {v0}, Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-wide/from16 v16, v7

    :goto_d6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/ProfilePath;

    .line 1194
    invoke-interface {v4, v1}, Lcom/android/server/art/IArtd;->getProfileSize(Lcom/android/server/art/ProfilePath;)J

    move-result-wide v1

    add-long v16, v16, v1

    goto :goto_d6

    .line 1197
    :cond_e9
    new-instance v11, Lcom/android/server/art/model/ArtManagedFileStats;

    invoke-direct/range {v11 .. v17}, Lcom/android/server/art/model/ArtManagedFileStats;-><init>(JJJ)V
    :try_end_ee
    .catchall {:try_start_10 .. :try_end_ee} :catchall_3f

    if-eqz v3, :cond_f3

    .line 1198
    :try_start_f0
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_f3
    .catch Landroid/os/RemoteException; {:try_start_f0 .. :try_end_f3} :catch_ff

    :cond_f3
    return-object v11

    :goto_f4
    if-eqz v3, :cond_fe

    .line 1162
    :try_start_f6
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_f9
    .catchall {:try_start_f6 .. :try_end_f9} :catchall_fa

    goto :goto_fe

    :catchall_fa
    move-exception v0

    :try_start_fb
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_fe
    :goto_fe
    throw v1
    :try_end_ff
    .catch Landroid/os/RemoteException; {:try_start_fb .. :try_end_ff} :catch_ff

    :catch_ff
    move-exception v0

    .line 1199
    invoke-static {v0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 1200
    new-instance v1, Lcom/android/server/art/model/ArtManagedFileStats;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v2, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/model/ArtManagedFileStats;-><init>(JJJ)V

    return-object v1
.end method

.method getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;
    .registers 1

    .line 1422
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    return-object p0
.end method

.method public getBatchDexoptParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/BatchDexoptParams;
    .registers 12

    .line 510
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->getDefaultPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 511
    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    invoke-direct {v0, p2}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v0

    .line 512
    new-instance v6, Lcom/android/server/art/model/BatchDexoptParams$Builder;

    invoke-direct {v6, v5, v0}, Lcom/android/server/art/model/BatchDexoptParams$Builder;-><init>(Ljava/util/List;Lcom/android/server/art/model/DexoptParams;)V

    .line 513
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 514
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/Config;->getBatchDexoptStartCallback()Lcom/android/server/art/model/Config$Callback;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 516
    invoke-virtual {v2}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object p0

    new-instance v1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;

    move-object v3, p1

    move-object v4, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V

    invoke-static {p0, v1}, Lcom/android/server/art/Utils;->executeAndWait(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    goto :goto_33

    :cond_32
    move-object v4, p2

    .line 521
    :goto_33
    invoke-virtual {v6}, Lcom/android/server/art/model/BatchDexoptParams$Builder;->build()Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object p0

    .line 522
    invoke-virtual {p0}, Lcom/android/server/art/model/BatchDexoptParams;->getDexoptParams()Lcom/android/server/art/model/DexoptParams;

    move-result-object p1

    .line 523
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-static {p2}, Lcom/android/server/art/Utils;->check(Z)V

    .line 524
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptParams;->getSplitName()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_66

    .line 525
    const-string p0, "`setSplitName` is not supported in `BatchDexoptStartCallback`. The value is ignored"

    invoke-static {p0}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;)V

    .line 527
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptParams;->toBuilder()Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/art/model/DexoptParams$Builder;->setSplitName(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object p0

    invoke-virtual {v6, p0}, Lcom/android/server/art/model/BatchDexoptParams$Builder;->setDexoptParams(Lcom/android/server/art/model/DexoptParams;)Lcom/android/server/art/model/BatchDexoptParams$Builder;

    move-result-object p0

    .line 528
    invoke-virtual {p0}, Lcom/android/server/art/model/BatchDexoptParams$Builder;->build()Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object p0

    :cond_66
    return-object p0
.end method

.method public getDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus;
    .registers 4

    .line 265
    invoke-static {}, Lcom/android/server/art/model/ArtFlags;->defaultGetStatusFlags()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/art/ArtManagerLocal;->getDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;I)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p0

    return-object p0
.end method

.method public getDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;I)Lcom/android/server/art/model/DexoptStatus;
    .registers 15

    and-int/lit8 v0, p3, 0x1

    if-nez v0, :cond_11

    and-int/lit8 v1, p3, 0x2

    if-eqz v1, :cond_9

    goto :goto_11

    .line 279
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Nothing to check"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 282
    :cond_11
    :goto_11
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p2

    .line 283
    invoke-static {p2}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    .line 284
    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 285
    invoke-virtual {v2}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtFileManager()Lcom/android/server/art/ArtFileManager;

    move-result-object v2

    .line 286
    invoke-static {}, Lcom/android/server/art/ArtFileManager$Options;->builder()Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_29

    move v0, v5

    goto :goto_2a

    :cond_29
    move v0, v4

    .line 287
    :goto_2a
    invoke-virtual {v3, v0}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_33

    move v4, v5

    .line 288
    :cond_33
    invoke-virtual {v0, v4}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object p3

    .line 289
    invoke-virtual {p3, v5}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeObsoleteClcs(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object p3

    .line 290
    invoke-virtual {p3}, Lcom/android/server/art/ArtFileManager$Options$Builder;->build()Lcom/android/server/art/ArtFileManager$Options;

    move-result-object p3

    .line 285
    invoke-virtual {v2, p1, p2, v1, p3}, Lcom/android/server/art/ArtFileManager;->getDexAndAbis(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/ArtFileManager$Options;)Ljava/util/List;

    move-result-object p1

    .line 292
    :try_start_43
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object p2
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_49} :catch_c5

    .line 293
    :try_start_49
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 295
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_52
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 296
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/art/model/DetailedDexInfo;

    .line 297
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/android/server/art/Utils$Abi;
    :try_end_67
    .catchall {:try_start_49 .. :try_end_67} :catchall_99

    .line 299
    :try_start_67
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    .line 300
    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v6

    .line 299
    invoke-interface {v0, v4, v5, v6}, Lcom/android/server/art/IArtd;->getDexoptStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/GetDexoptStatusResult;

    move-result-object v0

    .line 301
    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v4

    instance-of v5, v2, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    .line 302
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v6

    .line 303
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/android/server/art/GetDexoptStatusResult;->compilerFilter:Ljava/lang/String;

    iget-object v9, v0, Lcom/android/server/art/GetDexoptStatusResult;->compilationReason:Ljava/lang/String;

    iget-object v10, v0, Lcom/android/server/art/GetDexoptStatusResult;->locationDebugString:Ljava/lang/String;

    .line 301
    invoke-static/range {v4 .. v10}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->create(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_98
    .catch Landroid/os/ServiceSpecificException; {:try_start_67 .. :try_end_98} :catch_9c
    .catchall {:try_start_67 .. :try_end_98} :catchall_99

    goto :goto_52

    :catchall_99
    move-exception v0

    move-object p0, v0

    goto :goto_c9

    :catch_9c
    move-exception v0

    .line 306
    :try_start_9d
    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v4

    instance-of v5, v2, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    .line 307
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v6

    .line 308
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v7

    const-string v8, "error"

    const-string v9, "error"

    invoke-virtual {v0}, Landroid/os/ServiceSpecificException;->getMessage()Ljava/lang/String;

    move-result-object v10

    .line 306
    invoke-static/range {v4 .. v10}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->create(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_52

    .line 312
    :cond_bb
    invoke-static {p3}, Lcom/android/server/art/model/DexoptStatus;->create(Ljava/util/List;)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p0
    :try_end_bf
    .catchall {:try_start_9d .. :try_end_bf} :catchall_99

    if-eqz p2, :cond_c8

    .line 313
    :try_start_c1
    invoke-virtual {p2}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_c4
    .catch Landroid/os/RemoteException; {:try_start_c1 .. :try_end_c4} :catch_c5

    goto :goto_c8

    :catch_c5
    move-exception v0

    move-object p0, v0

    goto :goto_d5

    :cond_c8
    :goto_c8
    return-object p0

    :goto_c9
    if-eqz p2, :cond_d4

    .line 292
    :try_start_cb
    invoke-virtual {p2}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    goto :goto_d4

    :catchall_cf
    move-exception v0

    move-object p2, v0

    :try_start_d1
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d4
    :goto_d4
    throw p0
    :try_end_d5
    .catch Landroid/os/RemoteException; {:try_start_d1 .. :try_end_d5} :catch_c5

    .line 314
    :goto_d5
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 315
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 316
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_113

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/util/Pair;

    .line 317
    iget-object v0, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/art/model/DetailedDexInfo;

    .line 318
    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/art/Utils$Abi;

    .line 319
    invoke-interface {v0}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v1

    instance-of v2, v0, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    .line 320
    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v3

    invoke-virtual {p3}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v4

    const-string v6, "error"

    .line 321
    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v7

    .line 319
    const-string v5, "error"

    invoke-static/range {v1 .. v7}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->create(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e1

    .line 323
    :cond_113
    invoke-static {p2}, Lcom/android/server/art/model/DexoptStatus;->create(Ljava/util/List;)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p0

    return-object p0
.end method

.method getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;
    .registers 1

    .line 1433
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    return-object p0
.end method

.method public getRunningBackgroundDexoptJob()Ljava/util/concurrent/CompletableFuture;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/android/server/art/BackgroundDexoptJob$Result;",
            ">;"
        }
    .end annotation

    .line 722
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob;->get()Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0
.end method

.method public handleShellCommand(Landroid/os/Binder;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 8

    move-object v0, p0

    .line 199
    new-instance p0, Lcom/android/server/art/ArtShellCommand;

    iget-object v1, v0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;-><init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal;)V

    .line 200
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p3

    .line 201
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p4

    .line 200
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public onApexStaged([Ljava/lang/String;)V
    .registers 2

    .line 1110
    const-string p1, "onApexStaged"

    invoke-static {p1}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    .line 1111
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->onUpdateReady(Ljava/lang/String;)V

    return-void
.end method

.method public onBoot(Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/art/model/OperationProgress;",
            ">;)V"
        }
    .end annotation

    .line 942
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBoot: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    .line 943
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v2

    .line 944
    :try_start_1e
    const-string v0, "boot-after-ota"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_34

    const-string v0, "boot-after-mainline-update"

    .line 945
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_117

    goto :goto_34

    :catchall_30
    move-exception v0

    move-object p0, v0

    goto/16 :goto_13a

    .line 946
    :cond_34
    :goto_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_f8

    .line 947
    new-instance v3, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 948
    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v3, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V
    :try_end_48
    .catchall {:try_start_1e .. :try_end_48} :catchall_30

    const/4 v4, 0x3

    const-wide/16 v5, 0x0

    .line 949
    :try_start_4b
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v7
    :try_end_51
    .catch Landroid/os/ServiceSpecificException; {:try_start_4b .. :try_end_51} :catch_c3
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_51} :catch_c1
    .catchall {:try_start_4b .. :try_end_51} :catchall_be

    .line 950
    :try_start_51
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 951
    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/IArtd;->checkPreRebootStagedFilesStatus()Lcom/android/server/art/PreRebootStagedFilesStatus;

    move-result-object v0

    if-nez v0, :cond_6a

    const/4 v0, 0x2

    .line 955
    invoke-virtual {v3, v0, v5, v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 957
    const-string v0, "commitPreRebootStagedFiles missing staged files"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    goto :goto_b8

    :catchall_67
    move-exception v0

    move-object v8, v0

    goto :goto_cd

    .line 958
    :cond_6a
    iget-boolean v8, v0, Lcom/android/server/art/PreRebootStagedFilesStatus;->isCommittable:Z

    if-nez v8, :cond_9b

    .line 980
    iget-object v8, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 982
    invoke-virtual {v8}, Lcom/android/server/art/ArtManagerLocal$Injector;->getCurrentTimeMillis()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/android/server/art/PreRebootStagedFilesStatus;->createdAtMillis:J

    sub-long/2addr v8, v10

    const/4 v10, 0x5

    .line 980
    invoke-virtual {v3, v10, v8, v9}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 983
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Staged files discarded: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/server/art/PreRebootStagedFilesStatus;->reason:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 984
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/IArtd;->cleanUpPreRebootStagedFiles()V

    goto :goto_b8

    .line 992
    :cond_9b
    iget-object v8, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    .line 994
    invoke-virtual {v8}, Lcom/android/server/art/ArtManagerLocal$Injector;->getCurrentTimeMillis()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/android/server/art/PreRebootStagedFilesStatus;->createdAtMillis:J

    sub-long/2addr v8, v10

    .line 992
    invoke-virtual {v3, v1, v8, v9}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 995
    iput-boolean v1, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    .line 997
    iput-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    .line 998
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/IArtd;->deletePreRebootStagedMetadata()V

    const/4 v0, 0x0

    .line 999
    invoke-direct {p0, v2, v0}, Lcom/android/server/art/ArtManagerLocal;->commitPreRebootStagedFiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Z)V
    :try_end_b8
    .catchall {:try_start_51 .. :try_end_b8} :catchall_67

    :goto_b8
    if-eqz v7, :cond_c5

    .line 1001
    :try_start_ba
    invoke-virtual {v7}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_bd
    .catch Landroid/os/ServiceSpecificException; {:try_start_ba .. :try_end_bd} :catch_c3
    .catch Landroid/os/RemoteException; {:try_start_ba .. :try_end_bd} :catch_c1
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    goto :goto_c5

    :catchall_be
    move-exception v0

    move-object p1, v0

    goto :goto_f0

    :catch_c1
    move-exception v0

    goto :goto_d8

    :catch_c3
    move-exception v0

    goto :goto_e3

    .line 1010
    :cond_c5
    :goto_c5
    :try_start_c5
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    if-nez v0, :cond_f8

    .line 1012
    :goto_c9
    invoke-virtual {v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->reportAsync()V
    :try_end_cc
    .catchall {:try_start_c5 .. :try_end_cc} :catchall_30

    goto :goto_f8

    :goto_cd
    if-eqz v7, :cond_d7

    .line 949
    :try_start_cf
    invoke-virtual {v7}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_d3

    goto :goto_d7

    :catchall_d3
    move-exception v0

    :try_start_d4
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d7
    :goto_d7
    throw v8
    :try_end_d8
    .catch Landroid/os/ServiceSpecificException; {:try_start_d4 .. :try_end_d8} :catch_c3
    .catch Landroid/os/RemoteException; {:try_start_d4 .. :try_end_d8} :catch_c1
    .catchall {:try_start_d4 .. :try_end_d8} :catchall_be

    .line 1006
    :goto_d8
    :try_start_d8
    invoke-virtual {v3, v4, v5, v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 1008
    invoke-static {v0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V
    :try_end_de
    .catchall {:try_start_d8 .. :try_end_de} :catchall_be

    .line 1010
    :try_start_de
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;
    :try_end_e0
    .catchall {:try_start_de .. :try_end_e0} :catchall_30

    if-nez v0, :cond_f8

    goto :goto_c9

    .line 1002
    :goto_e3
    :try_start_e3
    invoke-virtual {v3, v4, v5, v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 1004
    const-string v4, "Failed to check Pre-reboot staged files status"

    invoke-static {v4, v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_eb
    .catchall {:try_start_e3 .. :try_end_eb} :catchall_be

    .line 1010
    :try_start_eb
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    if-nez v0, :cond_f8

    goto :goto_c9

    :goto_f0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mStatsAfterRebootSession:Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    if-nez p0, :cond_f7

    .line 1012
    invoke-virtual {v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->reportAsync()V

    .line 1014
    :cond_f7
    throw p1

    .line 1017
    :cond_f8
    :goto_f8
    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_fb
    .catchall {:try_start_eb .. :try_end_fb} :catchall_30

    .line 1018
    :try_start_fb
    const-string v0, "sys.boot.reason"

    .line 1019
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda10;

    invoke-direct {v4}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda10;-><init>()V

    .line 1020
    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    .line 1021
    monitor-exit v3
    :try_end_117
    .catchall {:try_start_fb .. :try_end_117} :catchall_136

    .line 1023
    :cond_117
    :try_start_117
    new-instance v4, Landroid/os/CancellationSignal;

    invoke-direct {v4}, Landroid/os/CancellationSignal;-><init>()V

    if-eqz p3, :cond_12b

    .line 1024
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, p3}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p3

    :goto_126
    move-object v1, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    goto :goto_12d

    :cond_12b
    const/4 p3, 0x0

    goto :goto_126

    .line 1023
    :goto_12d
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;)Ljava/util/Map;
    :try_end_130
    .catchall {:try_start_117 .. :try_end_130} :catchall_30

    if-eqz v2, :cond_135

    .line 1025
    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    :cond_135
    return-void

    :catchall_136
    move-exception v0

    move-object p0, v0

    .line 1021
    :try_start_138
    monitor-exit v3
    :try_end_139
    .catchall {:try_start_138 .. :try_end_139} :catchall_136

    :try_start_139
    throw p0
    :try_end_13a
    .catchall {:try_start_139 .. :try_end_13a} :catchall_30

    :goto_13a
    if-eqz v2, :cond_145

    .line 943
    :try_start_13c
    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_13f
    .catchall {:try_start_13c .. :try_end_13f} :catchall_140

    goto :goto_145

    :catchall_140
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_145
    :goto_145
    throw p0
.end method

.method public printShellCommandHelp(Ljava/io/PrintWriter;)V
    .registers 2

    .line 207
    invoke-static {p1}, Lcom/android/server/art/ArtShellCommand;->printHelp(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public removeDexoptDoneCallback(Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V
    .registers 2

    .line 763
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/art/model/Config;->removeDexoptDoneCallback(Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V

    return-void
.end method

.method public resetDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;
    .registers 6

    .line 435
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->deleteDexoptArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DeleteResult;

    .line 436
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->clearAppProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V

    .line 439
    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    const-string v1, "install"

    invoke-direct {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    const-string v1, "verify"

    .line 440
    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    .line 441
    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v0

    .line 442
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public scheduleBackgroundDexoptJob()I
    .registers 2

    .line 644
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, v0}, Lcom/android/server/art/BackgroundDexoptJob;->schedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)I

    move-result p0

    return p0
.end method

.method public setAdjustCompilerFilterCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;)V
    .registers 3

    .line 1212
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/model/Config;->setAdjustCompilerFilterCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;)V

    return-void
.end method

.method public setBatchDexoptStartCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;)V
    .registers 3

    .line 597
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/model/Config;->setBatchDexoptStartCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;)V

    return-void
.end method

.method public setScheduleBackgroundDexoptJobCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;)V
    .registers 3

    .line 670
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/model/Config;->setScheduleBackgroundDexoptJobCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;)V

    return-void
.end method

.method public snapshotAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;
        }
    .end annotation

    .line 786
    new-instance v0, Lcom/android/server/art/MergeProfileOptions;

    invoke-direct {v0}, Lcom/android/server/art/MergeProfileOptions;-><init>()V

    const/4 v1, 0x1

    .line 787
    iput-boolean v1, v0, Lcom/android/server/art/MergeProfileOptions;->forceMerge:Z

    .line 788
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/art/ArtManagerLocal;->snapshotOrDumpAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public snapshotBootImageProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)Landroid/os/ParcelFileDescriptor;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;
        }
    .end annotation

    .line 881
    invoke-static {}, Lcom/android/server/art/Constants;->isBootImageProfilingEnabled()Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 885
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 888
    const-string v1, "android"

    const-string v2, "primary"

    invoke-static {v1, v2}, Lcom/android/server/art/AidlUtils;->buildProfilePathForPrimaryRefAsInput(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 891
    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtManagerLocal$Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_25
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    .line 892
    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    invoke-static {v5, v1, v2}, Lcom/android/server/art/AidlUtils;->buildProfilePathForPrimaryCur(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 897
    :cond_3d
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object p1

    new-instance v1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/art/ArtManagerLocal;Ljava/util/List;)V

    invoke-interface {p1, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 909
    const-string v5, "android"

    const-string v6, "primary"

    const/16 v7, 0x3e8

    const/16 v8, 0x3e8

    invoke-static/range {v5 .. v10}, Lcom/android/server/art/AidlUtils;->buildOutputProfileForPrimary(Ljava/lang/String;Ljava/lang/String;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object p1

    .line 913
    sget-object v1, Lcom/android/server/art/ArtManagerLocal;->CLASSPATHS_FOR_BOOT_IMAGE_PROFILE:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda7;-><init>()V

    .line 914
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda8;-><init>()V

    .line 915
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda9;-><init>()V

    .line 916
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 917
    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 919
    new-instance v2, Lcom/android/server/art/MergeProfileOptions;

    invoke-direct {v2}, Lcom/android/server/art/MergeProfileOptions;-><init>()V

    .line 920
    iput-boolean v4, v2, Lcom/android/server/art/MergeProfileOptions;->forceMerge:Z

    .line 921
    iput-boolean v4, v2, Lcom/android/server/art/MergeProfileOptions;->forBootImage:Z

    .line 923
    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/ArtManagerLocal$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v3

    .line 924
    :try_start_8b
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/android/server/art/ArtManagerLocal;->mergeProfilesAndGetFd(Ljava/util/List;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0
    :try_end_8f
    .catchall {:try_start_8b .. :try_end_8f} :catchall_95

    if-eqz v3, :cond_94

    .line 925
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V

    :cond_94
    return-object p0

    :catchall_95
    move-exception v0

    move-object p0, v0

    if-eqz v3, :cond_a2

    .line 923
    :try_start_99
    invoke-virtual {v3}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a2

    :catchall_9d
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a2
    :goto_a2
    throw p0

    .line 882
    :cond_a3
    new-instance p0, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;

    const-string p1, "Boot image profiling not enabled"

    invoke-direct {p0, p1}, Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public startBackgroundDexoptJob()V
    .registers 2

    .line 700
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, v0}, Lcom/android/server/art/BackgroundDexoptJob;->start(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method

.method public startBackgroundDexoptJobAndReturnFuture()Ljava/util/concurrent/CompletableFuture;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/android/server/art/BackgroundDexoptJob$Result;",
            ">;"
        }
    .end annotation

    .line 711
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, v0}, Lcom/android/server/art/BackgroundDexoptJob;->start(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0
.end method

.method systemReady()V
    .registers 6

    .line 1037
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJobLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1038
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "systemReady: mShouldCommitPreRebootStagedFiles="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mShouldRunPostUnattendedRebootJob="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    .line 1042
    iget-boolean v1, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldCommitPreRebootStagedFiles:Z

    if-nez v1, :cond_2e

    iget-boolean v1, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    if-eqz v1, :cond_43

    goto :goto_2e

    :catchall_2c
    move-exception p0

    goto :goto_5e

    .line 1043
    :cond_2e
    :goto_2e
    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$1;

    invoke-direct {v2, p0}, Lcom/android/server/art/ArtManagerLocal$1;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1078
    :cond_43
    iget-boolean v1, p0, Lcom/android/server/art/ArtManagerLocal;->mShouldRunPostUnattendedRebootJob:Z

    if-eqz v1, :cond_5c

    .line 1079
    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtManagerLocal$2;

    invoke-direct {v2, p0}, Lcom/android/server/art/ArtManagerLocal$2;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    new-instance p0, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-direct {p0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1093
    :cond_5c
    monitor-exit v0

    return-void

    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_3 .. :try_end_5f} :catchall_2c

    throw p0
.end method

.method public unscheduleBackgroundDexoptJob()V
    .registers 2

    .line 661
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal;->mInjector:Lcom/android/server/art/ArtManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, v0}, Lcom/android/server/art/BackgroundDexoptJob;->unschedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)V

    return-void
.end method
