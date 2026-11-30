.class public final Lcom/android/server/healthconnect/storage/HealthConnectContext;
.super Landroid/content/ContextWrapper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mDatabaseDir:Ljava/io/File;


# direct methods
.method public static create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-direct {v0, p0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    if-nez p2, :cond_1a

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    invoke-static {p3, p0}, Lcom/android/server/healthconnect/utils/FilesUtil;->getDataSystemCeHCDirectoryForUser(Ljava/io/File;I)Ljava/io/File;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    iput-object p0, v0, Lcom/android/server/healthconnect/storage/HealthConnectContext;->mDatabaseDir:Ljava/io/File;

    .line 22
    .line 23
    :goto_16
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 24
    .line 25
    .line 26
    return-object v0

    .line 27
    :cond_1a
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    invoke-static {p3, p0}, Lcom/android/server/healthconnect/utils/FilesUtil;->getDataSystemCeHCDirectoryForUser(Ljava/io/File;I)Ljava/io/File;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    new-instance p1, Ljava/io/File;

    .line 36
    .line 37
    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    iput-object p1, v0, Lcom/android/server/healthconnect/storage/HealthConnectContext;->mDatabaseDir:Ljava/io/File;

    .line 41
    .line 42
    goto :goto_16
.end method


# virtual methods
.method public final deleteDatabase(Ljava/lang/String;)Z
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z

    .line 6
    .line 7
    .line 8
    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    .line 9
    return p0

    .line 10
    :catch_9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v1, "Failed to delete database = "

    .line 13
    .line 14
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "HealthConnectDatabaseContext"

    .line 29
    .line 30
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public final getDataDir()Ljava/io/File;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/HealthConnectContext;->mDatabaseDir:Ljava/io/File;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/HealthConnectContext;->mDatabaseDir:Ljava/io/File;

    .line 7
    .line 8
    return-object p0
.end method

.method public final getDatabasePath(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method
