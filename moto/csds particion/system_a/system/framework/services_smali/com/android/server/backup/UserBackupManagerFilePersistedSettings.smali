.class final Lcom/android/server/backup/UserBackupManagerFilePersistedSettings;
.super Ljava/lang/Object;
.source "UserBackupManagerFilePersistedSettings.java"


# static fields
.field private static final BACKUP_ENABLE_FILE:Ljava/lang/String; = "backup_enabled"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static readBackupEnableState(I)Z
    .registers 4
    .param p0, "userId"    # I

    .line 35
    invoke-static {p0}, Lcom/android/server/backup/UserBackupManagerFiles;->getBaseStateDir(I)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/backup/UserBackupManagerFilePersistedSettings;->readBackupEnableState(Ljava/io/File;)Z

    move-result v0

    .line 36
    .local v0, "enabled":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "user:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " readBackupEnableState enabled:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BackupManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    return v0
.end method

.method private static readBackupEnableState(Ljava/io/File;)Z
    .registers 9
    .param p0, "baseDir"    # Ljava/io/File;

    .line 46
    new-instance v0, Ljava/io/File;

    const-string v1, "backup_enabled"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 47
    .local v0, "enableFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "BackupManagerService"

    if-eqz v1, :cond_4f

    .line 48
    :try_start_10
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_15} :catch_3d

    .line 49
    .local v1, "fin":Ljava/io/FileInputStream;
    :try_start_15
    invoke-virtual {v1}, Ljava/io/FileInputStream;->read()I

    move-result v4

    .line 50
    .local v4, "state":I
    const/4 v5, 0x1

    if-eqz v4, :cond_35

    if-eq v4, v5, :cond_35

    .line 52
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unexpected enabled state:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_15 .. :try_end_32} :catchall_33

    goto :goto_35

    .line 48
    .end local v4    # "state":I
    :catchall_33
    move-exception v4

    goto :goto_3f

    .line 54
    .restart local v4    # "state":I
    :cond_35
    :goto_35
    if-eqz v4, :cond_38

    goto :goto_39

    :cond_38
    move v5, v2

    .line 55
    :goto_39
    :try_start_39
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3d

    .line 54
    return v5

    .line 55
    .end local v1    # "fin":Ljava/io/FileInputStream;
    .end local v4    # "state":I
    :catch_3d
    move-exception v1

    goto :goto_48

    .line 48
    .restart local v1    # "fin":Ljava/io/FileInputStream;
    :goto_3f
    :try_start_3f
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_47

    :catchall_43
    move-exception v5

    :try_start_44
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "enableFile":Ljava/io/File;
    .end local p0    # "baseDir":Ljava/io/File;
    :goto_47
    throw v4
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_48} :catch_3d

    .line 55
    .end local v1    # "fin":Ljava/io/FileInputStream;
    .restart local v0    # "enableFile":Ljava/io/File;
    .restart local p0    # "baseDir":Ljava/io/File;
    :goto_48
    nop

    .line 57
    .local v1, "e":Ljava/io/IOException;
    const-string v4, "Cannot read enable state; assuming disabled"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .end local v1    # "e":Ljava/io/IOException;
    goto :goto_55

    .line 60
    :cond_4f
    const-string/jumbo v1, "isBackupEnabled() => false due to absent settings file"

    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    :goto_55
    return v2
.end method

.method static writeBackupEnableState(IZ)V
    .registers 4
    .param p0, "userId"    # I
    .param p1, "enable"    # Z

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "user:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " writeBackupEnableState enable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BackupManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-static {p0}, Lcom/android/server/backup/UserBackupManagerFiles;->getBaseStateDir(I)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/backup/UserBackupManagerFilePersistedSettings;->writeBackupEnableState(Ljava/io/File;Z)V

    .line 43
    return-void
.end method

.method private static writeBackupEnableState(Ljava/io/File;Z)V
    .registers 8
    .param p0, "baseDir"    # Ljava/io/File;
    .param p1, "enable"    # Z

    .line 66
    const-string v0, "BackupManagerService"

    new-instance v1, Ljava/io/File;

    const-string v2, "backup_enabled"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    .local v1, "enableFile":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    const-string v3, "backup_enabled-stage"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    .local v2, "stage":Ljava/io/File;
    :try_start_10
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_15} :catch_32
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_15} :catch_32

    .line 69
    .local v3, "fout":Ljava/io/FileOutputStream;
    if-eqz p1, :cond_19

    const/4 v4, 0x1

    goto :goto_1a

    :cond_19
    const/4 v4, 0x0

    :goto_1a
    :try_start_1a
    invoke-virtual {v3, v4}, Ljava/io/FileOutputStream;->write(I)V

    .line 70
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 71
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    .line 72
    .local v4, "renamed":Z
    if-nez v4, :cond_2e

    .line 74
    const-string v5, "Write enable failed as could not rename staging file to actual"

    invoke-static {v0, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catchall {:try_start_1a .. :try_end_2b} :catchall_2c

    goto :goto_2e

    .line 68
    .end local v4    # "renamed":Z
    :catchall_2c
    move-exception v4

    goto :goto_34

    .line 77
    :cond_2e
    :goto_2e
    :try_start_2e
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_31} :catch_32

    .line 84
    .end local v3    # "fout":Ljava/io/FileOutputStream;
    goto :goto_5c

    .line 77
    :catch_32
    move-exception v3

    goto :goto_3d

    .line 68
    .restart local v3    # "fout":Ljava/io/FileOutputStream;
    :goto_34
    :try_start_34
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v5

    :try_start_39
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "enableFile":Ljava/io/File;
    .end local v2    # "stage":Ljava/io/File;
    .end local p0    # "baseDir":Ljava/io/File;
    .end local p1    # "enable":Z
    :goto_3c
    throw v4
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_32
    .catch Ljava/lang/RuntimeException; {:try_start_39 .. :try_end_3d} :catch_32

    .line 77
    .end local v3    # "fout":Ljava/io/FileOutputStream;
    .restart local v1    # "enableFile":Ljava/io/File;
    .restart local v2    # "stage":Ljava/io/File;
    .restart local p0    # "baseDir":Ljava/io/File;
    .restart local p1    # "enable":Z
    :goto_3d
    nop

    .line 78
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to record backup enable state; reverting to disabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 78
    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 83
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 85
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_5c
    return-void
.end method
