.class public abstract Lcom/android/server/art/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field private static sWebviewPackageNamesCache:Ljava/util/Set;


# direct methods
.method public static getNative32BitAbi()Ljava/lang/String;
    .registers 2

    .line 70
    sget-object v0, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    array-length v1, v0

    if-lez v1, :cond_9

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getNative64BitAbi()Ljava/lang/String;
    .registers 2

    .line 62
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    array-length v1, v0

    if-lez v1, :cond_9

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getPreferredAbi()Ljava/lang/String;
    .registers 2

    .line 54
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static getWebviewPackageNames()Ljava/util/Set;
    .registers 5

    .line 89
    sget-object v0, Lcom/android/server/art/Constants;->sWebviewPackageNamesCache:Ljava/util/Set;

    if-nez v0, :cond_4a

    .line 90
    const-class v0, Lcom/android/server/art/Constants;

    monitor-enter v0

    .line 91
    :try_start_7
    sget-object v1, Lcom/android/server/art/Constants;->sWebviewPackageNamesCache:Ljava/util/Set;

    if-nez v1, :cond_46

    .line 92
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_29

    .line 93
    :try_start_f
    const-string v2, "config_webview_packages"

    const-string v3, "xml"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1d} :catch_2d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_1d} :catch_2b
    .catchall {:try_start_f .. :try_end_1d} :catchall_29

    .line 95
    :try_start_1d
    invoke-static {v1}, Lcom/android/server/art/Constants;->getWebviewPackageNames(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/android/server/art/Constants;->sWebviewPackageNamesCache:Ljava/util/Set;
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_2f

    if-eqz v1, :cond_46

    .line 96
    :try_start_25
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_2d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_25 .. :try_end_28} :catch_2b
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_46

    :catchall_29
    move-exception v1

    goto :goto_48

    :catch_2b
    move-exception v1

    goto :goto_3b

    :catch_2d
    move-exception v1

    goto :goto_41

    :catchall_2f
    move-exception v2

    if-eqz v1, :cond_3a

    .line 93
    :try_start_32
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception v1

    :try_start_37
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw v2
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3b} :catch_2d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_37 .. :try_end_3b} :catch_2b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_29

    .line 99
    :goto_3b
    :try_start_3b
    const-string v2, "Failed to parse webview packages config"

    invoke-static {v2, v1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_46

    .line 97
    :goto_41
    const-string v2, "Failed to get webview package names"

    invoke-static {v2, v1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    :cond_46
    :goto_46
    monitor-exit v0

    goto :goto_4a

    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3b .. :try_end_49} :catchall_29

    throw v1

    .line 104
    :cond_4a
    :goto_4a
    sget-object v0, Lcom/android/server/art/Constants;->sWebviewPackageNamesCache:Ljava/util/Set;

    return-object v0
.end method

.method public static getWebviewPackageNames(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 112
    :cond_5
    :goto_5
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_28

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 114
    const-string v1, "webviewprovider"

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x0

    .line 115
    const-string v2, "packageName"

    .line 116
    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 118
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 123
    :cond_28
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static getenv(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 75
    invoke-static {p0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isBootImageProfilingEnabled()Z
    .registers 3

    .line 81
    const-string v0, "dalvik.vm.profilebootclasspath"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 79
    const-string v2, "persist.device_config.runtime_native_boot.profilebootclasspath"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 82
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v2

    if-eqz v2, :cond_17

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    return v0

    :cond_17
    return v1
.end method
