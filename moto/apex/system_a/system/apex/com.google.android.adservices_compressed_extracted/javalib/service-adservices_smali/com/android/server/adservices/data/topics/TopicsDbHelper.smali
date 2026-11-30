.class public final Lcom/android/server/adservices/data/topics/TopicsDbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "TopicsDbHelper.java"


# static fields
.field public static final CURRENT_DATABASE_VERSION:I = 0x1

.field private static final LOCK:Ljava/lang/Object;

.field private static sSingleton:Lcom/android/server/adservices/data/topics/TopicsDbHelper;


# instance fields
.field private final mDbFile:Ljava/io/File;

.field private final mDbVersion:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 71
    const-string v0, "adservices_topics.db"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, p2, v0, p3}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 65
    invoke-virtual {p1, p2}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbFile:Ljava/io/File;

    .line 66
    iput p3, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbVersion:I

    return-void
.end method

.method public static getInstance()Lcom/android/server/adservices/data/topics/TopicsDbHelper;
    .registers 3

    .line 76
    sget-object v0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 77
    :try_start_3
    sget-object v1, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    if-nez v1, :cond_15

    .line 78
    new-instance v1, Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-static {}, Lcom/android/adservices/shared/system/SystemContextSingleton;->get()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    goto :goto_15

    :catchall_13
    move-exception v1

    goto :goto_19

    .line 80
    :cond_15
    :goto_15
    sget-object v1, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    monitor-exit v0

    return-object v1

    .line 81
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_13

    throw v1
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 5

    .line 130
    const-string p3, "%sTopicsDbHelper\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 131
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    .line 132
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v0, "%sCURRENT_DATABASE_VERSION: %d\n"

    invoke-virtual {p1, v0, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 133
    iget-object p3, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbFile:Ljava/io/File;

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v0, "%smDbFile: %s\n"

    invoke-virtual {p1, v0, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 134
    iget p0, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbVersion:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "%smDbVersion: %d\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    .line 86
    iget v0, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbVersion:I

    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->mDbFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 86
    const-string v0, "TopicsDbHelper.onCreate with version %d. Name: %s"

    invoke-static {v0, p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 88
    sget-object p0, Lcom/android/server/adservices/data/topics/TopicsTables;->CREATE_STATEMENTS:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 89
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_1b

    :cond_2b
    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 102
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Downgrade database version from %d to %d."

    invoke-static {p1, p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 97
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 95
    const-string p1, "DbHelper.onUpgrade. Attempting to upgrade version from %d to %d."

    invoke-static {p1, p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public safeGetReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .registers 2

    .line 110
    :try_start_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 112
    const-string v0, "Failed to get a readable database"

    invoke-static {p0, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public safeGetWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .registers 2

    .line 121
    :try_start_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 123
    const-string v0, "Failed to get a writeable database"

    invoke-static {p0, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
