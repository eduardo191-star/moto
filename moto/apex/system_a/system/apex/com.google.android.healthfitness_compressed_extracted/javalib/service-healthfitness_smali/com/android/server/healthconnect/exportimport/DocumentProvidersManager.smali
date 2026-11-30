.class public abstract Lcom/android/server/healthconnect/exportimport/DocumentProvidersManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static readDocumentProviders(Ljava/util/ArrayList;Landroid/content/ContentResolver;Ljava/lang/String;I)V
    .registers 11

    .line 1
    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    .line 2
    .line 3
    .line 4
    move-result-object v1

    .line 5
    if-eqz v1, :cond_3d

    .line 6
    .line 7
    :try_start_6
    invoke-static {p2}, Landroid/provider/DocumentsContract;->buildRootsUri(Ljava/lang/String;)Landroid/net/Uri;

    .line 8
    .line 9
    .line 10
    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_23

    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x0

    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x0

    .line 15
    :try_start_e
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 16
    .line 17
    .line 18
    move-result-object v2
    :try_end_12
    .catch Landroid/os/DeadObjectException; {:try_start_e .. :try_end_12} :catch_2c
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_12} :catch_3d
    .catchall {:try_start_e .. :try_end_12} :catchall_23

    .line 19
    if-eqz v2, :cond_26

    .line 20
    .line 21
    :try_start_14
    invoke-static {p0, v2, p2}, Lcom/android/server/healthconnect/exportimport/DocumentProvidersManager;->readDocumentProvidersFromCursor(Ljava/util/ArrayList;Landroid/database/Cursor;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    .line 22
    .line 23
    .line 24
    goto :goto_26

    .line 25
    :catchall_18
    move-exception v0

    .line 26
    move-object v3, v0

    .line 27
    :try_start_1a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    .line 28
    .line 29
    .line 30
    goto :goto_22

    .line 31
    :catchall_1e
    move-exception v0

    .line 32
    :try_start_1f
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 33
    .line 34
    .line 35
    :goto_22
    throw v3

    .line 36
    :catchall_23
    move-exception v0

    .line 37
    move-object p0, v0

    .line 38
    goto :goto_33

    .line 39
    :cond_26
    :goto_26
    if-eqz v2, :cond_3d

    .line 40
    .line 41
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2b
    .catch Landroid/os/DeadObjectException; {:try_start_1f .. :try_end_2b} :catch_2c
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_2b} :catch_3d
    .catchall {:try_start_1f .. :try_end_2b} :catchall_23

    .line 42
    .line 43
    .line 44
    goto :goto_3d

    .line 45
    :catch_2c
    if-nez p3, :cond_3d

    .line 46
    .line 47
    const/4 p3, 0x1

    .line 48
    :try_start_2f
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/healthconnect/exportimport/DocumentProvidersManager;->readDocumentProviders(Ljava/util/ArrayList;Landroid/content/ContentResolver;Ljava/lang/String;I)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_23

    .line 49
    .line 50
    .line 51
    goto :goto_3d

    .line 52
    :goto_33
    :try_start_33
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 53
    .line 54
    .line 55
    goto :goto_3c

    .line 56
    :catchall_37
    move-exception v0

    .line 57
    move-object p1, v0

    .line 58
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 59
    .line 60
    .line 61
    :goto_3c
    throw p0

    .line 62
    :catch_3d
    :cond_3d
    :goto_3d
    if-eqz v1, :cond_42

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V

    .line 65
    .line 66
    .line 67
    :cond_42
    return-void
.end method

.method public static readDocumentProvidersFromCursor(Ljava/util/ArrayList;Landroid/database/Cursor;Ljava/lang/String;)V
    .registers 14

    .line 1
    :cond_0
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_8d

    .line 6
    .line 7
    const-string v0, "flags"

    .line 8
    .line 9
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, -0x1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eq v0, v1, :cond_15

    .line 16
    .line 17
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    goto :goto_16

    .line 22
    :cond_15
    move v0, v2

    .line 23
    :goto_16
    and-int/lit8 v3, v0, 0x2

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    if-ne v3, v4, :cond_1c

    .line 27
    .line 28
    goto :goto_41

    .line 29
    :cond_1c
    and-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    if-eq v0, v3, :cond_22

    .line 33
    .line 34
    goto :goto_41

    .line 35
    :cond_22
    const-string v0, "mime_types"

    .line 36
    .line 37
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eq v0, v1, :cond_2f

    .line 42
    .line 43
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    goto :goto_30

    .line 48
    :cond_2f
    const/4 v0, 0x0

    .line 49
    :goto_30
    if-eqz v0, :cond_40

    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/lang/String;->lines()Ljava/util/stream/Stream;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    new-instance v2, Lcom/android/server/healthconnect/exportimport/DocumentProvidersManager$$ExternalSyntheticLambda0;

    .line 56
    .line 57
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    goto :goto_41

    .line 65
    :cond_40
    move v2, v3

    .line 66
    :goto_41
    if-nez v2, :cond_44

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_44
    const-string v0, "title"

    .line 70
    .line 71
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    const-string v2, "summary"

    .line 76
    .line 77
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    const-string v3, "icon"

    .line 82
    .line 83
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v3

    .line 87
    const-string v4, "root_id"

    .line 88
    .line 89
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    if-eq v0, v1, :cond_0

    .line 94
    .line 95
    if-eq v3, v1, :cond_0

    .line 96
    .line 97
    if-ne v4, v1, :cond_63

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_63
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v6

    .line 104
    const-string v0, ""

    .line 105
    .line 106
    if-eq v2, v1, :cond_70

    .line 107
    .line 108
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    goto :goto_71

    .line 113
    :cond_70
    move-object v1, v0

    .line 114
    :goto_71
    if-nez v1, :cond_75

    .line 115
    .line 116
    move-object v7, v0

    .line 117
    goto :goto_76

    .line 118
    :cond_75
    move-object v7, v1

    .line 119
    :goto_76
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    .line 120
    .line 121
    .line 122
    move-result v8

    .line 123
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-static {p2, v0}, Landroid/provider/DocumentsContract;->buildRootUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 128
    .line 129
    .line 130
    move-result-object v9

    .line 131
    new-instance v5, Landroid/health/connect/exportimport/ExportImportDocumentProvider;

    .line 132
    .line 133
    move-object v10, p2

    .line 134
    invoke-direct/range {v5 .. v10}, Landroid/health/connect/exportimport/ExportImportDocumentProvider;-><init>(Ljava/lang/String;Ljava/lang/String;ILandroid/net/Uri;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    goto/16 :goto_0

    .line 141
    .line 142
    :cond_8d
    return-void
.end method
