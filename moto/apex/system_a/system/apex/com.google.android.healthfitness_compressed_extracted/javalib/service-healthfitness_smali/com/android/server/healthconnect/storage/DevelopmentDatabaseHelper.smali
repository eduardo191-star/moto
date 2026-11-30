.class public abstract Lcom/android/server/healthconnect/storage/DevelopmentDatabaseHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final CURRENT_VERSION:I = 0x19

.field static final NO_DEV_VERSION:I = -0x1


# direct methods
.method public static dropAndCreateDevelopmentSettingsTable(Landroid/database/sqlite/SQLiteDatabase;I)V
    .registers 3

    .line 1
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/DevelopmentDatabaseHelper;->dropDevelopmentSettingsTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "CREATE TABLE IF NOT EXISTS development_database_settings(name TEXT PRIMARY KEY, value TEXT);"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const-string v0, "version"

    .line 10
    .line 11
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    filled-new-array {v0, p1}, [Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v0, "INSERT INTO development_database_settings (name,value) VALUES (?,?)"

    .line 20
    .line 21
    invoke-virtual {p0, v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public static dropDevelopmentSettingsTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    .line 1
    const-string v0, "DROP TABLE IF EXISTS development_database_settings"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static getOldVersionIfExists(Landroid/database/sqlite/SQLiteDatabase;)I
    .registers 5

    .line 1
    const-string v0, "table"

    .line 2
    .line 3
    const-string v1, "development_database_settings"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "SELECT count(*) FROM sqlite_master WHERE type=? AND name=?"

    .line 10
    .line 11
    invoke-virtual {p0, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    :try_start_e
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v2, 0x0

    .line 20
    if-eqz v1, :cond_24

    .line 21
    .line 22
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 23
    .line 24
    .line 25
    move-result v1
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_22

    .line 26
    const/4 v3, 0x1

    .line 27
    if-ne v1, v3, :cond_1d

    .line 28
    .line 29
    goto :goto_1e

    .line 30
    :cond_1d
    move v3, v2

    .line 31
    :goto_1e
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 32
    .line 33
    .line 34
    goto :goto_28

    .line 35
    :catchall_22
    move-exception p0

    .line 36
    goto :goto_5f

    .line 37
    :cond_24
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 38
    .line 39
    .line 40
    move v3, v2

    .line 41
    :goto_28
    const/4 v0, -0x1

    .line 42
    if-nez v3, :cond_2c

    .line 43
    .line 44
    return v0

    .line 45
    :cond_2c
    const-string v1, "version"

    .line 46
    .line 47
    filled-new-array {v1}, [Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    const-string v3, "SELECT value FROM development_database_settings WHERE name=?"

    .line 52
    .line 53
    invoke-virtual {p0, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    :try_start_38
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 58
    .line 59
    .line 60
    move-result v1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_4a

    .line 61
    if-eqz v1, :cond_50

    .line 62
    .line 63
    :try_start_3e
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    move-result v0
    :try_end_46
    .catch Ljava/lang/NumberFormatException; {:try_start_3e .. :try_end_46} :catch_4c
    .catchall {:try_start_3e .. :try_end_46} :catchall_4a

    .line 71
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 72
    .line 73
    .line 74
    return v0

    .line 75
    :catchall_4a
    move-exception v0

    .line 76
    goto :goto_54

    .line 77
    :catch_4c
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 78
    .line 79
    .line 80
    return v0

    .line 81
    :cond_50
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 82
    .line 83
    .line 84
    return v0

    .line 85
    :goto_54
    if-eqz p0, :cond_5e

    .line 86
    .line 87
    :try_start_56
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5a

    .line 88
    .line 89
    .line 90
    goto :goto_5e

    .line 91
    :catchall_5a
    move-exception p0

    .line 92
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 93
    .line 94
    .line 95
    :cond_5e
    :goto_5e
    throw v0

    .line 96
    :goto_5f
    if-eqz v0, :cond_69

    .line 97
    .line 98
    :try_start_61
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    .line 99
    .line 100
    .line 101
    goto :goto_69

    .line 102
    :catchall_65
    move-exception v0

    .line 103
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 104
    .line 105
    .line 106
    :cond_69
    :goto_69
    throw p0
.end method
