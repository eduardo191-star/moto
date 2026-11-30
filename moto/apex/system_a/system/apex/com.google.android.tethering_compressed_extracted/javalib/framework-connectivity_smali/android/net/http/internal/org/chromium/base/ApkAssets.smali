.class public Landroid/net/http/internal/org/chromium/base/ApkAssets;
.super Ljava/lang/Object;
.source "ApkAssets.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "ApkAssets"

.field private static blacklist sLastError:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist exists(Ljava/lang/String;)Z
    .registers 4
    .param p0, "apkSubpath"    # Ljava/lang/String;

    .line 90
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 91
    .local v0, "manager":Landroid/content/res/AssetManager;
    :try_start_8
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApkAssets;->maybeAddSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->openNonAssetFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v1

    .line 92
    .local v1, "afd":Landroid/content/res/AssetFileDescriptor;
    nop

    .line 93
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_16} :catch_18

    .line 92
    :cond_16
    const/4 v2, 0x1

    return v2

    .line 93
    .end local v1    # "afd":Landroid/content/res/AssetFileDescriptor;
    :catch_18
    move-exception v1

    .line 95
    const/4 v1, 0x0

    return v1
.end method

.method private static blacklist maybeAddSuffix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "apkSubpath"    # Ljava/lang/String;

    .line 82
    sget-object v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->APK_ASSETS_SUFFIX:Ljava/lang/String;

    if-eqz v0, :cond_1f

    sget-object v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->APK_ASSETS_SUFFIXED_LIST:[Ljava/lang/String;

    .line 83
    invoke-static {v0, p0}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_1f

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/org/chromium/build/BuildConfig;->APK_ASSETS_SUFFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 86
    :cond_1f
    return-object p0
.end method

.method public static blacklist open(Ljava/lang/String;Ljava/lang/String;)[J
    .registers 16
    .param p0, "apkSubpath"    # Ljava/lang/String;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 40
    const-string v0, "Unable to close AssetFileDescriptor"

    const-string v1, "ApkAssets"

    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApkAssets;->maybeAddSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 41
    const/4 v2, 0x0

    sput-object v2, Landroid/net/http/internal/org/chromium/base/ApkAssets;->sLastError:Ljava/lang/String;

    .line 42
    const/4 v2, 0x0

    .line 44
    .local v2, "afd":Landroid/content/res/AssetFileDescriptor;
    const/4 v3, 0x3

    :try_start_d
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 45
    .local v4, "context":Landroid/content/Context;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_22

    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->isIsolatedSplitInstalled(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_22

    .line 46
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->createIsolatedSplitContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v5

    move-object v4, v5

    .line 48
    :cond_22
    invoke-virtual {v4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    .line 49
    .local v5, "manager":Landroid/content/res/AssetManager;
    invoke-virtual {v5, p0}, Landroid/content/res/AssetManager;->openNonAssetFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    move-object v2, v6

    .line 50
    nop

    .line 51
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v8

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v10

    new-array v12, v3, [J

    const/4 v13, 0x0

    aput-wide v6, v12, v13

    const/4 v6, 0x1

    aput-wide v8, v12, v6

    const/4 v6, 0x2

    aput-wide v10, v12, v6
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_48} :catch_57
    .catchall {:try_start_d .. :try_end_48} :catchall_55

    .line 72
    if-eqz v2, :cond_53

    .line 73
    :try_start_4a
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_4e

    goto :goto_53

    .line 75
    :catch_4e
    move-exception v3

    .line 76
    .local v3, "e2":Ljava/io/IOException;
    invoke-static {v1, v0, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_54

    .line 77
    .end local v3    # "e2":Ljava/io/IOException;
    :cond_53
    :goto_53
    nop

    .line 50
    :goto_54
    return-object v12

    .line 71
    .end local v4    # "context":Landroid/content/Context;
    .end local v5    # "manager":Landroid/content/res/AssetManager;
    :catchall_55
    move-exception v3

    goto :goto_ac

    .line 53
    :catch_57
    move-exception v4

    .line 54
    .local v4, "e":Ljava/io/IOException;
    :try_start_58
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error while loading asset "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " from "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Landroid/net/http/internal/org/chromium/base/ApkAssets;->sLastError:Ljava/lang/String;

    .line 66
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9a

    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9a

    .line 67
    sget-object v5, Landroid/net/http/internal/org/chromium/base/ApkAssets;->sLastError:Ljava/lang/String;

    invoke-static {v1, v5}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :cond_9a
    new-array v3, v3, [J

    fill-array-data v3, :array_ba
    :try_end_9f
    .catchall {:try_start_58 .. :try_end_9f} :catchall_55

    .line 72
    if-eqz v2, :cond_aa

    .line 73
    :try_start_a1
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_a4
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_a4} :catch_a5

    goto :goto_aa

    .line 75
    :catch_a5
    move-exception v5

    .line 76
    .local v5, "e2":Ljava/io/IOException;
    invoke-static {v1, v0, v5}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ab

    .line 77
    .end local v5    # "e2":Ljava/io/IOException;
    :cond_aa
    :goto_aa
    nop

    .line 69
    :goto_ab
    return-object v3

    .line 72
    .end local v4    # "e":Ljava/io/IOException;
    :goto_ac
    if-eqz v2, :cond_b7

    .line 73
    :try_start_ae
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_b2

    goto :goto_b7

    .line 75
    :catch_b2
    move-exception v4

    .line 76
    .local v4, "e2":Ljava/io/IOException;
    invoke-static {v1, v0, v4}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b8

    .line 77
    .end local v4    # "e2":Ljava/io/IOException;
    :cond_b7
    :goto_b7
    nop

    .line 78
    :goto_b8
    throw v3

    nop

    :array_ba
    .array-data 8
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private static blacklist takeLastErrorString()Ljava/lang/String;
    .registers 2

    .line 100
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkAssets;->sLastError:Ljava/lang/String;

    .line 101
    .local v0, "rv":Ljava/lang/String;
    const/4 v1, 0x0

    sput-object v1, Landroid/net/http/internal/org/chromium/base/ApkAssets;->sLastError:Ljava/lang/String;

    .line 102
    return-object v0
.end method
