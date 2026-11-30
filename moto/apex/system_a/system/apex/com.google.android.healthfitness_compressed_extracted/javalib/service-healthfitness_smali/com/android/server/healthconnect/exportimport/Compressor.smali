.class public final Lcom/android/server/healthconnect/exportimport/Compressor;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static compress(Ljava/io/File;Ljava/io/File;)V
    .registers 7

    .line 1
    const-string v0, "health_connect_export.db"

    .line 2
    .line 3
    const-string v1, "HealthConnectCompressor"

    .line 4
    .line 5
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 9
    .line 10
    .line 11
    new-instance v2, Ljava/util/zip/ZipOutputStream;

    .line 12
    .line 13
    new-instance v3, Ljava/io/FileOutputStream;

    .line 14
    .line 15
    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 16
    .line 17
    .line 18
    invoke-direct {v2, v3}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_14} :catch_54

    .line 19
    .line 20
    .line 21
    :try_start_14
    new-instance v3, Ljava/util/zip/ZipEntry;

    .line 22
    .line 23
    invoke-direct {v3, v0}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v2, v3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 27
    .line 28
    .line 29
    new-instance v0, Ljava/io/FileInputStream;

    .line 30
    .line 31
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catchall {:try_start_14 .. :try_end_21} :catchall_56

    .line 32
    .line 33
    .line 34
    const/16 p0, 0x400

    .line 35
    .line 36
    :try_start_23
    new-array p0, p0, [B

    .line 37
    .line 38
    :goto_25
    invoke-virtual {v0, p0}, Ljava/io/FileInputStream;->read([B)I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-ltz v3, :cond_32

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    invoke-virtual {v2, p0, v4, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    .line 46
    .line 47
    .line 48
    goto :goto_25

    .line 49
    :catchall_30
    move-exception p0

    .line 50
    goto :goto_58

    .line 51
    :cond_32
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_35
    .catchall {:try_start_23 .. :try_end_35} :catchall_30

    .line 52
    .line 53
    .line 54
    :try_start_35
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_56

    .line 55
    .line 56
    .line 57
    :try_start_38
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 58
    .line 59
    .line 60
    new-instance p0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    .line 64
    .line 65
    const-string v0, "File zipped: "

    .line 66
    .line 67
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_53} :catch_54

    .line 82
    .line 83
    .line 84
    return-void

    .line 85
    :catch_54
    move-exception p0

    .line 86
    goto :goto_6a

    .line 87
    :catchall_56
    move-exception p0

    .line 88
    goto :goto_61

    .line 89
    :goto_58
    :try_start_58
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_5c

    .line 90
    .line 91
    .line 92
    goto :goto_60

    .line 93
    :catchall_5c
    move-exception v0

    .line 94
    :try_start_5d
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 95
    .line 96
    .line 97
    :goto_60
    throw p0
    :try_end_61
    .catchall {:try_start_5d .. :try_end_61} :catchall_56

    .line 98
    :goto_61
    :try_start_61
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V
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
    :try_start_66
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 104
    .line 105
    .line 106
    :goto_69
    throw p0
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6a} :catch_54

    .line 107
    :goto_6a
    const-string v0, "Failed to compress"

    .line 108
    .line 109
    invoke-static {v1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 113
    .line 114
    .line 115
    throw p0
.end method

.method public static decompress(Landroid/net/Uri;Ljava/io/File;Landroid/content/Context;)V
    .registers 8

    .line 1
    const-string v0, "health_connect_export.db"

    .line 2
    .line 3
    const-string v1, "HealthConnectCompressor"

    .line 4
    .line 5
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 9
    .line 10
    .line 11
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    new-instance v2, Ljava/util/zip/ZipInputStream;

    .line 16
    .line 17
    invoke-virtual {p2, p0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-direct {v2, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_77

    .line 22
    .line 23
    .line 24
    :try_start_17
    new-instance p0, Ljava/io/FileOutputStream;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_79

    .line 27
    .line 28
    .line 29
    :goto_1c
    :try_start_1c
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    if-eqz p2, :cond_7f

    .line 34
    .line 35
    new-instance v3, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 38
    .line 39
    .line 40
    const-string v4, "Entry found: "

    .line 41
    .line 42
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p2

    .line 67
    if-eqz p2, :cond_7b

    .line 68
    .line 69
    const/16 p2, 0x400

    .line 70
    .line 71
    new-array p2, p2, [B

    .line 72
    .line 73
    :goto_48
    invoke-virtual {v2, p2}, Ljava/util/zip/ZipInputStream;->read([B)I

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-lez v0, :cond_55

    .line 78
    .line 79
    const/4 v3, 0x0

    .line 80
    invoke-virtual {p0, p2, v3, v0}, Ljava/io/FileOutputStream;->write([BII)V

    .line 81
    .line 82
    .line 83
    goto :goto_48

    .line 84
    :catchall_53
    move-exception p2

    .line 85
    goto :goto_87

    .line 86
    :cond_55
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_58
    .catchall {:try_start_1c .. :try_end_58} :catchall_53

    .line 87
    .line 88
    .line 89
    :try_start_58
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_79

    .line 90
    .line 91
    .line 92
    :try_start_5b
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    .line 93
    .line 94
    .line 95
    new-instance p0, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    .line 99
    .line 100
    const-string p2, "File unzipped: "

    .line 101
    .line 102
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_76} :catch_77

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :catch_77
    move-exception p0

    .line 121
    goto :goto_99

    .line 122
    :catchall_79
    move-exception p0

    .line 123
    goto :goto_90

    .line 124
    :cond_7b
    :try_start_7b
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 125
    .line 126
    .line 127
    goto :goto_1c

    .line 128
    :cond_7f
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 129
    .line 130
    const-string v0, "Entry not found in archive."

    .line 131
    .line 132
    invoke-direct {p2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    throw p2
    :try_end_87
    .catchall {:try_start_7b .. :try_end_87} :catchall_53

    .line 136
    :goto_87
    :try_start_87
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    .line 137
    .line 138
    .line 139
    goto :goto_8f

    .line 140
    :catchall_8b
    move-exception p0

    .line 141
    :try_start_8c
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 142
    .line 143
    .line 144
    :goto_8f
    throw p2
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_79

    .line 145
    :goto_90
    :try_start_90
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    .line 146
    .line 147
    .line 148
    goto :goto_98

    .line 149
    :catchall_94
    move-exception p2

    .line 150
    :try_start_95
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 151
    .line 152
    .line 153
    :goto_98
    throw p0
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_99} :catch_77

    .line 154
    :goto_99
    const-string p2, "Failed to decompress"

    .line 155
    .line 156
    invoke-static {v1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    .line 158
    .line 159
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 160
    .line 161
    .line 162
    throw p0
.end method
