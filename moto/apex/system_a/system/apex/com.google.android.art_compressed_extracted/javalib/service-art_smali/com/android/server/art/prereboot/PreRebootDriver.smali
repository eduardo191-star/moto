.class public Lcom/android/server/art/prereboot/PreRebootDriver;
.super Ljava/lang/Object;
.source "PreRebootDriver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/prereboot/PreRebootDriver$Injector;,
        Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V
    .registers 4

    .line 81
    new-instance v0, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-direct {v0, p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootDriver;-><init>(Lcom/android/server/art/prereboot/PreRebootDriver$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/prereboot/PreRebootDriver$Injector;)V
    .registers 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    return-void
.end method

.method private runFromChroot(Landroid/os/CancellationSignal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/model/BatchDexoptParams;)V
    .registers 12

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mnt/pre_reboot_dexopt/chroot/apex/com.android.art"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/javalib/service-art.jar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in memory from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/system/Os;->memfd_create(Ljava/lang/String;I)Ljava/io/FileDescriptor;

    move-result-object v1

    .line 231
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 232
    :try_start_2e
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_be

    .line 233
    :try_start_33
    invoke-static {v4, v3}, Llibcore/io/Streams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    .line 234
    new-instance v5, Ldalvik/system/DelegateLastClassLoader;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/proc/self/fd/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 235
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Ldalvik/system/DelegateLastClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V
    :try_end_58
    .catchall {:try_start_33 .. :try_end_58} :catchall_c0

    .line 236
    :try_start_58
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_be

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 238
    const-string v1, "com.android.server.art.prereboot.PreRebootManager"

    .line 239
    invoke-virtual {v5, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 242
    const-class v3, Lcom/android/server/art/prereboot/PreRebootManager;

    if-eq v1, v3, :cond_ae

    .line 245
    new-array v0, v2, [Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x5

    .line 246
    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/os/ArtModuleServiceManager;

    aput-object v4, v3, v2

    const/4 v2, 0x1

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v2

    const/4 v2, 0x2

    const-class v4, Landroid/os/CancellationSignal;

    aput-object v4, v3, v2

    const/4 v2, 0x3

    const-class v4, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    aput-object v4, v3, v2

    const/4 v2, 0x4

    const-class v4, [B

    aput-object v4, v3, v2

    .line 247
    const-string v2, "run"

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 250
    invoke-static {}, Lcom/android/server/art/ArtModuleServiceInitializer;->getArtModuleServiceManager()Landroid/os/ArtModuleServiceManager;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    .line 251
    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 252
    invoke-virtual {p3}, Lcom/android/server/art/model/BatchDexoptParams;->toProto()Lcom/android/server/art/proto/BatchDexoptParamsProto;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p3

    filled-new-array {v2, p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 250
    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 243
    :cond_ae
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to load %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_be
    move-exception p0

    goto :goto_ca

    :catchall_c0
    move-exception p0

    .line 231
    :try_start_c1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_c4
    .catchall {:try_start_c1 .. :try_end_c4} :catchall_c5

    goto :goto_c9

    :catchall_c5
    move-exception p1

    :try_start_c6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c9
    throw p0
    :try_end_ca
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_be

    :goto_ca
    :try_start_ca
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    goto :goto_d2

    :catchall_ce
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d2
    throw p0
.end method

.method private setUp(Ljava/lang/String;Z)V
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/server/art/IDexoptChrootSetup;->setUp(Ljava/lang/String;Z)V

    .line 187
    iget-object p1, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p1

    const-string p2, "/mnt/pre_reboot_dexopt/chroot"

    invoke-interface {p1, p2}, Lcom/android/server/art/IArtd;->checkPreRebootSystemRequirements(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 190
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/art/IDexoptChrootSetup;->init()V

    return-void

    .line 188
    :cond_21
    new-instance p0, Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException;

    const-string p1, "See logs for details"

    invoke-direct {p0, p1}, Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private tearDown()V
    .registers 3

    .line 202
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    .line 203
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->runFinalization()V

    .line 207
    const-string v0, "/mnt/pre_reboot_dexopt/chroot"

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Lcom/android/server/art/ArtJni;->ensureNoProcessInDir(Ljava/lang/String;I)Ljava/lang/Void;

    .line 208
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/server/art/IDexoptChrootSetup;->tearDown(Z)V

    return-void
.end method


# virtual methods
.method public maybeCleanUpChroot()V
    .registers 4

    const/4 v0, 0x0

    .line 171
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/mnt/pre_reboot_dexopt/chroot"

    invoke-static {v2, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_2d

    :cond_12
    const/16 v0, 0x1388

    .line 175
    :try_start_14
    invoke-static {v2, v0}, Lcom/android/server/art/ArtJni;->ensureNoProcessInDir(Ljava/lang/String;I)Ljava/lang/Void;

    .line 176
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lcom/android/server/art/IDexoptChrootSetup;->tearDown(Z)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_21} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_21} :catch_22
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p0

    .line 180
    const-string v0, "Failed to clean up leftover chroot"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2d

    :catch_29
    move-exception p0

    .line 178
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_2d
    return-void
.end method

.method public run(Ljava/lang/String;ZLandroid/os/CancellationSignal;)Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;
    .registers 8

    .line 99
    const-string v0, "Failed to tear down chroot"

    :try_start_2
    iget-object v1, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v1
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_c} :catch_3a
    .catch Landroid/os/ServiceSpecificException; {:try_start_2 .. :try_end_c} :catch_37
    .catch Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException; {:try_start_2 .. :try_end_c} :catch_34
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_c} :catch_32
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_c} :catch_30
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_c} :catch_30
    .catchall {:try_start_2 .. :try_end_c} :catchall_2d

    .line 100
    :try_start_c
    iget-object v2, p0, Lcom/android/server/art/prereboot/PreRebootDriver;->mInjector:Lcom/android/server/art/prereboot/PreRebootDriver$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v2

    const-string v3, "ab-ota"

    invoke-virtual {v2, v1, v3, p3}, Lcom/android/server/art/ArtManagerLocal;->getBatchDexoptParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object v2

    .line 102
    invoke-virtual {p3}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v3

    if-nez v3, :cond_27

    .line 103
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver;->setUp(Ljava/lang/String;Z)V

    .line 104
    invoke-direct {p0, p3, v1, v2}, Lcom/android/server/art/prereboot/PreRebootDriver;->runFromChroot(Landroid/os/CancellationSignal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/model/BatchDexoptParams;)V
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_25

    goto :goto_27

    :catchall_25
    move-exception p1

    goto :goto_52

    :cond_27
    :goto_27
    if-eqz v1, :cond_3d

    .line 106
    :try_start_29
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    goto :goto_3d

    :catchall_2d
    move-exception p1

    goto/16 :goto_115

    :catch_30
    move-exception p1

    goto :goto_5d

    :catch_32
    move-exception p1

    goto :goto_79

    :catch_34
    move-exception p1

    goto/16 :goto_c7

    :catch_37
    move-exception p1

    goto/16 :goto_e1

    :catch_3a
    move-exception p1

    goto/16 :goto_fd

    .line 107
    :cond_3d
    :goto_3d
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_44} :catch_3a
    .catch Landroid/os/ServiceSpecificException; {:try_start_29 .. :try_end_44} :catch_37
    .catch Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException; {:try_start_29 .. :try_end_44} :catch_34
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_29 .. :try_end_44} :catch_32
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_44} :catch_30
    .catch Landroid/system/ErrnoException; {:try_start_29 .. :try_end_44} :catch_30
    .catchall {:try_start_29 .. :try_end_44} :catchall_2d

    .line 136
    :try_start_44
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_47} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_44 .. :try_end_47} :catch_48
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_48

    return-object p1

    :catch_48
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_51

    :catch_4d
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_51
    return-object p1

    :goto_52
    if-eqz v1, :cond_5c

    .line 99
    :try_start_54
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5c

    :catchall_58
    move-exception p2

    :try_start_59
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5c
    :goto_5c
    throw p1
    :try_end_5d
    .catch Landroid/os/RemoteException; {:try_start_59 .. :try_end_5d} :catch_3a
    .catch Landroid/os/ServiceSpecificException; {:try_start_59 .. :try_end_5d} :catch_37
    .catch Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException; {:try_start_59 .. :try_end_5d} :catch_34
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_59 .. :try_end_5d} :catch_32
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5d} :catch_30
    .catch Landroid/system/ErrnoException; {:try_start_59 .. :try_end_5d} :catch_30
    .catchall {:try_start_59 .. :try_end_5d} :catchall_2d

    .line 130
    :goto_5d
    :try_start_5d
    const-string p2, "Failed to create a class loader for the new service-art.jar"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 131
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object p3, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-direct {p1, p2, p3}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V
    :try_end_6b
    .catchall {:try_start_5d .. :try_end_6b} :catchall_2d

    .line 136
    :try_start_6b
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_6e
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_6e} :catch_74
    .catch Landroid/os/ServiceSpecificException; {:try_start_6b .. :try_end_6e} :catch_6f
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6e} :catch_6f

    goto :goto_78

    :catch_6f
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_78

    :catch_74
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_78
    return-object p1

    .line 118
    :goto_79
    :try_start_79
    invoke-virtual {p1}, Ljava/lang/ReflectiveOperationException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_ad

    .line 120
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    const-class v1, Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException;

    .line 121
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 120
    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_ad

    .line 123
    const-string p1, "System requirement check failed in chroot"

    invoke-static {p1, p2}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 124
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    :try_end_9f
    .catchall {:try_start_79 .. :try_end_9f} :catchall_2d

    .line 136
    :try_start_9f
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_a2
    .catch Landroid/os/RemoteException; {:try_start_9f .. :try_end_a2} :catch_a8
    .catch Landroid/os/ServiceSpecificException; {:try_start_9f .. :try_end_a2} :catch_a3
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_a2} :catch_a3

    goto :goto_ac

    :catch_a3
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ac

    :catch_a8
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_ac
    return-object p1

    .line 126
    :cond_ad
    :try_start_ad
    const-string p2, "Failed to run Pre-reboot Dexopt"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    :try_end_b9
    .catchall {:try_start_ad .. :try_end_b9} :catchall_2d

    .line 136
    :try_start_b9
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_bc
    .catch Landroid/os/RemoteException; {:try_start_b9 .. :try_end_bc} :catch_c2
    .catch Landroid/os/ServiceSpecificException; {:try_start_b9 .. :try_end_bc} :catch_bd
    .catch Ljava/io/IOException; {:try_start_b9 .. :try_end_bc} :catch_bd

    goto :goto_c6

    :catch_bd
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c6

    :catch_c2
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_c6
    return-object p1

    .line 115
    :goto_c7
    :try_start_c7
    const-string p2, "System requirement check failed"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 116
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    :try_end_d3
    .catchall {:try_start_c7 .. :try_end_d3} :catchall_2d

    .line 136
    :try_start_d3
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_d6
    .catch Landroid/os/RemoteException; {:try_start_d3 .. :try_end_d6} :catch_dc
    .catch Landroid/os/ServiceSpecificException; {:try_start_d3 .. :try_end_d6} :catch_d7
    .catch Ljava/io/IOException; {:try_start_d3 .. :try_end_d6} :catch_d7

    goto :goto_e0

    :catch_d7
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e0

    :catch_dc
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_e0
    return-object p1

    .line 112
    :goto_e1
    :try_start_e1
    const-string p2, "Failed to set up chroot"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 113
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object p3, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-direct {p1, p2, p3}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V
    :try_end_ef
    .catchall {:try_start_e1 .. :try_end_ef} :catchall_2d

    .line 136
    :try_start_ef
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_f2
    .catch Landroid/os/RemoteException; {:try_start_ef .. :try_end_f2} :catch_f8
    .catch Landroid/os/ServiceSpecificException; {:try_start_ef .. :try_end_f2} :catch_f3
    .catch Ljava/io/IOException; {:try_start_ef .. :try_end_f2} :catch_f3

    goto :goto_fc

    :catch_f3
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_fc

    :catch_f8
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_fc
    return-object p1

    .line 109
    :goto_fd
    :try_start_fd
    invoke-static {p1}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 110
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    :try_end_107
    .catchall {:try_start_fd .. :try_end_107} :catchall_2d

    .line 136
    :try_start_107
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_10a
    .catch Landroid/os/RemoteException; {:try_start_107 .. :try_end_10a} :catch_110
    .catch Landroid/os/ServiceSpecificException; {:try_start_107 .. :try_end_10a} :catch_10b
    .catch Ljava/io/IOException; {:try_start_107 .. :try_end_10a} :catch_10b

    goto :goto_114

    :catch_10b
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_114

    :catch_110
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    :goto_114
    return-object p1

    .line 136
    :goto_115
    :try_start_115
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_118
    .catch Landroid/os/RemoteException; {:try_start_115 .. :try_end_118} :catch_11e
    .catch Landroid/os/ServiceSpecificException; {:try_start_115 .. :try_end_118} :catch_119
    .catch Ljava/io/IOException; {:try_start_115 .. :try_end_118} :catch_119

    goto :goto_122

    :catch_119
    move-exception p0

    .line 140
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_122

    :catch_11e
    move-exception p0

    .line 138
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 142
    :goto_122
    throw p1
.end method

.method public test()V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 148
    :try_start_2
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/prereboot/PreRebootDriver;->setUp(Ljava/lang/String;Z)V

    const/4 v1, 0x1

    .line 154
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_9
    .catch Lcom/android/server/art/prereboot/PreRebootManagerInterface$SystemRequirementException; {:try_start_2 .. :try_end_9} :catch_e
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_9} :catch_c
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_9} :catch_c
    .catchall {:try_start_2 .. :try_end_9} :catchall_a

    return-void

    :catchall_a
    move-exception v0

    goto :goto_20

    :catch_c
    move-exception v0

    goto :goto_10

    :catch_e
    move-exception v0

    goto :goto_18

    .line 158
    :goto_10
    :try_start_10
    new-instance v2, Ljava/lang/AssertionError;

    const-string v3, "Unexpected exception"

    invoke-direct {v2, v3, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 156
    :goto_18
    new-instance v2, Ljava/lang/AssertionError;

    const-string v3, "System requirement check failed"

    invoke-direct {v2, v3, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_a

    :goto_20
    if-nez v1, :cond_25

    .line 162
    :try_start_22
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootDriver;->tearDown()V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_25} :catch_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_25} :catch_25

    .line 167
    :catch_25
    :cond_25
    throw v0
.end method
