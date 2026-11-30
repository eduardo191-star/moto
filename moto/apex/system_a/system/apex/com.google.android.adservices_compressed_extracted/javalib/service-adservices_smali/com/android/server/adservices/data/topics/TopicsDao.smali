.class public final Lcom/android/server/adservices/data/topics/TopicsDao;
.super Ljava/lang/Object;
.source "TopicsDao.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static sSingleton:Lcom/android/server/adservices/data/topics/TopicsDao;


# instance fields
.field private final mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/adservices/data/topics/TopicsDao;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/adservices/data/topics/TopicsDbHelper;)V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    return-void
.end method

.method public static getInstance()Lcom/android/server/adservices/data/topics/TopicsDao;
    .registers 3

    .line 63
    sget-object v0, Lcom/android/server/adservices/data/topics/TopicsDao;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_3
    sget-object v1, Lcom/android/server/adservices/data/topics/TopicsDao;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDao;

    if-nez v1, :cond_15

    .line 65
    new-instance v1, Lcom/android/server/adservices/data/topics/TopicsDao;

    invoke-static {}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->getInstance()Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/adservices/data/topics/TopicsDao;-><init>(Lcom/android/server/adservices/data/topics/TopicsDbHelper;)V

    sput-object v1, Lcom/android/server/adservices/data/topics/TopicsDao;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDao;

    goto :goto_15

    :catchall_13
    move-exception v1

    goto :goto_19

    .line 67
    :cond_15
    :goto_15
    sget-object v1, Lcom/android/server/adservices/data/topics/TopicsDao;->sSingleton:Lcom/android/server/adservices/data/topics/TopicsDao;

    monitor-exit v0

    return-object v1

    .line 68
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_13

    throw v1
.end method


# virtual methods
.method public clearAllBlockedTopicsOfUser(I)V
    .registers 4

    .line 192
    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-virtual {p0}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->safeGetWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    if-nez p0, :cond_9

    return-void

    .line 197
    :cond_9
    const-string v0, "user = ?"

    .line 199
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 203
    :try_start_13
    const-string v1, "blocked_topics"

    invoke-virtual {p0, v1, v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_18
    .catch Landroid/database/SQLException; {:try_start_13 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 205
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to remove all blocked topics."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    .line 211
    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public recordBlockedTopic(Ljava/util/List;I)V
    .registers 7

    .line 78
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-virtual {p0}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->safeGetWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    if-nez p0, :cond_c

    goto :goto_65

    .line 84
    :cond_c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_65

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/adservices/topics/Topic;

    .line 86
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 87
    invoke-virtual {v0}, Landroid/adservices/topics/Topic;->getTopicId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "topic"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 90
    invoke-virtual {v0}, Landroid/adservices/topics/Topic;->getTaxonomyVersion()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 88
    const-string v2, "taxonomy_version"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 91
    const-string v0, "user"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 94
    :try_start_44
    const-string v0, "blocked_topics"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    :try_end_4a
    .catch Landroid/database/SQLException; {:try_start_44 .. :try_end_4a} :catch_4b

    goto :goto_10

    :catch_4b
    move-exception v0

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to record blocked topic."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    goto :goto_10

    :cond_65
    :goto_65
    return-void
.end method

.method public removeBlockedTopic(Landroid/adservices/topics/Topic;I)V
    .registers 7

    .line 111
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-virtual {p0}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->safeGetWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    if-nez p0, :cond_c

    return-void

    .line 118
    :cond_c
    const-string v0, "user = ? AND topic = ? AND taxonomy_version = ?"

    .line 128
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 129
    invoke-virtual {p1}, Landroid/adservices/topics/Topic;->getTopicId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-virtual {p1}, Landroid/adservices/topics/Topic;->getTaxonomyVersion()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, v1, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 134
    :try_start_26
    const-string p2, "blocked_topics"

    invoke-virtual {p0, p2, v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/database/SQLException; {:try_start_26 .. :try_end_2b} :catch_2c

    return-void

    :catch_2c
    move-exception p0

    .line 136
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to remove blocked topic."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    return-void
.end method

.method public retrieveAllBlockedTopics(I)Ljava/util/Set;
    .registers 12

    .line 147
    iget-object p0, p0, Lcom/android/server/adservices/data/topics/TopicsDao;->mTopicsDbHelper:Lcom/android/server/adservices/data/topics/TopicsDbHelper;

    invoke-virtual {p0}, Lcom/android/server/adservices/data/topics/TopicsDbHelper;->safeGetReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 148
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    if-nez v0, :cond_e

    return-object p0

    .line 154
    :cond_e
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v1, 0x1

    .line 157
    const-string v2, "blocked_topics"

    const/4 v3, 0x0

    const-string v4, "user = ?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 168
    :goto_24
    :try_start_24
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 169
    const-string v0, "taxonomy_version"

    .line 171
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 170
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 173
    const-string v0, "topic"

    .line 175
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 174
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 177
    new-instance v1, Landroid/adservices/topics/Topic;

    const-wide/16 v4, 0x1

    invoke-direct/range {v1 .. v6}, Landroid/adservices/topics/Topic;-><init>(JJI)V

    .line 179
    invoke-interface {p0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_48
    .catchall {:try_start_24 .. :try_end_48} :catchall_49

    goto :goto_24

    :catchall_49
    move-exception v0

    move-object p0, v0

    goto :goto_50

    .line 181
    :cond_4c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object p0

    :goto_50
    if-eqz p1, :cond_5b

    .line 156
    :try_start_52
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_5b

    :catchall_56
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    :goto_5b
    throw p0
.end method
