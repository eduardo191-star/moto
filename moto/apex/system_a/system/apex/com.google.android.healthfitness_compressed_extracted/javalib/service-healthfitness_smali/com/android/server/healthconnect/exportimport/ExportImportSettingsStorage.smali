.class public final Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;


# direct methods
.method public static getExportAppName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    .line 6
    .line 7
    .line 8
    move-result-object v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_58
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_8} :catch_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_8} :catch_58

    .line 9
    if-eqz v1, :cond_52

    .line 10
    .line 11
    :try_start_a
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0}, Landroid/provider/DocumentsContract;->buildRootsUri(Ljava/lang/String;)Landroid/net/Uri;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const/4 v5, 0x0

    .line 20
    const/4 v6, 0x0

    .line 21
    const/4 v3, 0x0

    .line 22
    const/4 v4, 0x0

    .line 23
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 24
    .line 25
    .line 26
    move-result-object p0
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_33

    .line 27
    if-eqz p0, :cond_42

    .line 28
    .line 29
    :try_start_1c
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_42

    .line 34
    .line 35
    const-string p1, "title"

    .line 36
    .line 37
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1
    :try_end_2c
    .catchall {:try_start_1c .. :try_end_2c} :catchall_36

    .line 45
    :try_start_2c
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_33

    .line 46
    .line 47
    .line 48
    :try_start_2f
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_32} :catch_58
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_32} :catch_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_32} :catch_58

    .line 49
    .line 50
    .line 51
    return-object p1

    .line 52
    :catchall_33
    move-exception v0

    .line 53
    move-object p0, v0

    .line 54
    goto :goto_48

    .line 55
    :catchall_36
    move-exception v0

    .line 56
    move-object p1, v0

    .line 57
    :try_start_38
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    .line 58
    .line 59
    .line 60
    goto :goto_41

    .line 61
    :catchall_3c
    move-exception v0

    .line 62
    move-object p0, v0

    .line 63
    :try_start_3e
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 64
    .line 65
    .line 66
    :goto_41
    throw p1

    .line 67
    :cond_42
    if-eqz p0, :cond_52

    .line 68
    .line 69
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_33

    .line 70
    .line 71
    .line 72
    goto :goto_52

    .line 73
    :goto_48
    :try_start_48
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    .line 74
    .line 75
    .line 76
    goto :goto_51

    .line 77
    :catchall_4c
    move-exception v0

    .line 78
    move-object p1, v0

    .line 79
    :try_start_4e
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 80
    .line 81
    .line 82
    :goto_51
    throw p0

    .line 83
    :cond_52
    :goto_52
    if-eqz v1, :cond_61

    .line 84
    .line 85
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_4e .. :try_end_57} :catch_58
    .catch Ljava/lang/SecurityException; {:try_start_4e .. :try_end_57} :catch_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4e .. :try_end_57} :catch_58

    .line 86
    .line 87
    .line 88
    goto :goto_61

    .line 89
    :catch_58
    move-exception v0

    .line 90
    move-object p0, v0

    .line 91
    const-string p1, "HealthConnectExportImport"

    .line 92
    .line 93
    const-string v0, "Failed to get the app name"

    .line 94
    .line 95
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    .line 97
    .line 98
    :cond_61
    :goto_61
    const/4 p0, 0x0

    .line 99
    return-object p0
.end method

.method public static getExportFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v4, 0x0

    .line 6
    const/4 v5, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    move-object v1, p1

    .line 10
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_d} :catch_35

    .line 14
    if-eqz p0, :cond_2f

    .line 15
    .line 16
    :try_start_f
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-eqz p1, :cond_2f

    .line 21
    .line 22
    const-string p1, "_display_name"

    .line 23
    .line 24
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1
    :try_end_1f
    .catchall {:try_start_f .. :try_end_1f} :catchall_23

    .line 32
    :try_start_1f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_22} :catch_35

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :catchall_23
    move-exception v0

    .line 37
    move-object p1, v0

    .line 38
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 39
    .line 40
    .line 41
    goto :goto_2e

    .line 42
    :catchall_29
    move-exception v0

    .line 43
    move-object p0, v0

    .line 44
    :try_start_2b
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 45
    .line 46
    .line 47
    :goto_2e
    throw p1

    .line 48
    :cond_2f
    if-eqz p0, :cond_3e

    .line 49
    .line 50
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_34
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_34} :catch_35

    .line 51
    .line 52
    .line 53
    goto :goto_3e

    .line 54
    :catch_35
    move-exception v0

    .line 55
    move-object p0, v0

    .line 56
    const-string p1, "HealthConnectExportImport"

    .line 57
    .line 58
    const-string v0, "Failed to get the file name"

    .line 59
    .line 60
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    .line 62
    .line 63
    :cond_3e
    :goto_3e
    const/4 p0, 0x0

    .line 64
    return-object p0
.end method


# virtual methods
.method public final configure(Landroid/health/connect/exportimport/ScheduledExportSettings;)V
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    const-string v0, "export_period_key"

    .line 4
    .line 5
    const-string v1, "export_uri_key"

    .line 6
    .line 7
    if-eqz p1, :cond_54

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/health/connect/exportimport/ScheduledExportSettings;->getUri()Landroid/net/Uri;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    if-eqz v2, :cond_41

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/health/connect/exportimport/ScheduledExportSettings;->getUri()Landroid/net/Uri;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string v1, "last_export_error_key"

    .line 27
    .line 28
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    if-eqz v2, :cond_24

    .line 33
    .line 34
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :cond_24
    const-string v1, "next_export_sequential_number_key"

    .line 38
    .line 39
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    const/4 v3, 0x1

    .line 44
    if-nez v2, :cond_35

    .line 45
    .line 46
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    goto :goto_41

    .line 54
    :cond_35
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    add-int/2addr v2, v3

    .line 59
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    :cond_41
    :goto_41
    invoke-virtual {p1}, Landroid/health/connect/exportimport/ScheduledExportSettings;->getPeriodInDays()I

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    const/4 v2, -0x1

    .line 71
    if-eq v1, v2, :cond_53

    .line 72
    .line 73
    invoke-virtual {p1}, Landroid/health/connect/exportimport/ScheduledExportSettings;->getPeriodInDays()I

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :cond_53
    return-void

    .line 85
    :cond_54
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method
