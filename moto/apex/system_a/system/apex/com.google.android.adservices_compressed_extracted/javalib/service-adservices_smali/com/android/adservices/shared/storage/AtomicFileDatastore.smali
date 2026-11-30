.class public final Lcom/android/adservices/shared/storage/AtomicFileDatastore;
.super Ljava/lang/Object;
.source "AtomicFileDatastore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;,
        Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;,
        Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;
    }
.end annotation


# static fields
.field public static final DUMP_ARGS_INCLUDE_CONTENTS_ONLY:[Ljava/lang/String;


# instance fields
.field private final mAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

.field private final mAtomicFile:Landroid/util/AtomicFile;

.field private final mDatastoreVersion:I

.field private final mLocalMap:Ljava/util/Map;

.field private mPreviousStoredVersion:I

.field private final mReadLock:Ljava/util/concurrent/locks/Lock;

.field private final mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private final mVersionKey:Ljava/lang/String;

.field private final mWriteLock:Ljava/util/concurrent/locks/Lock;


# direct methods
.method public static synthetic $r8$lambda$GMggfsfJCjxuZ_BXoGrbPnjYFbE(Ljava/lang/Object;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 468
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_tv1SgcquGqgolAYQQduwTo6PgM(Ljava/lang/Object;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 528
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rCnTQjENSk20_Y98Yb9CQDbHA9w(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 671
    const-string v0, "%s%s: %s\n"

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method static bridge synthetic -$$Nest$smcheckValidKey(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcheckValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 77
    const-string v0, "--include_contents"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->DUMP_ARGS_INCLUDE_CONTENTS_ONLY:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/util/AtomicFile;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V
    .registers 7

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 84
    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    .line 85
    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    .line 88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    .line 107
    const-string v0, "atomicFile cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/util/AtomicFile;

    iput-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 108
    const-string p1, "datastoreVersion must not be negative"

    .line 109
    invoke-static {p2, p1}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mDatastoreVersion:I

    .line 111
    const-string p1, "versionKey"

    invoke-static {p1, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    .line 112
    const-string p1, "adServicesErrorLogger cannot be null"

    .line 113
    invoke-static {p4, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p4, Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    iput-object p4, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V
    .registers 6

    .line 98
    new-instance v0, Landroid/util/AtomicFile;

    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->validFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;-><init>(Landroid/util/AtomicFile;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V

    return-void
.end method

.method private addToBundle(Landroid/os/PersistableBundle;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 712
    const-string p0, "cannot add null key"

    invoke-static {p2, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 713
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cannot add null value for key "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 715
    instance-of p0, p3, Ljava/lang/Boolean;

    if-eqz p0, :cond_27

    .line 716
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void

    .line 717
    :cond_27
    instance-of p0, p3, Ljava/lang/Integer;

    if-eqz p0, :cond_35

    .line 718
    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-void

    .line 719
    :cond_35
    instance-of p0, p3, Ljava/lang/String;

    if-eqz p0, :cond_3f

    .line 720
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 722
    :cond_3f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to insert unsupported type: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " value for key: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static checkValid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_20

    .line 753
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    return-object p1

    .line 754
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " must not be empty"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 751
    :cond_20
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " must not be null"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static checkValidKey(Ljava/lang/String;)V
    .registers 2

    .line 746
    const-string v0, "key"

    invoke-static {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method private static checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5

    .line 761
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    .line 763
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 760
    const-string v2, "Value returned is not of %s type"

    invoke-static {v0, v2, v1}, Lcom/android/adservices/shared/util/Preconditions;->checkState(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 764
    invoke-virtual {p1, p0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private clearByFilter(Ljava/lang/Object;)V
    .registers 6

    .line 525
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 526
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 528
    :try_start_c
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 529
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {p0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1f} :catch_27
    .catchall {:try_start_c .. :try_end_1f} :catchall_25

    .line 538
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_25
    move-exception p1

    goto :goto_3d

    :catch_27
    move-exception v1

    .line 531
    :try_start_28
    const-string v2, "clearByFilter(): failed to clear keys for filter %s for file %s, reverting local map back to previous state."

    iget-object v3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 534
    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 531
    invoke-static {v2, p1}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 535
    iget-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 536
    throw v1
    :try_end_3d
    .catchall {:try_start_28 .. :try_end_3d} :catchall_25

    .line 538
    :goto_3d
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 539
    throw p1
.end method

.method private get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 4

    .line 383
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 387
    :try_start_8
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 388
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 389
    invoke-static {p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_20

    .line 393
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_20
    move-exception p1

    goto :goto_29

    :cond_22
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x0

    return-object p0

    :goto_29
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 394
    throw p1
.end method

.method private get(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5

    .line 434
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    .line 435
    const-string v0, "Default value must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 437
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 439
    :try_start_d
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 440
    iget-object p2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 441
    invoke-static {p1, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_25

    .line 445
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_25
    move-exception p1

    goto :goto_2d

    :cond_27
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p2

    :goto_2d
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 446
    throw p1
.end method

.method private static getSafeSetCopy(Ljava/util/Set;)Ljava/util/Set;
    .registers 2

    .line 742
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private keySetFilter(Ljava/lang/Object;)Ljava/util/Set;
    .registers 4

    .line 464
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 466
    :try_start_5
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    .line 467
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;)V

    .line 468
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda3;-><init>()V

    .line 469
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 470
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 466
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getSafeSetCopy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_35

    .line 472
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_35
    move-exception p1

    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 473
    throw p1
.end method

.method private put(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 240
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    .line 242
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 243
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 245
    :try_start_e
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    iget-object p2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {p0, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_18} :catch_20
    .catchall {:try_start_e .. :try_end_18} :catchall_1e

    .line 258
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_1e
    move-exception p1

    goto :goto_3e

    :catch_20
    move-exception p2

    .line 248
    :try_start_21
    const-string v1, "put(): failed to write to file %s, reverting value of %s on local map."

    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 250
    invoke-virtual {v2}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v2

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    .line 248
    invoke-static {v1, v2}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    if-nez v0, :cond_38

    .line 252
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3d

    .line 254
    :cond_38
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    :goto_3d
    throw p2
    :try_end_3e
    .catchall {:try_start_21 .. :try_end_3e} :catchall_1e

    .line 258
    :goto_3e
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 259
    throw p1
.end method

.method private putIfNew(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5

    .line 308
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    .line 309
    const-string v0, "valueType cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 312
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 314
    :try_start_d
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 316
    invoke-static {v0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1f

    .line 320
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_1f
    move-exception p1

    goto :goto_6c

    :cond_21
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 324
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 325
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_41

    .line 328
    :try_start_33
    invoke-static {v0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_37} :catch_3f
    .catchall {:try_start_33 .. :try_end_37} :catchall_3d

    .line 341
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_3d
    move-exception p1

    goto :goto_66

    :catch_3f
    move-exception p2

    goto :goto_51

    .line 330
    :cond_41
    :try_start_41
    iget-object p3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    iget-object p3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {p0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_4b} :catch_3f
    .catchall {:try_start_41 .. :try_end_4b} :catchall_3d

    .line 341
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p2

    .line 335
    :goto_51
    :try_start_51
    const-string p3, "putIfNew(): failed to write to file %s, removing key %s on local map."

    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 337
    invoke-virtual {v0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    .line 335
    invoke-static {p3, v0}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 338
    iget-object p3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    throw p2
    :try_end_66
    .catchall {:try_start_51 .. :try_end_66} :catchall_3d

    .line 341
    :goto_66
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 342
    throw p1

    .line 320
    :goto_6c
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 321
    throw p1
.end method

.method private readFromFile()V
    .registers 7

    const/4 v0, -0x1

    .line 172
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 173
    invoke-virtual {v2}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 174
    invoke-static {v1}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 176
    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mPreviousStoredVersion:I

    .line 177
    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->remove(Ljava/lang/String;)V

    .line 178
    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 179
    invoke-virtual {v1}, Landroid/os/PersistableBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 180
    iget-object v4, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-virtual {v1, v3}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3f
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_3f} :catch_5b
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_3f} :catch_40

    goto :goto_2a

    :catch_40
    move-exception v0

    goto :goto_43

    :cond_42
    return-void

    .line 189
    :goto_43
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Read from store file %s failed"

    invoke-static {v2, v1}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 190
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    const/16 v1, 0x17

    const/4 v2, 0x7

    invoke-interface {p0, v1, v2}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;->logError(II)V

    .line 193
    throw v0

    .line 183
    :catch_5b
    sget-boolean v1, Lcom/android/adservices/shared/util/LogUtil;->VERBOSE:Z

    if-eqz v1, :cond_64

    .line 184
    const-string v1, "File not found; continuing with clear database"

    invoke-static {v1}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;)I

    .line 186
    :cond_64
    iput v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mPreviousStoredVersion:I

    .line 187
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private static validFile(Ljava/io/File;)Ljava/io/File;
    .registers 4

    .line 731
    const-string v0, "file cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 732
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 733
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_10

    return-object p0

    .line 734
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parentPath doesn\'t exist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 735
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private writeToFile(Ljava/util/Map;)V
    .registers 6

    .line 139
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 140
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 142
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 143
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v1, v3, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->addToBundle(Landroid/os/PersistableBundle;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_12

    .line 147
    :cond_2c
    iget-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    iget v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mDatastoreVersion:I

    invoke-virtual {v1, p1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 148
    invoke-virtual {v1, v0}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 152
    :try_start_37
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p1

    .line 153
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 154
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0, p1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    move-exception v0

    if-eqz p1, :cond_52

    .line 157
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1, p1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 159
    :cond_52
    iget-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Write to file %s failed"

    invoke-static {v1, p1}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 160
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    const/16 p1, 0x16

    const/4 v1, 0x7

    invoke-interface {p0, p1, v1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;->logError(II)V

    .line 163
    throw v0
.end method


# virtual methods
.method public clear()V
    .registers 5

    .line 502
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 503
    sget-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_22

    .line 504
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    .line 506
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 504
    const-string v1, "Clearing all (%d) entries from datastore (%s)"

    invoke-static {v1, v0}, Lcom/android/adservices/shared/util/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 508
    :cond_22
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 510
    :try_start_29
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 511
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {p0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_33} :catch_3b
    .catchall {:try_start_29 .. :try_end_33} :catchall_39

    .line 520
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_39
    move-exception v0

    goto :goto_51

    :catch_3b
    move-exception v1

    .line 513
    :try_start_3c
    const-string v2, "clear(): failed to clear the file %s, reverting local map back to previous state."

    iget-object v3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 516
    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 513
    invoke-static {v2, v3}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 517
    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 518
    throw v1
    :try_end_51
    .catchall {:try_start_3c .. :try_end_51} :catchall_39

    .line 520
    :goto_51
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 521
    throw v0
.end method

.method public clearAllFalse()V
    .registers 2

    .line 563
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->clearByFilter(Ljava/lang/Object;)V

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 654
    iget v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mDatastoreVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%smDatastoreVersion: %d\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 655
    iget v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mPreviousStoredVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%smPreviousStoredVersion: %d\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 656
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%smVersionKey: %s\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 657
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%smAtomicFile: %s"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 658
    invoke-static {}, Lcom/android/adservices/jarjar/server/module/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 659
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->getLastModifiedTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, " (last modified at %d)\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    :cond_55
    const/4 v0, 0x0

    if-eqz p3, :cond_63

    .line 662
    aget-object p3, p3, v0

    const-string v1, "--include_contents"

    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_63

    const/4 v0, 0x1

    .line 663
    :cond_63
    iget-object p3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    .line 664
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s%d entries"

    invoke-virtual {p1, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    if-eqz v0, :cond_9a

    if-nez p3, :cond_7b

    goto :goto_9a

    .line 669
    :cond_7b
    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 670
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 671
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    new-instance p3, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda1;

    invoke-direct {p3, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$$ExternalSyntheticLambda1;-><init>(Ljava/io/PrintWriter;Ljava/lang/String;)V

    invoke-interface {p0, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void

    .line 666
    :cond_9a
    :goto_9a
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 354
    const-class v0, Ljava/lang/Boolean;

    invoke-direct {p0, p1, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .registers 4

    .line 406
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-class v0, Ljava/lang/Boolean;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->get(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getPreviousStoredVersion()I
    .registers 1

    .line 676
    iget p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mPreviousStoredVersion:I

    return p0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 378
    const-class v0, Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public initialize()V
    .registers 3

    .line 123
    sget-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_13

    .line 124
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Reading from store file: %s"

    invoke-static {v1, v0}, Lcom/android/adservices/shared/util/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 126
    :cond_13
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 128
    :try_start_18
    invoke-direct {p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->readFromFile()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_21

    .line 130
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_21
    move-exception v0

    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 131
    throw v0
.end method

.method public keySetFalse()Ljava/util/Set;
    .registers 2

    .line 491
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->keySetFilter(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public keySetTrue()Ljava/util/Set;
    .registers 2

    .line 482
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p0, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->keySetFilter(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .registers 3

    .line 208
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public putBooleanIfNew(Ljava/lang/String;Z)Z
    .registers 4

    .line 274
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-class v0, Ljava/lang/Boolean;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putIfNew(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 236
    invoke-direct {p0, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .registers 6

    .line 576
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->checkValidKey(Ljava/lang/String;)V

    .line 578
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 579
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 581
    :try_start_e
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {p0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_18} :catch_20
    .catchall {:try_start_e .. :try_end_18} :catchall_1e

    .line 592
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_1e
    move-exception p1

    goto :goto_38

    :catch_20
    move-exception v1

    .line 584
    :try_start_21
    const-string v2, "remove(): failed to remove key %s in file %s, adding it back"

    iget-object v3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 586
    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 584
    invoke-static {v2, v3}, Lcom/android/adservices/shared/util/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    if-eqz v0, :cond_37

    .line 588
    iget-object v2, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    :cond_37
    throw v1
    :try_end_38
    .catchall {:try_start_21 .. :try_end_38} :catchall_1e

    .line 592
    :goto_38
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 593
    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 686
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AtomicFileDatastore[path="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 688
    invoke-virtual {v1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    .line 689
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mDatastoreVersion:I

    .line 690
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", previousVersion="

    .line 691
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mPreviousStoredVersion:I

    .line 692
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", versionKey="

    .line 693
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mVersionKey:Ljava/lang/String;

    .line 694
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", entries="

    .line 695
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 698
    :try_start_3c
    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_54

    .line 700
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/16 p0, 0x5d

    .line 702
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_54
    move-exception v0

    .line 700
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mReadLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 701
    throw v0
.end method

.method public update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V
    .registers 4

    .line 636
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 638
    :try_start_5
    new-instance v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;

    iget-object v1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;-><init>(Ljava/util/Map;)V

    .line 639
    invoke-interface {p1, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;->apply(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V

    .line 642
    invoke-virtual {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->isChanged()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 643
    invoke-static {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->-$$Nest$fgetmUpdatedCachedData(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;)Ljava/util/Map;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->writeToFile(Ljava/util/Map;)V

    .line 644
    iget-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 645
    iget-object p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mLocalMap:Ljava/util/Map;

    invoke-static {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->-$$Nest$fgetmUpdatedCachedData(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_2a
    .catchall {:try_start_5 .. :try_end_2a} :catchall_2b

    goto :goto_2d

    :catchall_2b
    move-exception p1

    goto :goto_33

    .line 648
    :cond_2d
    :goto_2d
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_33
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->mWriteLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 649
    throw p1
.end method
