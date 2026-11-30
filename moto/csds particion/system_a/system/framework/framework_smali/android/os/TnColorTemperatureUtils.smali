.class public Landroid/os/TnColorTemperatureUtils;
.super Ljava/lang/Object;
.source "TnColorTemperatureUtils.java"


# static fields
.field public static final blacklist COLORTEMPERATURE_DEFAULT_GAP:I = 0x1c2

.field public static final blacklist COLORTEMPERATURE_MAX_GAP:I = 0x64

.field public static final blacklist COLORTEMPERATURE_MIN_GAP:I = 0x32

.field public static final blacklist LCD_BOE:Ljava/lang/String; = "BOE"

.field public static final blacklist LCD_DJIN:Ljava/lang/String; = "DJIN"

.field public static final blacklist LCD_TYPE:Ljava/lang/String; = "persist.app.lcd_type"

.field static final blacklist TAG:Ljava/lang/String; = "TnColorTemperatureUtils"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getScreenNodeString()Ljava/lang/String;
    .registers 11

    .line 51
    const-string v0, "getScreenNodeString End To ReadLine...."

    const-string v1, "getScreenNodeString IOException of: "

    const-string v2, "TnColorTemperatureUtils"

    const/4 v3, 0x0

    .line 52
    .local v3, "isExist":Z
    const/4 v4, 0x0

    .line 53
    .local v4, "prop":Ljava/lang/String;
    const-string v5, "/sys/devices/platform/product-device-info/info_lcd"

    .line 54
    .local v5, "path":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 55
    .local v6, "file":Ljava/io/File;
    const/4 v7, 0x0

    .line 57
    .local v7, "reader":Ljava/io/BufferedReader;
    :try_start_10
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v8

    move v3, v8

    .line 58
    if-eqz v3, :cond_44

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_44

    .line 59
    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/FileReader;

    invoke-direct {v9, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v7, v8

    .line 60
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    move-object v4, v8

    .line 61
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getScreenNodeString prop----->"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    .line 63
    :cond_44
    const-string v8, "getScreenNodeString file is not exist"

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_49} :catch_73
    .catchall {:try_start_10 .. :try_end_49} :catchall_71

    .line 70
    :goto_49
    if-eqz v7, :cond_6f

    .line 71
    :try_start_4b
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    .line 72
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_51} :catch_52

    goto :goto_6f

    .line 74
    :catch_52
    move-exception v0

    .line 75
    .local v0, "e":Ljava/io/IOException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_70

    .line 77
    .end local v0    # "e":Ljava/io/IOException;
    :cond_6f
    :goto_6f
    nop

    .line 78
    :goto_70
    return-object v4

    .line 69
    :catchall_71
    move-exception v8

    goto :goto_b9

    .line 65
    :catch_73
    move-exception v8

    .line 66
    .local v8, "e":Ljava/lang/Exception;
    :try_start_74
    invoke-virtual {v8}, Ljava/lang/Exception;->printStackTrace()V

    .line 67
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getScreenNodeString e = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_91
    .catchall {:try_start_74 .. :try_end_91} :catchall_71

    .line 70
    .end local v8    # "e":Ljava/lang/Exception;
    if-eqz v7, :cond_b7

    .line 71
    :try_start_93
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    .line 72
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_99} :catch_9a

    goto :goto_b7

    .line 74
    :catch_9a
    move-exception v0

    .line 75
    .restart local v0    # "e":Ljava/io/IOException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b8

    .line 77
    .end local v0    # "e":Ljava/io/IOException;
    :cond_b7
    :goto_b7
    nop

    .line 78
    :goto_b8
    return-object v4

    .line 70
    :goto_b9
    if-eqz v7, :cond_df

    .line 71
    :try_start_bb
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    .line 72
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_c1} :catch_c2

    goto :goto_df

    .line 74
    :catch_c2
    move-exception v0

    .line 75
    .restart local v0    # "e":Ljava/io/IOException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_e0

    .line 77
    .end local v0    # "e":Ljava/io/IOException;
    :cond_df
    :goto_df
    nop

    .line 78
    :goto_e0
    return-object v4
.end method
