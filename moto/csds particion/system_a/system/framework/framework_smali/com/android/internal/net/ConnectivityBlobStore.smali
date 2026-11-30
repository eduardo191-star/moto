.class public Lcom/android/internal/net/ConnectivityBlobStore;
.super Ljava/lang/Object;
.source "ConnectivityBlobStore.java"


# static fields
.field private static final blacklist CREATE_TABLE:Ljava/lang/String; = "CREATE TABLE IF NOT EXISTS blob_table (owner INTEGER,name BLOB,blob BLOB,UNIQUE(owner, name));"

.field private static final blacklist ROOT_DIR:Ljava/lang/String; = "/data/misc/connectivityblobdb/"

.field private static final blacklist TABLENAME:Ljava/lang/String; = "blob_table"

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mDb:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 39
    const-class v0, Lcom/android/internal/net/ConnectivityBlobStore;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/internal/net/ConnectivityBlobStore;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/File;)V
    .registers 5
    .param p1, "file"    # Ljava/io/File;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;-><init>()V

    .line 64
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object v0

    .line 65
    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->build()Landroid/database/sqlite/SQLiteDatabase$OpenParams;

    move-result-object v0

    .line 67
    .local v0, "params":Landroid/database/sqlite/SQLiteDatabase$OpenParams;
    invoke-static {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    .line 68
    iget-object v1, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "CREATE TABLE IF NOT EXISTS blob_table (owner INTEGER,name BLOB,blob BLOB,UNIQUE(owner, name));"

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 5
    .param p1, "dbName"    # Ljava/lang/String;

    .line 58
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/misc/connectivityblobdb/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/android/internal/net/ConnectivityBlobStore;-><init>(Ljava/io/File;)V

    .line 59
    return-void
.end method


# virtual methods
.method public blacklist get(Ljava/lang/String;)[B
    .registers 11
    .param p1, "name"    # Ljava/lang/String;

    .line 104
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 105
    .local v0, "ownerUid":I
    :try_start_4
    iget-object v1, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "blob_table"

    const-string v3, "blob"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "owner=? AND name=?"

    .line 108
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5, p1}, [Ljava/lang/String;

    move-result-object v5

    .line 105
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_20
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_20} :catch_43

    .line 112
    .local v1, "cursor":Landroid/database/Cursor;
    :try_start_20
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 113
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v2
    :try_end_2b
    .catchall {:try_start_20 .. :try_end_2b} :catchall_37

    .line 115
    if-eqz v1, :cond_30

    :try_start_2d
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 113
    :cond_30
    return-object v2

    .line 115
    :cond_31
    if-eqz v1, :cond_36

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_36
    .catch Landroid/database/SQLException; {:try_start_2d .. :try_end_36} :catch_43

    .line 117
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_36
    goto :goto_66

    .line 105
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_37
    move-exception v2

    if-eqz v1, :cond_42

    :try_start_3a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception v3

    :try_start_3f
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ownerUid":I
    .end local p0    # "this":Lcom/android/internal/net/ConnectivityBlobStore;
    .end local p1    # "name":Ljava/lang/String;
    :cond_42
    :goto_42
    throw v2
    :try_end_43
    .catch Landroid/database/SQLException; {:try_start_3f .. :try_end_43} :catch_43

    .line 115
    .end local v1    # "cursor":Landroid/database/Cursor;
    .restart local v0    # "ownerUid":I
    .restart local p0    # "this":Lcom/android/internal/net/ConnectivityBlobStore;
    .restart local p1    # "name":Ljava/lang/String;
    :catch_43
    move-exception v1

    .line 116
    .local v1, "e":Landroid/database/SQLException;
    sget-object v2, Lcom/android/internal/net/ConnectivityBlobStore;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error in getting "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .end local v1    # "e":Landroid/database/SQLException;
    :goto_66
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist list(Ljava/lang/String;)[Ljava/lang/String;
    .registers 12
    .param p1, "prefix"    # Ljava/lang/String;

    .line 153
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 154
    .local v0, "ownerUid":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 155
    .local v1, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_9
    iget-object v2, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "blob_table"

    const-string v4, "name"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "owner=? AND name LIKE ? ESCAPE \'\\\'"

    .line 159
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 160
    invoke-static {p1}, Landroid/database/DatabaseUtils;->escapeForLike(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "%"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "name ASC"

    .line 155
    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_3d
    .catch Landroid/database/SQLException; {:try_start_9 .. :try_end_3d} :catch_6c

    .line 165
    .local v2, "cursor":Landroid/database/Cursor;
    :try_start_3d
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 167
    :cond_43
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 168
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    nop

    .end local v3    # "name":Ljava/lang/String;
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_58
    .catchall {:try_start_3d .. :try_end_58} :catchall_60

    if-nez v3, :cond_43

    .line 171
    :cond_5a
    if-eqz v2, :cond_5f

    :try_start_5c
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5f
    .catch Landroid/database/SQLException; {:try_start_5c .. :try_end_5f} :catch_6c

    .line 173
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_5f
    goto :goto_8f

    .line 155
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_60
    move-exception v3

    if-eqz v2, :cond_6b

    :try_start_63
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception v4

    :try_start_68
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ownerUid":I
    .end local v1    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/android/internal/net/ConnectivityBlobStore;
    .end local p1    # "prefix":Ljava/lang/String;
    :cond_6b
    :goto_6b
    throw v3
    :try_end_6c
    .catch Landroid/database/SQLException; {:try_start_68 .. :try_end_6c} :catch_6c

    .line 171
    .end local v2    # "cursor":Landroid/database/Cursor;
    .restart local v0    # "ownerUid":I
    .restart local v1    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/android/internal/net/ConnectivityBlobStore;
    .restart local p1    # "prefix":Ljava/lang/String;
    :catch_6c
    move-exception v2

    .line 172
    .local v2, "e":Landroid/database/SQLException;
    sget-object v3, Lcom/android/internal/net/ConnectivityBlobStore;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error in listing "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    .end local v2    # "e":Landroid/database/SQLException;
    :goto_8f
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    return-object v2
.end method

.method public blacklist put(Ljava/lang/String;[B)Z
    .registers 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "blob"    # [B

    .line 81
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 82
    .local v0, "ownerUid":I
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 83
    .local v1, "values":Landroid/content/ContentValues;
    const-string/jumbo v2, "owner"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 84
    const-string v2, "name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    const-string v2, "blob"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 90
    iget-object v2, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "blob_table"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v1}, Landroid/database/sqlite/SQLiteDatabase;->replace(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 91
    .local v2, "res":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_2e

    const/4 v4, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v4, 0x0

    :goto_2f
    return v4
.end method

.method public blacklist remove(Ljava/lang/String;)Z
    .registers 8
    .param p1, "name"    # Ljava/lang/String;

    .line 130
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 132
    .local v0, "ownerUid":I
    const/4 v1, 0x0

    :try_start_5
    iget-object v2, p0, Lcom/android/internal/net/ConnectivityBlobStore;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "blob_table"

    const-string/jumbo v4, "owner=? AND name=?"

    .line 134
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5, p1}, [Ljava/lang/String;

    move-result-object v5

    .line 132
    invoke-virtual {v2, v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2
    :try_end_18
    .catch Landroid/database/SQLException; {:try_start_5 .. :try_end_18} :catch_1c

    .line 135
    .local v2, "res":I
    if-lez v2, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    return v1

    .line 136
    .end local v2    # "res":I
    :catch_1c
    move-exception v2

    .line 137
    .local v2, "e":Landroid/database/SQLException;
    sget-object v3, Lcom/android/internal/net/ConnectivityBlobStore;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error in removing "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    return v1
.end method
