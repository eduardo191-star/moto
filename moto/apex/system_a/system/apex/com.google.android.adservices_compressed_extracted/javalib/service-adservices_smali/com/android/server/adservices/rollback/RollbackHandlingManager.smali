.class public final Lcom/android/server/adservices/rollback/RollbackHandlingManager;
.super Ljava/lang/Object;
.source "RollbackHandlingManager.java"


# static fields
.field static final DUMP_PREFIX:Ljava/lang/String; = "  "


# instance fields
.field private final mAtomicFileDatastoreMap:Landroid/util/SparseArray;

.field private final mDatastoreDir:Ljava/lang/String;

.field private final mPackageVersion:I


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    .line 57
    const-string v0, "datastoreDir cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mDatastoreDir:Ljava/lang/String;

    .line 58
    iput p2, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mPackageVersion:I

    return-void
.end method

.method public static createRollbackHandlingManager(Ljava/lang/String;II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;
    .registers 4

    .line 64
    const-string v0, "Base dir must be provided."

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 69
    invoke-static {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingDatastoreLocationHelper;->getRollbackHandlingDataStoreDirAndCreateDir(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 72
    new-instance p1, Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    invoke-direct {p1, p0, p2}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;-><init>(Ljava/lang/String;I)V

    return-object p1
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 8

    .line 146
    const-string v0, "%sRollbackHandlingManager:\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 149
    iget-object v1, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mDatastoreDir:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%smDatastoreDir: %s\n"

    invoke-virtual {p1, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 150
    iget v1, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mPackageVersion:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%smPackageVersion: %s\n"

    invoke-virtual {p1, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 152
    iget-object v1, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 153
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%s%d datastores"

    invoke-virtual {p1, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    if-nez v1, :cond_4d

    .line 155
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void

    :cond_4d
    const/16 v2, 0x3a

    .line 158
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(C)V

    .line 159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    :goto_71
    if-ge v2, v1, :cond_96

    .line 162
    iget-object v3, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s deletion API type %d:\n"

    invoke-virtual {p1, v4, v3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 163
    iget-object v3, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    .line 164
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    sget-object v4, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->DUMP_ARGS_INCLUDE_CONTENTS_ONLY:[Ljava/lang/String;

    .line 165
    invoke-virtual {v3, p1, p2, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_71

    :cond_96
    return-void
.end method

.method getOrCreateAtomicFileDatastore(I)Lcom/android/adservices/shared/storage/AtomicFileDatastore;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    monitor-enter p0

    .line 79
    :try_start_1
    iget-object v0, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    if-nez v0, :cond_2e

    if-nez p1, :cond_26

    .line 82
    new-instance v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mDatastoreDir:Ljava/lang/String;

    const-string v3, "MeasurementRollbackHandlingStorageIdentifier.xml"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mPackageVersion:I

    const-string v3, "adservices_version"

    .line 89
    invoke-static {}, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->getInstance()Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;-><init>(Ljava/io/File;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V

    goto :goto_26

    :catchall_24
    move-exception p1

    goto :goto_30

    .line 91
    :cond_26
    :goto_26
    iget-object v1, p0, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->mAtomicFileDatastoreMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 92
    invoke-virtual {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->initialize()V

    .line 94
    :cond_2e
    monitor-exit p0

    return-object v0

    .line 95
    :goto_30
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_24

    throw p1
.end method

.method public getPreviousStoredVersion(I)I
    .registers 2

    .line 123
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->getOrCreateAtomicFileDatastore(I)Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getPreviousStoredVersion()I

    move-result p0

    return p0
.end method

.method public recordAdServicesDataDeletion(I)V
    .registers 4

    .line 101
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->getOrCreateAtomicFileDatastore(I)Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    move-result-object p1

    .line 102
    monitor-enter p0

    .line 104
    :try_start_5
    const-string v0, "deletion_occurred"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_b} :catch_e
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    goto :goto_14

    :catchall_c
    move-exception p1

    goto :goto_16

    :catch_e
    move-exception p1

    .line 106
    :try_start_f
    const-string v0, "Record deletion failed due to IOException thrown by Datastore."

    invoke-static {p1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 108
    :goto_14
    monitor-exit p0

    return-void

    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_c

    throw p1
.end method

.method public resetAdServicesDataDeletion(I)V
    .registers 4

    .line 133
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->getOrCreateAtomicFileDatastore(I)Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    move-result-object p1

    .line 134
    monitor-enter p0

    .line 136
    :try_start_5
    const-string v0, "deletion_occurred"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_b} :catch_e
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    goto :goto_14

    :catchall_c
    move-exception p1

    goto :goto_16

    :catch_e
    move-exception p1

    .line 138
    :try_start_f
    const-string v0, "Reset deletion status failed due to IOException thrown by Datastore."

    invoke-static {p1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 141
    :goto_14
    monitor-exit p0

    return-void

    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_c

    throw p1
.end method

.method public wasAdServicesDataDeleted(I)Z
    .registers 4

    .line 114
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->getOrCreateAtomicFileDatastore(I)Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    move-result-object p1

    .line 115
    monitor-enter p0

    .line 116
    :try_start_5
    const-string v0, "deletion_occurred"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    monitor-exit p0

    return p1

    :catchall_e
    move-exception p1

    .line 117
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_e

    throw p1
.end method
