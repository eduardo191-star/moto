.class public Lcom/android/internal/os/ZygoteInit;
.super Ljava/lang/Object;
.source "ZygoteInit.java"


# static fields
.field private static final blacklist ABI_LIST_ARG:Ljava/lang/String; = "--abi-list="

.field private static final blacklist LOGGING_DEBUG:Z

.field private static final blacklist LOG_BOOT_PROGRESS_PRELOAD_END:I = 0xbd6

.field private static final blacklist LOG_BOOT_PROGRESS_PRELOAD_START:I = 0xbcc

.field private static final blacklist PRELOADED_CLASSES:Ljava/lang/String; = "/system/etc/preloaded-classes"

.field private static final blacklist PROPERTY_DISABLE_GRAPHICS_DRIVER_PRELOADING:Ljava/lang/String; = "ro.zygote.disable_gl_preload"

.field private static final blacklist ROOT_GID:I = 0x0

.field private static final blacklist ROOT_UID:I = 0x0

.field private static final blacklist SOCKET_NAME_ARG:Ljava/lang/String; = "--socket-name="

.field private static final blacklist TAG:Ljava/lang/String; = "Zygote"

.field private static final blacklist UNPRIVILEGED_GID:I = 0x270f

.field private static final blacklist UNPRIVILEGED_UID:I = 0x270f

.field private static blacklist sCachedSystemServerClassLoader:Ljava/lang/ClassLoader;

.field private static blacklist sMtprofDisable:Z

.field private static blacklist sPreloadComplete:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 96
    const-string v0, "Zygote"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/os/ZygoteInit;->LOGGING_DEBUG:Z

    .line 116
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/internal/os/ZygoteInit;->sMtprofDisable:Z

    .line 153
    const/4 v0, 0x0

    sput-object v0, Lcom/android/internal/os/ZygoteInit;->sCachedSystemServerClassLoader:Ljava/lang/ClassLoader;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 992
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 993
    return-void
.end method

.method private static blacklist addBootEvent(Ljava/lang/String;)V
    .registers 6
    .param p0, "bootevent"    # Ljava/lang/String;

    .line 118
    const-string v0, "Failure close /proc/bootprof entry"

    const-string v1, "BOOTPROF"

    sget-boolean v2, Lcom/android/internal/os/ZygoteInit;->sMtprofDisable:Z

    if-eqz v2, :cond_9

    .line 119
    return-void

    .line 121
    :cond_9
    const/4 v2, 0x0

    .line 123
    .local v2, "fos":Ljava/io/FileOutputStream;
    :try_start_a
    new-instance v3, Ljava/io/FileOutputStream;

    const-string v4, "/proc/bootprof"

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    .line 124
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 125
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1c
    .catch Ljava/io/FileNotFoundException; {:try_start_a .. :try_end_1c} :catch_35
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_1c} :catch_28
    .catchall {:try_start_a .. :try_end_1c} :catchall_26

    .line 131
    nop

    .line 133
    :try_start_1d
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_20} :catch_21

    .line 136
    :goto_20
    goto :goto_42

    .line 134
    :catch_21
    move-exception v3

    .line 135
    .local v3, "e":Ljava/io/IOException;
    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_20

    .line 131
    :catchall_26
    move-exception v3

    goto :goto_43

    .line 128
    :catch_28
    move-exception v3

    .line 129
    .restart local v3    # "e":Ljava/io/IOException;
    :try_start_29
    const-string v4, "Failure open /proc/bootprof entry"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_26

    .line 131
    nop

    .end local v3    # "e":Ljava/io/IOException;
    if-eqz v2, :cond_42

    .line 133
    :try_start_31
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_34} :catch_21

    goto :goto_20

    .line 126
    :catch_35
    move-exception v3

    .line 127
    .local v3, "e":Ljava/io/FileNotFoundException;
    :try_start_36
    const-string v4, "Failure open /proc/bootprof, not found!"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_26

    .line 131
    nop

    .end local v3    # "e":Ljava/io/FileNotFoundException;
    if-eqz v2, :cond_42

    .line 133
    :try_start_3e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_21

    goto :goto_20

    .line 139
    :cond_42
    :goto_42
    return-void

    .line 131
    :goto_43
    if-eqz v2, :cond_4d

    .line 133
    :try_start_45
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_49

    .line 136
    goto :goto_4d

    .line 134
    :catch_49
    move-exception v4

    .line 135
    .local v4, "e":Ljava/io/IOException;
    invoke-static {v1, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 138
    .end local v4    # "e":Ljava/io/IOException;
    :cond_4d
    :goto_4d
    throw v3
.end method

.method private static blacklist beginPreload()V
    .registers 2

    .line 195
    const-string v0, "Zygote"

    const-string v1, "Calling ZygoteHooks.beginPreload()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-static {}, Ldalvik/system/ZygoteHooks;->onBeginPreload()V

    .line 198
    return-void
.end method

.method private static blacklist cacheNonBootClasspathClassLoaders()V
    .registers 27

    .line 413
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 417
    .local v0, "libs":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    new-instance v13, Landroid/content/pm/SharedLibraryInfo;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v2, "/system/framework/android.hidl.base-V1.0-java.jar"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    new-instance v1, Landroid/content/pm/SharedLibraryInfo;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v15, "/system/framework/android.hidl.manager-V1.0-java.jar"

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v14, v1

    invoke-direct/range {v14 .. v25}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    new-instance v1, Landroid/content/pm/SharedLibraryInfo;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-string v3, "/system/framework/android.test.base.jar"

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    invoke-static {}, Lcom/android/internal/os/Flags;->enableApacheHttpLegacyPreload()Z

    move-result v1

    if-eqz v1, :cond_63

    .line 435
    new-instance v1, Landroid/content/pm/SharedLibraryInfo;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-string v3, "/system/framework/org.apache.http.legacy.jar"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    :cond_63
    sget-boolean v1, Landroid/view/WindowManager;->HAS_WINDOW_EXTENSIONS_ON_DEVICE:Z

    if-eqz v1, :cond_cc

    .line 446
    new-instance v1, Ljava/io/File;

    .line 447
    invoke-static {}, Landroid/os/Environment;->getSystemExtDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "framework"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 448
    .local v1, "systemExtFrameworkPath":Ljava/lang/String;
    new-instance v14, Landroid/content/pm/SharedLibraryInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/androidx.window.extensions.jar"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-string v4, "androidx.window.extensions"

    const/4 v5, 0x0

    const-string v6, "androidx.window.extensions"

    const-wide/16 v7, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, v14

    invoke-direct/range {v2 .. v13}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    new-instance v2, Landroid/content/pm/SharedLibraryInfo;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/androidx.window.sidecar.jar"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v17, "androidx.window.sidecar"

    const/16 v18, 0x0

    const-string v19, "androidx.window.sidecar"

    const-wide/16 v20, -0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v15, v2

    invoke-direct/range {v15 .. v26}, Landroid/content/pm/SharedLibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;JILandroid/content/pm/VersionedPackage;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    .end local v1    # "systemExtFrameworkPath":Ljava/lang/String;
    :cond_cc
    invoke-static {}, Landroid/app/ApplicationLoaders;->getDefault()Landroid/app/ApplicationLoaders;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/ApplicationLoaders;->createAndCacheNonBootclasspathSystemClassLoaders(Ljava/util/List;)V

    .line 463
    return-void
.end method

.method static blacklist childZygoteInit([Ljava/lang/String;)Ljava/lang/Runnable;
    .registers 5
    .param p0, "argv"    # [Ljava/lang/String;

    .line 1030
    new-instance v0, Lcom/android/internal/os/RuntimeInit$Arguments;

    invoke-direct {v0, p0}, Lcom/android/internal/os/RuntimeInit$Arguments;-><init>([Ljava/lang/String;)V

    .line 1031
    .local v0, "args":Lcom/android/internal/os/RuntimeInit$Arguments;
    iget-object v1, v0, Lcom/android/internal/os/RuntimeInit$Arguments;->startClass:Ljava/lang/String;

    iget-object v2, v0, Lcom/android/internal/os/RuntimeInit$Arguments;->startArgs:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/android/internal/os/RuntimeInit;->findStaticMain(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;

    move-result-object v1

    return-object v1
.end method

.method static blacklist createPathClassLoader(Ljava/lang/String;I)Ljava/lang/ClassLoader;
    .registers 11
    .param p0, "classPath"    # Ljava/lang/String;
    .param p1, "targetSdkVersion"    # I

    .line 651
    const-string v0, "java.library.path"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 654
    .local v0, "libraryPath":Ljava/lang/String;
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v8

    .line 656
    .local v8, "parent":Ljava/lang/ClassLoader;
    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, v0

    move-object v3, v0

    move-object v4, v8

    move v5, p1

    invoke-static/range {v1 .. v7}, Lcom/android/internal/os/ClassLoaderFactory;->createClassLoader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;IZLjava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist createTertiaryZygote(Ljava/lang/String;)Lcom/android/internal/os/ZygoteServer;
    .registers 6
    .param p0, "zygoteSocketName"    # Ljava/lang/String;

    .line 796
    const/4 v0, 0x0

    .line 798
    .local v0, "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    const/4 v1, 0x2

    .line 800
    .local v1, "enableHbtDynOffSetting":I
    const-string v2, "zygote_tertiary"

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 805
    nop

    .line 806
    const/16 v2, 0x22

    invoke-static {v2}, Lcom/mediatek/internal/os/BoardApiLevelChecker;->check(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1f

    .line 807
    const-string v2, "ro.vendor.mtk.hbt_dyn_type"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1f

    const/4 v3, 0x1

    goto :goto_20

    :cond_1f
    nop

    .line 805
    :goto_20
    invoke-static {v3}, Lcom/android/internal/os/Zygote;->initNativeHBTState(Z)V

    .line 810
    invoke-static {}, Ldalvik/system/ZygoteHooks;->stopZygoteNoThreadCreation()V

    .line 812
    const-string v2, "usap_pool_tertiary"

    .line 813
    .local v2, "usapSocketName":Ljava/lang/String;
    new-instance v3, Lcom/android/internal/os/ZygoteServer;

    invoke-direct {v3, p0, v2}, Lcom/android/internal/os/ZygoteServer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v3

    .line 816
    .end local v2    # "usapSocketName":Ljava/lang/String;
    :cond_2e
    return-object v0
.end method

.method private static blacklist endPreload()V
    .registers 2

    .line 201
    invoke-static {}, Ldalvik/system/ZygoteHooks;->onEndPreload()V

    .line 203
    const-string v0, "Zygote"

    const-string v1, "Called ZygoteHooks.endPreload()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return-void
.end method

.method private static blacklist forkSystemServer(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/ZygoteServer;)Ljava/lang/Runnable;
    .registers 22
    .param p0, "abiList"    # Ljava/lang/String;
    .param p1, "socketName"    # Ljava/lang/String;
    .param p2, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;

    .line 668
    sget v1, Landroid/system/OsConstants;->CAP_IPC_LOCK:I

    sget v2, Landroid/system/OsConstants;->CAP_KILL:I

    sget v3, Landroid/system/OsConstants;->CAP_NET_ADMIN:I

    sget v4, Landroid/system/OsConstants;->CAP_NET_BIND_SERVICE:I

    sget v5, Landroid/system/OsConstants;->CAP_NET_BROADCAST:I

    sget v6, Landroid/system/OsConstants;->CAP_NET_RAW:I

    sget v7, Landroid/system/OsConstants;->CAP_SYS_MODULE:I

    sget v8, Landroid/system/OsConstants;->CAP_SYS_NICE:I

    sget v9, Landroid/system/OsConstants;->CAP_SYS_PTRACE:I

    sget v10, Landroid/system/OsConstants;->CAP_SYS_TIME:I

    sget v11, Landroid/system/OsConstants;->CAP_SYS_TTY_CONFIG:I

    sget v12, Landroid/system/OsConstants;->CAP_WAKE_ALARM:I

    sget v13, Landroid/system/OsConstants;->CAP_BLOCK_SUSPEND:I

    filled-new-array/range {v1 .. v13}, [I

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->posixCapabilitiesAsBits([I)J

    move-result-wide v1

    .line 684
    .local v1, "capabilities":J
    new-instance v0, Landroid/system/StructCapUserHeader;

    sget v3, Landroid/system/OsConstants;->_LINUX_CAPABILITY_VERSION_3:I

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Landroid/system/StructCapUserHeader;-><init>(II)V

    move-object v3, v0

    .line 688
    .local v3, "header":Landroid/system/StructCapUserHeader;
    :try_start_2b
    invoke-static {v3}, Landroid/system/Os;->capget(Landroid/system/StructCapUserHeader;)[Landroid/system/StructCapUserData;

    move-result-object v0
    :try_end_2f
    .catch Landroid/system/ErrnoException; {:try_start_2b .. :try_end_2f} :catch_159

    move-object v5, v0

    .line 691
    .local v5, "data":[Landroid/system/StructCapUserData;
    nop

    .line 692
    aget-object v0, v5, v4

    iget v0, v0, Landroid/system/StructCapUserData;->effective:I

    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v6

    const/4 v0, 0x1

    aget-object v0, v5, v0

    iget v0, v0, Landroid/system/StructCapUserData;->effective:I

    .line 693
    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v8

    const/16 v0, 0x20

    shl-long/2addr v8, v0

    or-long/2addr v6, v8

    and-long/2addr v1, v6

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "--capabilities="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "--target-sdk-version=10000"

    const-string v13, "com.android.server.SystemServer"

    const-string v6, "--setuid=1000"

    const-string v7, "--setgid=1000"

    const-string v8, "--setgroups=1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1018,1021,1023,1024,1032,1065,3001,3002,3003,3005,3006,3007,3009,3010,3011,3012"

    const-string v10, "--nice-name=system_server"

    const-string v11, "--runtime-args"

    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 712
    .local v4, "args":[Ljava/lang/String;
    :try_start_77
    new-instance v0, Lcom/android/internal/os/ZygoteCommandBuffer;

    invoke-direct {v0, v4}, Lcom/android/internal/os/ZygoteCommandBuffer;-><init>([Ljava/lang/String;)V
    :try_end_7c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_77 .. :try_end_7c} :catch_152

    move-object v6, v0

    .line 714
    .local v6, "commandBuffer":Lcom/android/internal/os/ZygoteCommandBuffer;
    :try_start_7d
    invoke-static {v6}, Lcom/android/internal/os/ZygoteArguments;->getInstance(Lcom/android/internal/os/ZygoteCommandBuffer;)Lcom/android/internal/os/ZygoteArguments;

    move-result-object v0
    :try_end_81
    .catch Ljava/io/EOFException; {:try_start_7d .. :try_end_81} :catch_147
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7d .. :try_end_81} :catch_152

    .line 717
    .local v0, "parsedArgs":Lcom/android/internal/os/ZygoteArguments;
    nop

    .line 718
    :try_start_82
    invoke-virtual {v6}, Lcom/android/internal/os/ZygoteCommandBuffer;->close()V

    .line 719
    invoke-static {v0}, Lcom/android/internal/os/Zygote;->applyDebuggerSystemProperty(Lcom/android/internal/os/ZygoteArguments;)V

    .line 720
    invoke-static {v0}, Lcom/android/internal/os/Zygote;->applyInvokeWithSystemProperty(Lcom/android/internal/os/ZygoteArguments;)V

    .line 722
    invoke-static {}, Lcom/android/internal/os/Zygote;->nativeSupportsMemoryTagging()Z

    move-result v7

    if-eqz v7, :cond_f6

    .line 723
    const-string v7, "persist.arm64.memtag.system_server"

    const-string v8, ""

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 724
    .local v7, "mode":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8
    :try_end_9d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_82 .. :try_end_9d} :catch_152

    const-string v9, "async"

    if-eqz v8, :cond_a8

    .line 728
    :try_start_a1
    const-string v8, "persist.arm64.memtag.default"

    invoke-static {v8, v9}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v7, v8

    .line 730
    :cond_a8
    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b6

    .line 731
    iget v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    const/high16 v9, 0x100000

    or-int/2addr v8, v9

    iput v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    goto :goto_104

    .line 732
    :cond_b6
    const-string v8, "sync"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c6

    .line 733
    iget v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    const/high16 v9, 0x180000

    or-int/2addr v8, v9

    iput v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    goto :goto_104

    .line 734
    :cond_c6
    const-string v8, "off"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_104

    .line 736
    iget v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    invoke-static {}, Lcom/android/internal/os/Zygote;->nativeCurrentTaggingLevel()I

    move-result v9

    or-int/2addr v8, v9

    iput v8, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    .line 737
    const-string v8, "Zygote"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Unknown memory tag level for the system server: \""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_104

    .line 739
    .end local v7    # "mode":Ljava/lang/String;
    :cond_f6
    invoke-static {}, Lcom/android/internal/os/Zygote;->nativeSupportsTaggedPointers()Z

    move-result v7

    if-eqz v7, :cond_104

    .line 742
    iget v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    const/high16 v8, 0x80000

    or-int/2addr v7, v8

    iput v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    goto :goto_105

    .line 739
    :cond_104
    :goto_104
    nop

    .line 747
    :goto_105
    iget v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    const/high16 v8, 0x200000

    or-int/2addr v7, v8

    iput v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    .line 749
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->shouldProfileSystemServer()Z

    move-result v7

    if-eqz v7, :cond_118

    .line 750
    iget v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    or-int/lit16 v7, v7, 0x4000

    iput v7, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    .line 754
    :cond_118
    iget v8, v0, Lcom/android/internal/os/ZygoteArguments;->mUid:I

    iget v9, v0, Lcom/android/internal/os/ZygoteArguments;->mGid:I

    iget-object v10, v0, Lcom/android/internal/os/ZygoteArguments;->mGids:[I

    iget v11, v0, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    iget-wide v13, v0, Lcom/android/internal/os/ZygoteArguments;->mPermittedCapabilities:J

    move-wide v15, v13

    iget-wide v12, v0, Lcom/android/internal/os/ZygoteArguments;->mEffectiveCapabilities:J

    const/4 v7, 0x0

    move-wide/from16 v17, v12

    move-object v12, v7

    move-wide v13, v15

    move-wide/from16 v15, v17

    invoke-static/range {v8 .. v16}, Lcom/android/internal/os/Zygote;->forkSystemServer(II[II[[IJJ)I

    move-result v7
    :try_end_130
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a1 .. :try_end_130} :catch_152

    move v6, v7

    .line 763
    .local v6, "pid":I
    nop

    .line 766
    if-nez v6, :cond_145

    .line 767
    invoke-static/range {p0 .. p0}, Lcom/android/internal/os/ZygoteInit;->hasSecondZygote(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_13d

    .line 768
    invoke-static/range {p1 .. p1}, Lcom/android/internal/os/ZygoteInit;->waitForSecondaryZygote(Ljava/lang/String;)V

    .line 771
    :cond_13d
    invoke-virtual/range {p2 .. p2}, Lcom/android/internal/os/ZygoteServer;->closeServerSocket()V

    .line 772
    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->handleSystemServerProcess(Lcom/android/internal/os/ZygoteArguments;)Ljava/lang/Runnable;

    move-result-object v7

    return-object v7

    .line 775
    :cond_145
    const/4 v7, 0x0

    return-object v7

    .line 715
    .end local v0    # "parsedArgs":Lcom/android/internal/os/ZygoteArguments;
    .local v6, "commandBuffer":Lcom/android/internal/os/ZygoteCommandBuffer;
    :catch_147
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 716
    .local v0, "e":Ljava/io/EOFException;
    :try_start_14a
    new-instance v7, Ljava/lang/AssertionError;

    const-string v8, "Unexpected argument error for forking system server"

    invoke-direct {v7, v8, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v1    # "capabilities":J
    .end local v3    # "header":Landroid/system/StructCapUserHeader;
    .end local v4    # "args":[Ljava/lang/String;
    .end local v5    # "data":[Landroid/system/StructCapUserData;
    .end local p0    # "abiList":Ljava/lang/String;
    .end local p1    # "socketName":Ljava/lang/String;
    .end local p2    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    throw v7
    :try_end_152
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14a .. :try_end_152} :catch_152

    .line 761
    .end local v0    # "e":Ljava/io/EOFException;
    .end local v6    # "commandBuffer":Lcom/android/internal/os/ZygoteCommandBuffer;
    .restart local v1    # "capabilities":J
    .restart local v3    # "header":Landroid/system/StructCapUserHeader;
    .restart local v4    # "args":[Ljava/lang/String;
    .restart local v5    # "data":[Landroid/system/StructCapUserData;
    .restart local p0    # "abiList":Ljava/lang/String;
    .restart local p1    # "socketName":Ljava/lang/String;
    .restart local p2    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    :catch_152
    move-exception v0

    .line 762
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v6

    .line 689
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    .end local v4    # "args":[Ljava/lang/String;
    .end local v5    # "data":[Landroid/system/StructCapUserData;
    :catch_159
    move-exception v0

    move-object v4, v0

    move-object v0, v4

    .line 690
    .local v0, "ex":Landroid/system/ErrnoException;
    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "Failed to capget()"

    invoke-direct {v4, v5, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method private static blacklist gcAndFinalize()V
    .registers 0

    .line 470
    invoke-static {}, Ldalvik/system/ZygoteHooks;->gcAndFinalize()V

    .line 471
    return-void
.end method

.method private static blacklist getOrCreateSystemServerClassLoader()Ljava/lang/ClassLoader;
    .registers 2

    .line 544
    sget-object v0, Lcom/android/internal/os/ZygoteInit;->sCachedSystemServerClassLoader:Ljava/lang/ClassLoader;

    if-nez v0, :cond_14

    .line 545
    const-string v0, "SYSTEMSERVERCLASSPATH"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 546
    .local v0, "systemServerClasspath":Ljava/lang/String;
    if-eqz v0, :cond_14

    .line 547
    const/16 v1, 0x2710

    invoke-static {v0, v1}, Lcom/android/internal/os/ZygoteInit;->createPathClassLoader(Ljava/lang/String;I)Ljava/lang/ClassLoader;

    move-result-object v1

    sput-object v1, Lcom/android/internal/os/ZygoteInit;->sCachedSystemServerClassLoader:Ljava/lang/ClassLoader;

    .line 551
    .end local v0    # "systemServerClasspath":Ljava/lang/String;
    :cond_14
    sget-object v0, Lcom/android/internal/os/ZygoteInit;->sCachedSystemServerClassLoader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method private static blacklist handleSystemServerProcess(Lcom/android/internal/os/ZygoteArguments;)Ljava/lang/Runnable;
    .registers 13
    .param p0, "parsedArgs"    # Lcom/android/internal/os/ZygoteArguments;

    .line 478
    const-string v0, "Zygote"

    sget v1, Landroid/system/OsConstants;->S_IRWXG:I

    sget v2, Landroid/system/OsConstants;->S_IRWXO:I

    or-int/2addr v1, v2

    invoke-static {v1}, Landroid/system/Os;->umask(I)I

    .line 480
    iget-object v1, p0, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 481
    iget-object v1, p0, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Process;->setArgV0(Ljava/lang/String;)V

    .line 484
    :cond_13
    const-string v1, "SYSTEMSERVERCLASSPATH"

    invoke-static {v1}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 485
    .local v1, "systemServerClasspath":Ljava/lang/String;
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_52

    .line 488
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->shouldProfileSystemServer()Z

    move-result v5

    if-eqz v5, :cond_52

    sget-boolean v5, Landroid/os/Build;->IS_USERDEBUG:Z

    if-nez v5, :cond_2c

    sget-boolean v5, Landroid/os/Build;->IS_ENG:Z

    if-eqz v5, :cond_52

    .line 490
    :cond_2c
    :try_start_2c
    const-string v5, "Preparing system server profile"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    const-string v5, "STANDALONE_SYSTEMSERVER_JARS"

    .line 492
    invoke-static {v5}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 493
    .local v5, "standaloneSystemServerJars":Ljava/lang/String;
    if-eqz v5, :cond_46

    .line 494
    const-string v6, ":"

    new-array v7, v4, [Ljava/lang/CharSequence;

    aput-object v1, v7, v3

    aput-object v5, v7, v2

    invoke-static {v6, v7}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    goto :goto_47

    .line 495
    :cond_46
    move-object v6, v1

    :goto_47
    nop

    .line 496
    .local v6, "systemServerPaths":Ljava/lang/String;
    invoke-static {v6}, Lcom/android/internal/os/ZygoteInit;->prepareSystemServerProfile(Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_4b} :catch_4c

    .line 499
    .end local v5    # "standaloneSystemServerJars":Ljava/lang/String;
    .end local v6    # "systemServerPaths":Ljava/lang/String;
    goto :goto_52

    .line 497
    :catch_4c
    move-exception v5

    .line 498
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "Failed to set up system server profile"

    invoke-static {v0, v6, v5}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 503
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_52
    :goto_52
    iget-object v0, p0, Lcom/android/internal/os/ZygoteArguments;->mInvokeWith:Ljava/lang/String;

    if-eqz v0, :cond_80

    .line 504
    iget-object v0, p0, Lcom/android/internal/os/ZygoteArguments;->mRemainingArgs:[Ljava/lang/String;

    .line 508
    .local v0, "args":[Ljava/lang/String;
    if-eqz v1, :cond_69

    .line 509
    array-length v5, v0

    add-int/2addr v5, v4

    new-array v5, v5, [Ljava/lang/String;

    .line 510
    .local v5, "amendedArgs":[Ljava/lang/String;
    const-string v6, "-cp"

    aput-object v6, v5, v3

    .line 511
    aput-object v1, v5, v2

    .line 512
    array-length v2, v0

    invoke-static {v0, v3, v5, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 513
    move-object v0, v5

    .line 516
    .end local v5    # "amendedArgs":[Ljava/lang/String;
    :cond_69
    iget-object v6, p0, Lcom/android/internal/os/ZygoteArguments;->mInvokeWith:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    iget v8, p0, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    .line 518
    invoke-static {}, Ldalvik/system/VMRuntime;->getCurrentInstructionSet()Ljava/lang/String;

    move-result-object v9

    .line 516
    const/4 v10, 0x0

    move-object v11, v0

    invoke-static/range {v6 .. v11}, Lcom/android/internal/os/WrapperInit;->execApplication(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    .line 520
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Unexpected return from WrapperInit.execApplication"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 522
    .end local v0    # "args":[Ljava/lang/String;
    :cond_80
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->getOrCreateSystemServerClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 523
    .local v0, "cl":Ljava/lang/ClassLoader;
    if-eqz v0, :cond_8d

    .line 524
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 530
    :cond_8d
    iget v2, p0, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    iget-object v3, p0, Lcom/android/internal/os/ZygoteArguments;->mDisabledCompatChanges:[J

    iget-object v4, p0, Lcom/android/internal/os/ZygoteArguments;->mRemainingArgs:[Ljava/lang/String;

    invoke-static {v2, v3, v4, v0}, Lcom/android/internal/os/ZygoteInit;->zygoteInit(I[J[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist hasSecondZygote(Ljava/lang/String;)Z
    .registers 2
    .param p0, "abiList"    # Ljava/lang/String;

    .line 973
    sget-boolean v0, Landroid/os/Build;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    if-eqz v0, :cond_6

    .line 974
    const/4 v0, 0x0

    return v0

    .line 976
    :cond_6
    const-string v0, "ro.product.cpu.abilist"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static blacklist isExperimentEnabled(Ljava/lang/String;)Z
    .registers 4
    .param p0, "experiment"    # Ljava/lang/String;

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dalvik.vm."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 272
    .local v0, "defaultValue":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persist.device_config.runtime_native_boot."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    return v1
.end method

.method static blacklist isPreloadComplete()Z
    .registers 1

    .line 986
    sget-boolean v0, Lcom/android/internal/os/ZygoteInit;->sPreloadComplete:Z

    return v0
.end method

.method static blacklist lazyPreload()V
    .registers 4

    .line 188
    sget-boolean v0, Lcom/android/internal/os/ZygoteInit;->sPreloadComplete:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 189
    const-string v0, "Zygote"

    const-string v1, "Lazily preloading resources."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    new-instance v0, Landroid/util/TimingsTraceLog;

    const-string v1, "ZygoteInitTiming_lazy"

    const-wide/16 v2, 0x4000

    invoke-direct {v0, v1, v2, v3}, Landroid/util/TimingsTraceLog;-><init>(Ljava/lang/String;J)V

    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->preload(Landroid/util/TimingsTraceLog;)V

    .line 192
    return-void
.end method

.method public static greylist main([Ljava/lang/String;)V
    .registers 19
    .param p0, "argv"    # [Ljava/lang/String;

    .line 833
    move-object/from16 v1, p0

    const-string v0, "--socket-name="

    const-string v2, "--abi-list="

    const-string v3, "Zygote"

    const/4 v4, 0x0

    .line 837
    .local v4, "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    invoke-static {}, Ldalvik/system/ZygoteHooks;->startZygoteNoThreadCreation()V

    .line 841
    const/4 v5, 0x0

    :try_start_d
    invoke-static {v5, v5}, Landroid/system/Os;->setpgid(II)V
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_d .. :try_end_10} :catch_15f

    .line 844
    nop

    .line 849
    :try_start_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 850
    .local v5, "startTime":J
    const-string v7, "1"

    const-string v8, "sys.boot_completed"

    .line 851
    invoke-static {v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 850
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 853
    .local v7, "isRuntimeRestarted":Z
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v8
    :try_end_25
    .catchall {:try_start_11 .. :try_end_25} :catchall_14e

    if-eqz v8, :cond_2d

    :try_start_27
    const-string v8, "Zygote64Timing"
    :try_end_29
    .catchall {:try_start_27 .. :try_end_29} :catchall_2a

    goto :goto_2f

    .line 950
    .end local v5    # "startTime":J
    .end local v7    # "isRuntimeRestarted":Z
    :catchall_2a
    move-exception v0

    goto/16 :goto_151

    .line 853
    .restart local v5    # "startTime":J
    .restart local v7    # "isRuntimeRestarted":Z
    :cond_2d
    :try_start_2d
    const-string v8, "Zygote32Timing"

    .line 854
    .local v8, "bootTimeTag":Ljava/lang/String;
    :goto_2f
    new-instance v9, Landroid/util/TimingsTraceLog;

    const-wide/16 v10, 0x4000

    invoke-direct {v9, v8, v10, v11}, Landroid/util/TimingsTraceLog;-><init>(Ljava/lang/String;J)V

    .line 856
    .local v9, "bootTimingsTraceLog":Landroid/util/TimingsTraceLog;
    const-string v10, "ZygoteInit"

    invoke-virtual {v9, v10}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 857
    invoke-static {}, Lcom/android/internal/os/RuntimeInit;->preForkInit()V
    :try_end_3e
    .catchall {:try_start_2d .. :try_end_3e} :catchall_14e

    .line 859
    const/4 v10, 0x0

    .line 860
    .local v10, "startSystemServer":Z
    const-string v11, "zygote"

    move-object v12, v11

    .line 861
    .local v12, "zygoteSocketName":Ljava/lang/String;
    const/4 v13, 0x0

    .line 862
    .local v13, "abiList":Ljava/lang/String;
    const/4 v14, 0x0

    .line 863
    .local v14, "enableLazyPreload":Z
    const/4 v15, 0x1

    .local v15, "i":I
    :goto_45
    move-object/from16 v16, v4

    .end local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .local v16, "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    :try_start_47
    array-length v4, v1

    if-ge v15, v4, :cond_af

    .line 864
    const-string v4, "start-system-server"

    move-object/from16 v17, v8

    .end local v8    # "bootTimeTag":Ljava/lang/String;
    .local v17, "bootTimeTag":Ljava/lang/String;
    aget-object v8, v1, v15

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 865
    const/4 v4, 0x1

    move v10, v4

    .end local v10    # "startSystemServer":Z
    .local v4, "startSystemServer":Z
    goto :goto_8d

    .line 866
    .end local v4    # "startSystemServer":Z
    .restart local v10    # "startSystemServer":Z
    :cond_59
    const-string v4, "--enable-lazy-preload"

    aget-object v8, v1, v15

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_66

    .line 867
    const/4 v4, 0x1

    move v14, v4

    .end local v14    # "enableLazyPreload":Z
    .local v4, "enableLazyPreload":Z
    goto :goto_8d

    .line 868
    .end local v4    # "enableLazyPreload":Z
    .restart local v14    # "enableLazyPreload":Z
    :cond_66
    aget-object v4, v1, v15

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7a

    .line 869
    aget-object v4, v1, v15

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    move-object v13, v4

    .end local v13    # "abiList":Ljava/lang/String;
    .local v4, "abiList":Ljava/lang/String;
    goto :goto_8d

    .line 870
    .end local v4    # "abiList":Ljava/lang/String;
    .restart local v13    # "abiList":Ljava/lang/String;
    :cond_7a
    aget-object v4, v1, v15

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_94

    .line 871
    aget-object v4, v1, v15

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .line 863
    :goto_8d
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, v16

    move-object/from16 v8, v17

    goto :goto_45

    .line 873
    :cond_94
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown command line argument: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v4, v1, v15

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .end local p0    # "argv":[Ljava/lang/String;
    throw v0

    .line 863
    .end local v17    # "bootTimeTag":Ljava/lang/String;
    .restart local v8    # "bootTimeTag":Ljava/lang/String;
    .restart local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local p0    # "argv":[Ljava/lang/String;
    :cond_af
    move-object/from16 v17, v8

    .line 877
    .end local v8    # "bootTimeTag":Ljava/lang/String;
    .end local v15    # "i":I
    .restart local v17    # "bootTimeTag":Ljava/lang/String;
    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 878
    .local v0, "isPrimaryZygote":Z
    if-nez v7, :cond_ce

    .line 879
    const/16 v2, 0xf0

    if-eqz v0, :cond_c1

    .line 880
    const/16 v4, 0x11

    invoke-static {v2, v4, v5, v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V

    goto :goto_ce

    .line 883
    :cond_c1
    const-string v4, "zygote_secondary"

    invoke-virtual {v12, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ce

    .line 884
    const/16 v4, 0x12

    invoke-static {v2, v4, v5, v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V

    .line 890
    :cond_ce
    :goto_ce
    if-eqz v13, :cond_142

    .line 896
    if-nez v14, :cond_f6

    .line 897
    const-string v2, "ZygotePreload"

    invoke-virtual {v9, v2}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 898
    nop

    .line 899
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 898
    const/16 v4, 0xbcc

    invoke-static {v4, v1, v2}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 901
    const-string v1, "Zygote:Preload Start"

    invoke-static {v1}, Lcom/android/internal/os/ZygoteInit;->addBootEvent(Ljava/lang/String;)V

    .line 903
    invoke-static {v9}, Lcom/android/internal/os/ZygoteInit;->preload(Landroid/util/TimingsTraceLog;)V

    .line 904
    nop

    .line 905
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 904
    const/16 v4, 0xbd6

    invoke-static {v4, v1, v2}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 906
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 910
    :cond_f6
    const-string v1, "PostZygoteInitGC"

    invoke-virtual {v9, v1}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 911
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->gcAndFinalize()V

    .line 912
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 914
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 917
    invoke-static {v12}, Lcom/android/internal/os/ZygoteInit;->createTertiaryZygote(Ljava/lang/String;)Lcom/android/internal/os/ZygoteServer;

    move-result-object v1
    :try_end_108
    .catchall {:try_start_47 .. :try_end_108} :catchall_14a

    move-object v4, v1

    .line 919
    .end local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .local v4, "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    if-nez v4, :cond_11c

    .line 922
    :try_start_10b
    invoke-static {v0}, Lcom/android/internal/os/Zygote;->initNativeState(Z)V

    .line 924
    const-string v1, "Zygote:Preload End"

    invoke-static {v1}, Lcom/android/internal/os/ZygoteInit;->addBootEvent(Ljava/lang/String;)V

    .line 926
    invoke-static {}, Ldalvik/system/ZygoteHooks;->stopZygoteNoThreadCreation()V

    .line 928
    new-instance v1, Lcom/android/internal/os/ZygoteServer;

    invoke-direct {v1, v0}, Lcom/android/internal/os/ZygoteServer;-><init>(Z)V

    move-object v4, v1

    .line 934
    :cond_11c
    if-eqz v10, :cond_12d

    .line 935
    invoke-static {v13, v12, v4}, Lcom/android/internal/os/ZygoteInit;->forkSystemServer(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/ZygoteServer;)Ljava/lang/Runnable;

    move-result-object v1

    .line 939
    .local v1, "r":Ljava/lang/Runnable;
    if-eqz v1, :cond_12d

    .line 940
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_127
    .catchall {:try_start_10b .. :try_end_127} :catchall_2a

    .line 954
    if-eqz v4, :cond_12c

    .line 955
    invoke-virtual {v4}, Lcom/android/internal/os/ZygoteServer;->closeServerSocket()V

    .line 941
    :cond_12c
    return-void

    .line 945
    .end local v1    # "r":Ljava/lang/Runnable;
    :cond_12d
    :try_start_12d
    const-string v1, "Accepting command socket connections"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    invoke-virtual {v4, v13}, Lcom/android/internal/os/ZygoteServer;->runSelectLoop(Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v1
    :try_end_136
    .catchall {:try_start_12d .. :try_end_136} :catchall_2a

    move-object v0, v1

    .line 954
    .end local v5    # "startTime":J
    .end local v7    # "isRuntimeRestarted":Z
    .end local v9    # "bootTimingsTraceLog":Landroid/util/TimingsTraceLog;
    .end local v10    # "startSystemServer":Z
    .end local v12    # "zygoteSocketName":Ljava/lang/String;
    .end local v13    # "abiList":Ljava/lang/String;
    .end local v14    # "enableLazyPreload":Z
    .end local v17    # "bootTimeTag":Ljava/lang/String;
    .local v0, "caller":Ljava/lang/Runnable;
    if-eqz v4, :cond_13c

    .line 955
    invoke-virtual {v4}, Lcom/android/internal/os/ZygoteServer;->closeServerSocket()V

    .line 961
    :cond_13c
    if-eqz v0, :cond_141

    .line 962
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 964
    :cond_141
    return-void

    .line 891
    .end local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .local v0, "isPrimaryZygote":Z
    .restart local v5    # "startTime":J
    .restart local v7    # "isRuntimeRestarted":Z
    .restart local v9    # "bootTimingsTraceLog":Landroid/util/TimingsTraceLog;
    .restart local v10    # "startSystemServer":Z
    .restart local v12    # "zygoteSocketName":Ljava/lang/String;
    .restart local v13    # "abiList":Ljava/lang/String;
    .restart local v14    # "enableLazyPreload":Z
    .restart local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local v17    # "bootTimeTag":Ljava/lang/String;
    :cond_142
    :try_start_142
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "No ABI list supplied."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .end local p0    # "argv":[Ljava/lang/String;
    throw v1
    :try_end_14a
    .catchall {:try_start_142 .. :try_end_14a} :catchall_14a

    .line 950
    .end local v0    # "isPrimaryZygote":Z
    .end local v5    # "startTime":J
    .end local v7    # "isRuntimeRestarted":Z
    .end local v9    # "bootTimingsTraceLog":Landroid/util/TimingsTraceLog;
    .end local v10    # "startSystemServer":Z
    .end local v12    # "zygoteSocketName":Ljava/lang/String;
    .end local v13    # "abiList":Ljava/lang/String;
    .end local v14    # "enableLazyPreload":Z
    .end local v17    # "bootTimeTag":Ljava/lang/String;
    .restart local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local p0    # "argv":[Ljava/lang/String;
    :catchall_14a
    move-exception v0

    move-object/from16 v4, v16

    goto :goto_151

    .end local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    :catchall_14e
    move-exception v0

    move-object/from16 v16, v4

    .line 951
    .local v0, "ex":Ljava/lang/Throwable;
    :goto_151
    :try_start_151
    const-string v1, "System zygote died with fatal exception"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 952
    nop

    .end local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .end local p0    # "argv":[Ljava/lang/String;
    throw v0
    :try_end_158
    .catchall {:try_start_151 .. :try_end_158} :catchall_158

    .line 954
    .end local v0    # "ex":Ljava/lang/Throwable;
    .restart local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local p0    # "argv":[Ljava/lang/String;
    :catchall_158
    move-exception v0

    if-eqz v4, :cond_15e

    .line 955
    invoke-virtual {v4}, Lcom/android/internal/os/ZygoteServer;->closeServerSocket()V

    .line 957
    :cond_15e
    throw v0

    .line 842
    :catch_15f
    move-exception v0

    move-object/from16 v16, v4

    move-object v1, v0

    .end local v4    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    .restart local v16    # "zygoteServer":Lcom/android/internal/os/ZygoteServer;
    move-object v0, v1

    .line 843
    .local v0, "ex":Landroid/system/ErrnoException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to setpgid(0,0)"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist maybePreloadGraphicsDriver()V
    .registers 2

    .line 230
    const-string v0, "ro.zygote.disable_gl_preload"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    .line 231
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->nativePreloadGraphicsDriver()V

    .line 233
    :cond_c
    return-void
.end method

.method private static native blacklist nativePreloadAppProcessHALs()V
.end method

.method static native blacklist nativePreloadGraphicsDriver()V
.end method

.method private static native blacklist nativeZygoteInit()V
.end method

.method private static varargs blacklist posixCapabilitiesAsBits([I)J
    .registers 8
    .param p0, "capabilities"    # [I

    .line 782
    const-wide/16 v0, 0x0

    .line 783
    .local v0, "result":J
    array-length v2, p0

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_1f

    aget v4, p0, v3

    .line 784
    .local v4, "capability":I
    if-ltz v4, :cond_15

    sget v5, Landroid/system/OsConstants;->CAP_LAST_CAP:I

    if-gt v4, v5, :cond_15

    .line 787
    const-wide/16 v5, 0x1

    shl-long/2addr v5, v4

    or-long/2addr v0, v5

    .line 783
    .end local v4    # "capability":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 785
    .restart local v4    # "capability":I
    :cond_15
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 789
    .end local v4    # "capability":I
    :cond_1f
    return-wide v0
.end method

.method private static blacklist prefetchStandaloneSystemServerJars()V
    .registers 8

    .line 559
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->shouldProfileSystemServer()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 564
    return-void

    .line 566
    :cond_7
    const-string v0, "STANDALONE_SYSTEMSERVER_JARS"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 567
    .local v0, "envStr":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 568
    return-void

    .line 570
    :cond_14
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_41

    aget-object v4, v1, v3

    .line 572
    .local v4, "jar":Ljava/lang/String;
    nop

    .line 573
    :try_start_21
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->getOrCreateSystemServerClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 572
    invoke-static {v4, v5}, Lcom/android/internal/os/SystemServerClassLoaderFactory;->createClassLoader(Ljava/lang/String;Ljava/lang/ClassLoader;)Ldalvik/system/PathClassLoader;
    :try_end_28
    .catch Ljava/lang/Error; {:try_start_21 .. :try_end_28} :catch_29

    .line 580
    goto :goto_3e

    .line 574
    :catch_29
    move-exception v5

    .line 577
    .local v5, "e":Ljava/lang/Error;
    nop

    .line 579
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 578
    const-string v7, "Failed to prefetch standalone system server jar \"%s\": %s"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 577
    const-string v7, "Zygote"

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    .end local v4    # "jar":Ljava/lang/String;
    .end local v5    # "e":Ljava/lang/Error;
    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 582
    :cond_41
    return-void
.end method

.method static blacklist preload(Landroid/util/TimingsTraceLog;)V
    .registers 5
    .param p0, "bootTimingsTraceLog"    # Landroid/util/TimingsTraceLog;

    .line 156
    const-string v0, "begin preload"

    const-string v1, "Zygote"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    const-string v0, "BeginPreload"

    invoke-virtual {p0, v0}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 158
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->beginPreload()V

    .line 159
    invoke-virtual {p0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 160
    const-string v0, "PreloadClasses"

    invoke-virtual {p0, v0}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 161
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->preloadClasses()V

    .line 162
    invoke-virtual {p0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 163
    const-string v0, "CacheNonBootClasspathClassLoaders"

    invoke-virtual {p0, v0}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 164
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->cacheNonBootClasspathClassLoaders()V

    .line 165
    invoke-virtual {p0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 166
    const-string v0, "PreloadResources"

    invoke-virtual {p0, v0}, Landroid/util/TimingsTraceLog;->traceBegin(Ljava/lang/String;)V

    .line 167
    invoke-static {}, Landroid/content/res/Resources;->preloadResources()V

    .line 168
    invoke-virtual {p0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 169
    const-string v0, "PreloadAppProcessHALs"

    const-wide/16 v2, 0x4000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 170
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->nativePreloadAppProcessHALs()V

    .line 171
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 172
    const-string v0, "PreloadGraphicsDriver"

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 173
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->maybePreloadGraphicsDriver()V

    .line 174
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 175
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->preloadSharedLibraries()V

    .line 176
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->preloadTextResources()V

    .line 179
    invoke-static {}, Landroid/webkit/WebViewFactory;->prepareWebViewInZygote()V

    .line 180
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->endPreload()V

    .line 181
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->warmUpJcaProviders()V

    .line 182
    const-string v0, "end preload"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/internal/os/ZygoteInit;->sPreloadComplete:Z

    .line 185
    return-void
.end method

.method private static blacklist preloadClasses()V
    .registers 24

    .line 289
    const-string v1, "Failed to restore root"

    const-string v2, "ms"

    const-string v3, "Zygote:Preload "

    const-string v4, "ResetJitCounters"

    const-string v5, "profilebootclasspath"

    const-string v6, "PreloadDexCaches"

    const-string v7, " classes in "

    const-string v8, "Zygote"

    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v9

    .line 293
    .local v9, "runtime":Ldalvik/system/VMRuntime;
    :try_start_14
    new-instance v0, Ljava/io/FileInputStream;

    const-string v10, "/system/etc/preloaded-classes"

    invoke-direct {v0, v10}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/FileNotFoundException; {:try_start_14 .. :try_end_1b} :catch_2bf

    move-object v10, v0

    .line 297
    .local v10, "is":Ljava/io/InputStream;
    nop

    .line 299
    const-string v0, "Preloading classes..."

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 303
    .local v11, "startTime":J
    invoke-static {}, Landroid/system/Os;->getuid()I

    move-result v13

    .line 304
    .local v13, "reuid":I
    invoke-static {}, Landroid/system/Os;->getgid()I

    move-result v14

    .line 309
    .local v14, "regid":I
    const/4 v15, 0x0

    .line 310
    .local v15, "droppedPriviliges":Z
    move/from16 v16, v15

    .end local v15    # "droppedPriviliges":Z
    .local v16, "droppedPriviliges":Z
    const/4 v15, 0x0

    if-nez v13, :cond_4c

    if-nez v14, :cond_4c

    .line 312
    const/16 v0, 0x270f

    :try_start_38
    invoke-static {v15, v0}, Landroid/system/Os;->setregid(II)V

    .line 313
    invoke-static {v15, v0}, Landroid/system/Os;->setreuid(II)V
    :try_end_3e
    .catch Landroid/system/ErrnoException; {:try_start_38 .. :try_end_3e} :catch_43

    .line 316
    nop

    .line 318
    const/4 v0, 0x1

    move/from16 v16, v0

    .end local v16    # "droppedPriviliges":Z
    .local v0, "droppedPriviliges":Z
    goto :goto_4c

    .line 314
    .end local v0    # "droppedPriviliges":Z
    .restart local v16    # "droppedPriviliges":Z
    :catch_43
    move-exception v0

    .line 315
    .local v0, "ex":Landroid/system/ErrnoException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to drop root"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 321
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :cond_4c
    :goto_4c
    const/16 v17, 0x0

    .line 324
    .local v17, "count":I
    move/from16 v18, v13

    move/from16 v19, v14

    .end local v13    # "reuid":I
    .end local v14    # "regid":I
    .local v18, "reuid":I
    .local v19, "regid":I
    :try_start_52
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v15, Ljava/io/InputStreamReader;

    invoke-direct {v15, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v13, 0x100

    invoke-direct {v0, v15, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_5e} :catch_207
    .catchall {:try_start_52 .. :try_end_5e} :catchall_1fe

    move-object v13, v0

    .line 326
    .local v13, "br":Ljava/io/BufferedReader;
    const/4 v0, 0x0

    move v14, v0

    move/from16 v15, v17

    .line 328
    .end local v17    # "count":I
    .local v14, "missingLambdaCount":I
    .local v15, "count":I
    :goto_63
    :try_start_63
    invoke-virtual {v13}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_67} :catch_1f7
    .catchall {:try_start_63 .. :try_end_67} :catchall_1ef

    move-object/from16 v17, v0

    .local v17, "line":Ljava/lang/String;
    if-eqz v0, :cond_150

    .line 330
    :try_start_6b
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    .line 331
    const-string v0, "#"

    move-object/from16 v20, v13

    move-object/from16 v13, v17

    .end local v17    # "line":Ljava/lang/String;
    .local v13, "line":Ljava/lang/String;
    .local v20, "br":Ljava/io/BufferedReader;
    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12e

    const-string v0, ""

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_83} :catch_145
    .catchall {:try_start_6b .. :try_end_83} :catchall_13a

    if-eqz v0, :cond_8b

    .line 332
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    goto/16 :goto_132

    .line 335
    :cond_8b
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    const-wide/16 v2, 0x4000

    :try_start_91
    invoke-static {v2, v3, v13}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_94} :catch_1ec
    .catchall {:try_start_91 .. :try_end_94} :catchall_1e9

    .line 342
    const/4 v0, 0x0

    const/4 v2, 0x1

    :try_start_96
    invoke-static {v13, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_99
    .catch Ljava/lang/ClassNotFoundException; {:try_start_96 .. :try_end_99} :catch_f7
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_96 .. :try_end_99} :catch_d2
    .catchall {:try_start_96 .. :try_end_99} :catchall_9d

    .line 343
    add-int/lit8 v15, v15, 0x1

    .line 363
    :cond_9b
    :goto_9b
    goto/16 :goto_121

    .line 354
    :catchall_9d
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 355
    .local v0, "t":Ljava/lang/Throwable;
    :try_start_a0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error preloading "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 356
    instance-of v2, v0, Ljava/lang/Error;

    if-nez v2, :cond_ce

    .line 358
    instance-of v2, v0, Ljava/lang/RuntimeException;

    if-eqz v2, :cond_c8

    .line 359
    move-object v2, v0

    check-cast v2, Ljava/lang/RuntimeException;

    .end local v9    # "runtime":Ldalvik/system/VMRuntime;
    .end local v10    # "is":Ljava/io/InputStream;
    .end local v11    # "startTime":J
    .end local v15    # "count":I
    .end local v16    # "droppedPriviliges":Z
    .end local v18    # "reuid":I
    .end local v19    # "regid":I
    throw v2

    .line 361
    .restart local v9    # "runtime":Ldalvik/system/VMRuntime;
    .restart local v10    # "is":Ljava/io/InputStream;
    .restart local v11    # "startTime":J
    .restart local v15    # "count":I
    .restart local v16    # "droppedPriviliges":Z
    .restart local v18    # "reuid":I
    .restart local v19    # "regid":I
    :cond_c8
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .end local v9    # "runtime":Ldalvik/system/VMRuntime;
    .end local v10    # "is":Ljava/io/InputStream;
    .end local v11    # "startTime":J
    .end local v15    # "count":I
    .end local v16    # "droppedPriviliges":Z
    .end local v18    # "reuid":I
    .end local v19    # "regid":I
    throw v2

    .line 357
    .restart local v9    # "runtime":Ldalvik/system/VMRuntime;
    .restart local v10    # "is":Ljava/io/InputStream;
    .restart local v11    # "startTime":J
    .restart local v15    # "count":I
    .restart local v16    # "droppedPriviliges":Z
    .restart local v18    # "reuid":I
    .restart local v19    # "regid":I
    :cond_ce
    move-object v2, v0

    check-cast v2, Ljava/lang/Error;

    .end local v9    # "runtime":Ldalvik/system/VMRuntime;
    .end local v10    # "is":Ljava/io/InputStream;
    .end local v11    # "startTime":J
    .end local v15    # "count":I
    .end local v16    # "droppedPriviliges":Z
    .end local v18    # "reuid":I
    .end local v19    # "regid":I
    throw v2

    .line 352
    .end local v0    # "t":Ljava/lang/Throwable;
    .restart local v9    # "runtime":Ldalvik/system/VMRuntime;
    .restart local v10    # "is":Ljava/io/InputStream;
    .restart local v11    # "startTime":J
    .restart local v15    # "count":I
    .restart local v16    # "droppedPriviliges":Z
    .restart local v18    # "reuid":I
    .restart local v19    # "regid":I
    :catch_d2
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 353
    .local v0, "e":Ljava/lang/UnsatisfiedLinkError;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Problem preloading "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    nop

    .end local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    goto :goto_121

    .line 344
    :catch_f7
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 345
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    const-string v2, "$$Lambda$"

    invoke-virtual {v13, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_109

    .line 346
    sget-boolean v2, Lcom/android/internal/os/ZygoteInit;->LOGGING_DEBUG:Z

    if-eqz v2, :cond_9b

    .line 347
    add-int/lit8 v14, v14, 0x1

    goto :goto_9b

    .line 350
    :cond_109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Class not found for preloading: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_9b

    .line 364
    .end local v0    # "e":Ljava/lang/ClassNotFoundException;
    :goto_121
    const-wide/16 v2, 0x4000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    move-object/from16 v13, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    goto/16 :goto_63

    .line 331
    :cond_12e
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .line 328
    .end local v13    # "line":Ljava/lang/String;
    :goto_132
    move-object/from16 v13, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    goto/16 :goto_63

    .line 375
    .end local v14    # "missingLambdaCount":I
    .end local v20    # "br":Ljava/io/BufferedReader;
    :catchall_13a
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    :goto_13f
    move-object/from16 v3, v21

    move-object/from16 v2, v22

    goto/16 :goto_26b

    .line 372
    :catch_145
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    :goto_14a
    move-object/from16 v3, v21

    move-object/from16 v2, v22

    goto/16 :goto_20f

    .line 367
    .local v13, "br":Ljava/io/BufferedReader;
    .restart local v14    # "missingLambdaCount":I
    .restart local v17    # "line":Ljava/lang/String;
    :cond_150
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move-object/from16 v20, v13

    .end local v13    # "br":Ljava/io/BufferedReader;
    .restart local v20    # "br":Ljava/io/BufferedReader;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "...preloaded "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 368
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v11

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 367
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    sget-boolean v0, Lcom/android/internal/os/ZygoteInit;->LOGGING_DEBUG:Z

    if-eqz v0, :cond_19b

    if-eqz v14, :cond_19b

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unresolved lambda preloads: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19b
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_19b} :catch_1ec
    .catchall {:try_start_a0 .. :try_end_19b} :catchall_1e9

    .line 375
    .end local v14    # "missingLambdaCount":I
    .end local v17    # "line":Ljava/lang/String;
    .end local v20    # "br":Ljava/io/BufferedReader;
    :cond_19b
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 378
    const-wide/16 v2, 0x4000

    invoke-static {v2, v3, v6}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 379
    invoke-virtual {v9}, Ldalvik/system/VMRuntime;->preloadDexCaches()V

    .line 380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 385
    invoke-static {v5}, Lcom/android/internal/os/ZygoteInit;->isExperimentEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b8

    .line 386
    invoke-static {v2, v3, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 387
    invoke-static {}, Ldalvik/system/VMRuntime;->resetJitCounters()V

    .line 388
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 392
    :cond_1b8
    if-eqz v16, :cond_1c9

    .line 394
    const/4 v2, 0x0

    :try_start_1bb
    invoke-static {v2, v2}, Landroid/system/Os;->setreuid(II)V

    .line 395
    invoke-static {v2, v2}, Landroid/system/Os;->setregid(II)V
    :try_end_1c1
    .catch Landroid/system/ErrnoException; {:try_start_1bb .. :try_end_1c1} :catch_1c2

    .line 398
    goto :goto_1c9

    .line 396
    :catch_1c2
    move-exception v0

    .line 397
    .local v0, "ex":Landroid/system/ErrnoException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 401
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :cond_1c9
    :goto_1c9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 402
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v11

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v21

    goto/16 :goto_25d

    .line 375
    :catchall_1e9
    move-exception v0

    goto/16 :goto_13f

    .line 372
    :catch_1ec
    move-exception v0

    goto/16 :goto_14a

    .line 375
    :catchall_1ef
    move-exception v0

    move-object/from16 v23, v3

    move-object v3, v2

    move-object/from16 v2, v23

    goto/16 :goto_26b

    .line 372
    :catch_1f7
    move-exception v0

    move-object/from16 v23, v3

    move-object v3, v2

    move-object/from16 v2, v23

    goto :goto_20f

    .line 375
    .end local v15    # "count":I
    .local v17, "count":I
    :catchall_1fe
    move-exception v0

    move-object/from16 v23, v3

    move-object v3, v2

    move-object/from16 v2, v23

    move/from16 v15, v17

    goto :goto_26b

    .line 372
    :catch_207
    move-exception v0

    move-object/from16 v23, v3

    move-object v3, v2

    move-object/from16 v2, v23

    move/from16 v15, v17

    .line 373
    .end local v17    # "count":I
    .local v0, "e":Ljava/io/IOException;
    .restart local v15    # "count":I
    :goto_20f
    :try_start_20f
    const-string v13, "Error reading /system/etc/preloaded-classes."

    invoke-static {v8, v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_214
    .catchall {:try_start_20f .. :try_end_214} :catchall_26a

    .line 375
    nop

    .end local v0    # "e":Ljava/io/IOException;
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 378
    const-wide/16 v13, 0x4000

    invoke-static {v13, v14, v6}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 379
    invoke-virtual {v9}, Ldalvik/system/VMRuntime;->preloadDexCaches()V

    .line 380
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 385
    invoke-static {v5}, Lcom/android/internal/os/ZygoteInit;->isExperimentEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_232

    .line 386
    invoke-static {v13, v14, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 387
    invoke-static {}, Ldalvik/system/VMRuntime;->resetJitCounters()V

    .line 388
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 392
    :cond_232
    if-eqz v16, :cond_243

    .line 394
    const/4 v4, 0x0

    :try_start_235
    invoke-static {v4, v4}, Landroid/system/Os;->setreuid(II)V

    .line 395
    invoke-static {v4, v4}, Landroid/system/Os;->setregid(II)V
    :try_end_23b
    .catch Landroid/system/ErrnoException; {:try_start_235 .. :try_end_23b} :catch_23c

    .line 398
    goto :goto_243

    .line 396
    :catch_23c
    move-exception v0

    .line 397
    .local v0, "ex":Landroid/system/ErrnoException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 401
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :cond_243
    :goto_243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 402
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v11

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_25d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 401
    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->addBootEvent(Ljava/lang/String;)V

    .line 404
    nop

    .line 405
    return-void

    .line 375
    :catchall_26a
    move-exception v0

    :goto_26b
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 378
    const-wide/16 v13, 0x4000

    invoke-static {v13, v14, v6}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 379
    invoke-virtual {v9}, Ldalvik/system/VMRuntime;->preloadDexCaches()V

    .line 380
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 385
    invoke-static {v5}, Lcom/android/internal/os/ZygoteInit;->isExperimentEnabled(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_288

    .line 386
    invoke-static {v13, v14, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 387
    invoke-static {}, Ldalvik/system/VMRuntime;->resetJitCounters()V

    .line 388
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 392
    :cond_288
    if-eqz v16, :cond_299

    .line 394
    const/4 v4, 0x0

    :try_start_28b
    invoke-static {v4, v4}, Landroid/system/Os;->setreuid(II)V

    .line 395
    invoke-static {v4, v4}, Landroid/system/Os;->setregid(II)V
    :try_end_291
    .catch Landroid/system/ErrnoException; {:try_start_28b .. :try_end_291} :catch_292

    .line 398
    goto :goto_299

    .line 396
    :catch_292
    move-exception v0

    .line 397
    .restart local v0    # "ex":Landroid/system/ErrnoException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 401
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :cond_299
    :goto_299
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 402
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v11

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 401
    invoke-static {v1}, Lcom/android/internal/os/ZygoteInit;->addBootEvent(Ljava/lang/String;)V

    .line 404
    throw v0

    .line 294
    .end local v10    # "is":Ljava/io/InputStream;
    .end local v11    # "startTime":J
    .end local v15    # "count":I
    .end local v16    # "droppedPriviliges":Z
    .end local v18    # "reuid":I
    .end local v19    # "regid":I
    :catch_2bf
    move-exception v0

    .line 295
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v1, "Couldn\'t find /system/etc/preloaded-classes."

    invoke-static {v8, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    return-void
.end method

.method private static blacklist preloadSharedLibraries()V
    .registers 2

    .line 207
    const-string v0, "Zygote"

    const-string v1, "Preloading shared libraries..."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    const-string v0, "android"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 209
    const-string v0, "jnigraphics"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 213
    const-string v0, "config.disable_renderscript"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 214
    const-string v0, "compiler_rt"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 216
    :cond_1f
    return-void
.end method

.method private static blacklist preloadTextResources()V
    .registers 0

    .line 236
    invoke-static {}, Landroid/text/Hyphenator;->init()V

    .line 237
    invoke-static {}, Landroid/widget/TextView;->preloadFontCache()V

    .line 238
    return-void
.end method

.method private static blacklist prepareSystemServerProfile(Ljava/lang/String;)V
    .registers 13
    .param p0, "systemServerPaths"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 591
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 592
    return-void

    .line 594
    :cond_7
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 596
    .local v0, "codePaths":[Ljava/lang/String;
    nop

    .line 597
    const-string v1, "installd"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IInstalld$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IInstalld;

    move-result-object v1

    .line 599
    .local v1, "installd":Landroid/os/IInstalld;
    const-string v9, "android"

    .line 600
    .local v9, "systemServerPackageName":Ljava/lang/String;
    const-string v10, "primary.prof"

    .line 601
    .local v10, "systemServerProfileName":Ljava/lang/String;
    nop

    .line 604
    const/16 v2, 0x3e8

    invoke-static {v2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v5

    const/4 v11, 0x0

    aget-object v7, v0, v11

    .line 601
    const/4 v4, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v3, v9

    move-object v6, v10

    invoke-interface/range {v2 .. v8}, Landroid/os/IInstalld;->prepareAppProfile(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 609
    invoke-static {v11, v9}, Landroid/os/Environment;->getDataProfilesDePackageDirectory(ILjava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 611
    .local v2, "curProfileDir":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 612
    .local v3, "curProfilePath":Ljava/lang/String;
    invoke-static {v11, v9}, Landroid/os/Environment;->getDataProfilesDePackageDirectory(ILjava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 614
    .local v4, "refProfileDir":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 615
    .local v5, "refProfilePath":Ljava/lang/String;
    const/4 v6, 0x1

    invoke-static {v9, v3, v5, v0, v6}, Ldalvik/system/VMRuntime;->registerAppInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 621
    return-void
.end method

.method public static blacklist setApiDenylistExemptions([Ljava/lang/String;)V
    .registers 2
    .param p0, "exemptions"    # [Ljava/lang/String;

    .line 627
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldalvik/system/VMRuntime;->setHiddenApiExemptions([Ljava/lang/String;)V

    .line 628
    return-void
.end method

.method public static blacklist setHiddenApiAccessLogSampleRate(I)V
    .registers 2
    .param p0, "percent"    # I

    .line 631
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldalvik/system/VMRuntime;->setHiddenApiAccessLogSamplingRate(I)V

    .line 632
    return-void
.end method

.method public static blacklist setHiddenApiUsageLogger(Ldalvik/system/VMRuntime$HiddenApiUsageLogger;)V
    .registers 1
    .param p0, "logger"    # Ldalvik/system/VMRuntime$HiddenApiUsageLogger;

    .line 639
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    invoke-static {p0}, Ldalvik/system/VMRuntime;->setHiddenApiUsageLogger(Ldalvik/system/VMRuntime$HiddenApiUsageLogger;)V

    .line 640
    return-void
.end method

.method static blacklist shouldProfileSystemServer()Z
    .registers 1

    .line 279
    const-string v0, "profilesystemserver"

    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->isExperimentEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static blacklist waitForSecondaryZygote(Ljava/lang/String;)V
    .registers 3
    .param p0, "socketName"    # Ljava/lang/String;

    .line 980
    const-string v0, "zygote"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 981
    const-string v0, "zygote_secondary"

    goto :goto_c

    :cond_b
    nop

    .line 982
    .local v0, "otherZygoteName":Ljava/lang/String;
    :goto_c
    invoke-static {v0}, Landroid/os/ZygoteProcess;->waitForConnectionToZygote(Ljava/lang/String;)V

    .line 983
    return-void
.end method

.method private static blacklist warmUpJcaProviders()V
    .registers 10

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 248
    .local v0, "startTime":J
    const-string v2, "Starting installation of AndroidKeyStoreProvider"

    const-wide/16 v3, 0x4000

    invoke-static {v3, v4, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 251
    invoke-static {}, Landroid/security/keystore2/AndroidKeyStoreProvider;->install()V

    .line 252
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Installed AndroidKeyStoreProvider in "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 253
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "ms."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 252
    const-string v6, "Zygote"

    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 256
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 257
    const-string v2, "Starting warm up of JCA providers"

    invoke-static {v3, v4, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 259
    invoke-static {}, Ljava/security/Security;->getProviders()[Ljava/security/Provider;

    move-result-object v2

    array-length v7, v2

    const/4 v8, 0x0

    :goto_43
    if-ge v8, v7, :cond_4d

    aget-object v9, v2, v8

    .line 260
    .local v9, "p":Ljava/security/Provider;
    invoke-virtual {v9}, Ljava/security/Provider;->warmUpServiceProvision()V

    .line 259
    .end local v9    # "p":Ljava/security/Provider;
    add-int/lit8 v8, v8, 0x1

    goto :goto_43

    .line 262
    :cond_4d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Warmed up JCA providers in "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 263
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 262
    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 265
    return-void
.end method

.method public static blacklist zygoteInit(I[J[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;
    .registers 7
    .param p0, "targetSdkVersion"    # I
    .param p1, "disabledCompatChanges"    # [J
    .param p2, "argv"    # [Ljava/lang/String;
    .param p3, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1015
    const-wide/16 v0, 0x40

    const-string v2, "ZygoteInit"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1016
    invoke-static {}, Lcom/android/internal/os/RuntimeInit;->redirectLogStreams()V

    .line 1018
    invoke-static {}, Lcom/android/internal/os/RuntimeInit;->commonInit()V

    .line 1019
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->nativeZygoteInit()V

    .line 1020
    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/os/RuntimeInit;->applicationInit(I[J[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method
