.class public Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;
.super Ljava/lang/Object;
.source "DeviceConfigDbAdapter.java"


# instance fields
.field private final mDb:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method private insertOrUpdateValue_inTransaction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 86
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 87
    const-string v1, "namespace"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string v1, "config_key"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v1, "config_value"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 95
    iget-object p2, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p3, "config"

    const-string v1, "namespace = ? and config_value = ? "

    invoke-virtual {p2, p3, v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    const/4 p2, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_35

    .line 98
    iget-object p0, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x0

    invoke-virtual {p0, p3, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    const-wide/16 v2, -0x1

    cmp-long p0, p0, v2

    if-eqz p0, :cond_34

    return v1

    :cond_34
    return p2

    :cond_35
    if-lez p1, :cond_38

    return v1

    :cond_38
    return p2
.end method


# virtual methods
.method public deleteValue(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 146
    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 147
    iget-object p0, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "config"

    const-string v0, "namespace = ? and config_key = ? "

    invoke-virtual {p0, p2, v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public varargs getValuesForNamespace(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;
    .registers 13

    .line 42
    const-string v0, "config_key"

    const-string v1, "config_value"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_21

    .line 49
    array-length v5, p2

    if-lez v5, :cond_21

    .line 52
    const-string v5, ","

    invoke-static {v5, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x2

    .line 53
    new-array v5, v5, [Ljava/lang/String;

    aput-object p1, v5, v3

    aput-object p2, v5, v2

    .line 54
    const-string p1, "namespace = ? and config_key in ( ? ) "

    :goto_1e
    move-object v6, v5

    move-object v5, p1

    goto :goto_28

    .line 56
    :cond_21
    new-array v5, v2, [Ljava/lang/String;

    aput-object p1, v5, v3

    const-string p1, "namespace = ?"

    goto :goto_1e

    .line 58
    :goto_28
    iget-object v2, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v3, "config"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 68
    new-instance p1, Ljava/util/HashMap;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(I)V

    .line 69
    :goto_3c
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_56

    .line 71
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p2

    .line 70
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 73
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 72
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 74
    invoke-interface {p1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3c

    .line 76
    :cond_56
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 133
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    .line 134
    invoke-virtual {p4, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    invoke-virtual {p0, p1, p4}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->setValues(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public setValues(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 6

    .line 110
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 115
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 116
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_15
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 118
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 119
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 118
    invoke-direct {p0, p1, v2, v0}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->insertOrUpdateValue_inTransaction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    and-int/2addr v1, v0

    goto :goto_15

    :catchall_33
    move-exception p1

    goto :goto_40

    .line 121
    :cond_35
    iget-object p1, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3a
    .catchall {:try_start_8 .. :try_end_3a} :catchall_33

    .line 123
    iget-object p0, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return v1

    :goto_40
    iget-object p0, p0, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 124
    throw p1
.end method
