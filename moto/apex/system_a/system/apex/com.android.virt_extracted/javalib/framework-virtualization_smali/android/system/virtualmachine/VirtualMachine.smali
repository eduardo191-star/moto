.class public Landroid/system/virtualmachine/VirtualMachine;
.super Ljava/lang/Object;
.source "VirtualMachine.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;,
        Landroid/system/virtualmachine/VirtualMachine$InputEvent;,
        Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;,
        Landroid/system/virtualmachine/VirtualMachine$TeeWorker;,
        Landroid/system/virtualmachine/VirtualMachine$CallbackTranslator;,
        Landroid/system/virtualmachine/VirtualMachine$OpenPtyCallback;,
        Landroid/system/virtualmachine/VirtualMachine$Status;
    }
.end annotation


# static fields
.field private static final blacklist CONFIG_FILE:Ljava/lang/String; = "config.xml"

.field private static final blacklist ENCRYPTED_STORE_FILE:Ljava/lang/String; = "storage.img"

.field private static final blacklist EXTRA_IDSIG_FILE_PREFIX:Ljava/lang/String; = "extra_idsig_"

.field private static final blacklist IDSIG_FILE:Ljava/lang/String; = "idsig"

.field private static final blacklist INSTANCE_FILE_SIZE:J = 0xa00000L

.field private static final blacklist INSTANCE_ID_FILE:Ljava/lang/String; = "instance_id"

.field private static final blacklist INSTANCE_IMAGE_FILE:Ljava/lang/String; = "instance.img"

.field public static final whitelist MANAGE_VIRTUAL_MACHINE_PERMISSION:Ljava/lang/String; = "android.permission.MANAGE_VIRTUAL_MACHINE"

.field public static final whitelist MAX_VSOCK_PORT:J = 0xffffffffL

.field public static final whitelist MIN_VSOCK_PORT:J = 0x400L

.field public static final whitelist STATUS_DELETED:I = 0x2

.field public static final whitelist STATUS_RUNNING:I = 0x1

.field public static final whitelist STATUS_STOPPED:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "VirtualMachine"

.field public static final whitelist USE_CUSTOM_VIRTUAL_MACHINE_PERMISSION:Ljava/lang/String; = "android.permission.USE_CUSTOM_VIRTUAL_MACHINE"

.field private static final blacklist VM_DIR:Ljava/lang/String; = "vm"


# instance fields
.field private blacklist mCallback:Landroid/system/virtualmachine/VirtualMachineCallback;

.field private blacklist mCallbackExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mCallbackLock:Ljava/lang/Object;

.field private blacklist mConfig:Landroid/system/virtualmachine/VirtualMachineConfig;

.field private final blacklist mConfigFilePath:Ljava/io/File;

.field private final blacklist mConnectVmConsole:Z

.field private final blacklist mConsoleExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mConsoleInReader:Landroid/os/ParcelFileDescriptor;

.field private blacklist mConsoleInWriter:Landroid/os/ParcelFileDescriptor;

.field private blacklist mConsoleOutReader:Landroid/os/ParcelFileDescriptor;

.field private blacklist mConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mEncryptedStoreFilePath:Ljava/io/File;

.field private final blacklist mExtraApks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mIdsigFilePath:Ljava/io/File;

.field private final blacklist mInstanceFilePath:Ljava/io/File;

.field private final blacklist mInstanceIdPath:Ljava/io/File;

.field private blacklist mKeySock:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mLock:Ljava/lang/Object;

.field private blacklist mLogReader:Landroid/os/ParcelFileDescriptor;

.field private blacklist mLogWriter:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mMemoryManagementCallbacks:Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;

.field private blacklist mMouseSock:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mName:Ljava/lang/String;

.field private final blacklist mPackageName:Ljava/lang/String;

.field private blacklist mPtsFd:Landroid/os/ParcelFileDescriptor;

.field private blacklist mPtsName:Ljava/lang/String;

.field private blacklist mPtyFd:Landroid/os/ParcelFileDescriptor;

.field private blacklist mTeeConsoleOutReader:Landroid/os/ParcelFileDescriptor;

.field private blacklist mTeeConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

.field private blacklist mTouchSock:Landroid/os/ParcelFileDescriptor;

.field private blacklist mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

.field private final blacklist mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

.field private final blacklist mVmConsoleInputSupported:Z

.field private final blacklist mVmOutputCaptured:Z

.field private final blacklist mVmRootPath:Ljava/io/File;

.field private blacklist mWasDeleted:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/system/virtualmachine/VirtualMachine;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVirtualMachine(Landroid/system/virtualmachine/VirtualMachine;)Landroid/system/virtualizationservice/IVirtualMachine;
    .registers 1

    iget-object p0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mexecuteCallback(Landroid/system/virtualmachine/VirtualMachine;Ljava/util/function/Consumer;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->executeCallback(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 412
    const-string v0, "virtualmachine_jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 413
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualmachine/VirtualizationService;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "config"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .param p4, "service"    # Landroid/system/virtualmachine/VirtualizationService;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 321
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    .line 324
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackLock:Ljava/lang/Object;

    .line 332
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleExecutor:Ljava/util/concurrent/Executor;

    .line 388
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mWasDeleted:Z

    .line 421
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mPackageName:Ljava/lang/String;

    .line 422
    const-string v0, "Name must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mName:Ljava/lang/String;

    .line 423
    const-string v0, "Config must not be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/system/virtualmachine/VirtualMachineConfig;

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfig:Landroid/system/virtualmachine/VirtualMachineConfig;

    .line 424
    iput-object p4, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    .line 426
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mName:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/system/virtualmachine/VirtualMachine;->getVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 427
    .local v0, "thisVmDir":Ljava/io/File;
    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmRootPath:Ljava/io/File;

    .line 428
    new-instance v1, Ljava/io/File;

    const-string v2, "config.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    .line 430
    nop

    .line 431
    :try_start_48
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    .line 432
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v1

    const-string v2, "com.android.kvm.LLPVM_CHANGES"

    .line 433
    invoke-interface {v1, v2}, Landroid/system/virtualizationservice/IVirtualizationService;->isFeatureEnabled(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5f

    .line 434
    new-instance v1, Ljava/io/File;

    const-string v3, "instance_id"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_60

    .line 435
    :cond_5f
    move-object v1, v2

    :goto_60
    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;
    :try_end_62
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_62} :catch_a9

    .line 438
    nop

    .line 439
    new-instance v1, Ljava/io/File;

    const-string v3, "instance.img"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    .line 440
    new-instance v1, Ljava/io/File;

    const-string v3, "idsig"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mIdsigFilePath:Ljava/io/File;

    .line 441
    invoke-static {p1, p3, v0}, Landroid/system/virtualmachine/VirtualMachine;->setupExtraApks(Landroid/content/Context;Landroid/system/virtualmachine/VirtualMachineConfig;Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    .line 442
    new-instance v1, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;

    invoke-direct {v1, p0, v2}, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;-><init>(Landroid/system/virtualmachine/VirtualMachine;Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks-IA;)V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mMemoryManagementCallbacks:Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;

    .line 443
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachine;->mContext:Landroid/content/Context;

    .line 444
    nop

    .line 445
    invoke-virtual {p3}, Landroid/system/virtualmachine/VirtualMachineConfig;->isEncryptedStorageEnabled()Z

    move-result v1

    if-eqz v1, :cond_93

    .line 446
    new-instance v2, Ljava/io/File;

    const-string v1, "storage.img"

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_94

    .line 447
    :cond_93
    nop

    :goto_94
    iput-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    .line 449
    invoke-virtual {p3}, Landroid/system/virtualmachine/VirtualMachineConfig;->isVmOutputCaptured()Z

    move-result v1

    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    .line 450
    invoke-virtual {p3}, Landroid/system/virtualmachine/VirtualMachineConfig;->isVmConsoleInputSupported()Z

    move-result v1

    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmConsoleInputSupported:Z

    .line 451
    invoke-virtual {p3}, Landroid/system/virtualmachine/VirtualMachineConfig;->isConnectVmConsole()Z

    move-result v1

    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    .line 452
    return-void

    .line 436
    :catch_a9
    move-exception v1

    .line 437
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private blacklist checkStopped()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 797
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mWasDeleted:Z

    if-nez v0, :cond_30

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmRootPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 800
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    if-nez v0, :cond_11

    .line 801
    return-void

    .line 804
    :cond_11
    :try_start_11
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    invoke-interface {v0}, Landroid/system/virtualizationservice/IVirtualMachine;->getState()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/system/virtualmachine/VirtualMachine;->stateToStatus(I)I

    move-result v0
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_1b} :catch_2a

    if-nez v0, :cond_22

    .line 809
    nop

    .line 811
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->dropVm()V

    .line 812
    return-void

    .line 805
    :cond_22
    :try_start_22
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "VM is not in stopped state"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v0
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2a} :catch_2a

    .line 807
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_2a
    move-exception v0

    .line 808
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 798
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_30
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "VM has been deleted"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist create(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig;)Landroid/system/virtualmachine/VirtualMachine;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "config"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 521
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->createVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 524
    .local v0, "vmDir":Ljava/io/File;
    :try_start_4
    new-instance v1, Landroid/system/virtualmachine/VirtualMachine;

    .line 525
    invoke-static {}, Landroid/system/virtualmachine/VirtualizationService;->getInstance()Landroid/system/virtualmachine/VirtualizationService;

    move-result-object v2

    invoke-direct {v1, p0, p1, p2, v2}, Landroid/system/virtualmachine/VirtualMachine;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualmachine/VirtualizationService;)V

    .line 526
    .local v1, "vm":Landroid/system/virtualmachine/VirtualMachine;
    iget-object v2, v1, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    invoke-virtual {p2, v2}, Landroid/system/virtualmachine/VirtualMachineConfig;->serialize(Ljava/io/File;)V
    :try_end_12
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_4 .. :try_end_12} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_12} :catch_d3

    .line 528
    :try_start_12
    iget-object v2, v1, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_17} :catch_ca
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_12 .. :try_end_17} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_17} :catch_d3

    .line 531
    nop

    .line 532
    :try_start_18
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineConfig;->isEncryptedStorageEnabled()Z

    move-result v2
    :try_end_1c
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_18 .. :try_end_1c} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1c} :catch_d3

    if-eqz v2, :cond_2d

    .line 534
    :try_start_1e
    iget-object v2, v1, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_23} :catch_24
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_1e .. :try_end_23} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_23} :catch_d3

    .line 538
    goto :goto_2d

    .line 535
    :catch_24
    move-exception v2

    .line 536
    .local v2, "e":Ljava/io/IOException;
    :try_start_25
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v4, "failed to create encrypted storage image"

    invoke-direct {v3, v4, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v3

    .line 541
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :cond_2d
    :goto_2d
    iget-object v2, v1, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v2

    .line 543
    .local v2, "service":Landroid/system/virtualizationservice/IVirtualizationService;
    iget-object v3, v1, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;
    :try_end_35
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_25 .. :try_end_35} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_35} :catch_d3

    if-eqz v3, :cond_74

    .line 544
    :try_start_37
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, v1, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3e
    .catch Ljava/io/FileNotFoundException; {:try_start_37 .. :try_end_3e} :catch_6b
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3e} :catch_62
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3e} :catch_5c
    .catch Landroid/os/ServiceSpecificException; {:try_start_37 .. :try_end_3e} :catch_53
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_3e} :catch_53
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_37 .. :try_end_3e} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_3e} :catch_d3

    .line 545
    .local v3, "stream":Ljava/io/FileOutputStream;
    :try_start_3e
    invoke-interface {v2}, Landroid/system/virtualizationservice/IVirtualizationService;->allocateInstanceId()[B

    move-result-object v4

    .line 546
    .local v4, "id":[B
    invoke-virtual {v3, v4}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_49

    .line 547
    .end local v4    # "id":[B
    :try_start_45
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catch Ljava/io/FileNotFoundException; {:try_start_45 .. :try_end_48} :catch_6b
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_62
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_48} :catch_5c
    .catch Landroid/os/ServiceSpecificException; {:try_start_45 .. :try_end_48} :catch_53
    .catch Ljava/lang/IllegalArgumentException; {:try_start_45 .. :try_end_48} :catch_53
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_45 .. :try_end_48} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_48} :catch_d3

    .line 555
    .end local v3    # "stream":Ljava/io/FileOutputStream;
    goto :goto_74

    .line 544
    .restart local v3    # "stream":Ljava/io/FileOutputStream;
    :catchall_49
    move-exception v4

    :try_start_4a
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4e

    goto :goto_52

    :catchall_4e
    move-exception v5

    :try_start_4f
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local v1    # "vm":Landroid/system/virtualmachine/VirtualMachine;
    .end local v2    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :goto_52
    throw v4
    :try_end_53
    .catch Ljava/io/FileNotFoundException; {:try_start_4f .. :try_end_53} :catch_6b
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_53} :catch_62
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_53} :catch_5c
    .catch Landroid/os/ServiceSpecificException; {:try_start_4f .. :try_end_53} :catch_53
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4f .. :try_end_53} :catch_53
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_4f .. :try_end_53} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_53} :catch_d3

    .line 553
    .end local v3    # "stream":Ljava/io/FileOutputStream;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local v1    # "vm":Landroid/system/virtualmachine/VirtualMachine;
    .restart local v2    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_53
    move-exception v3

    .line 554
    .local v3, "e":Ljava/lang/RuntimeException;
    :try_start_54
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to create instance_id"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 551
    .end local v3    # "e":Ljava/lang/RuntimeException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_5c
    move-exception v3

    .line 552
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 549
    .end local v3    # "e":Landroid/os/RemoteException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_62
    move-exception v3

    .line 550
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to persist instance_id"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 547
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_6b
    move-exception v3

    .line 548
    .local v3, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "instance_id file missing"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4
    :try_end_74
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_54 .. :try_end_74} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_74} :catch_d3

    .line 559
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :cond_74
    :goto_74
    :try_start_74
    iget-object v3, v1, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    .line 560
    const/high16 v4, 0x30000000

    invoke-static {v3, v4}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 559
    const-wide/32 v5, 0xa00000

    const/4 v7, 0x1

    invoke-interface {v2, v3, v5, v6, v7}, Landroid/system/virtualizationservice/IVirtualizationService;->initializeWritablePartition(Landroid/os/ParcelFileDescriptor;JI)V
    :try_end_83
    .catch Ljava/io/FileNotFoundException; {:try_start_74 .. :try_end_83} :catch_c1
    .catch Landroid/os/RemoteException; {:try_start_74 .. :try_end_83} :catch_bb
    .catch Landroid/os/ServiceSpecificException; {:try_start_74 .. :try_end_83} :catch_b2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_74 .. :try_end_83} :catch_b2
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_74 .. :try_end_83} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_74 .. :try_end_83} :catch_d3

    .line 569
    nop

    .line 571
    :try_start_84
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineConfig;->isEncryptedStorageEnabled()Z

    move-result v3
    :try_end_88
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_84 .. :try_end_88} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_84 .. :try_end_88} :catch_d3

    if-eqz v3, :cond_b1

    .line 573
    :try_start_8a
    iget-object v3, v1, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    .line 574
    invoke-static {v3, v4}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 575
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineConfig;->getEncryptedStorageBytes()J

    move-result-wide v4

    .line 573
    const/4 v6, 0x2

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/system/virtualizationservice/IVirtualizationService;->initializeWritablePartition(Landroid/os/ParcelFileDescriptor;JI)V
    :try_end_98
    .catch Ljava/io/FileNotFoundException; {:try_start_8a .. :try_end_98} :catch_a8
    .catch Landroid/os/RemoteException; {:try_start_8a .. :try_end_98} :catch_a2
    .catch Landroid/os/ServiceSpecificException; {:try_start_8a .. :try_end_98} :catch_99
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8a .. :try_end_98} :catch_99
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_8a .. :try_end_98} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_8a .. :try_end_98} :catch_d3

    .line 584
    goto :goto_b1

    .line 581
    :catch_99
    move-exception v3

    .line 582
    .local v3, "e":Ljava/lang/RuntimeException;
    :try_start_9a
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to create encrypted storage partition"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 579
    .end local v3    # "e":Ljava/lang/RuntimeException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_a2
    move-exception v3

    .line 580
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 577
    .end local v3    # "e":Landroid/os/RemoteException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_a8
    move-exception v3

    .line 578
    .local v3, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "encrypted storage image missing"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 586
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :cond_b1
    :goto_b1
    return-object v1

    .line 567
    :catch_b2
    move-exception v3

    .line 568
    .local v3, "e":Ljava/lang/RuntimeException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to create instance partition"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 565
    .end local v3    # "e":Ljava/lang/RuntimeException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_bb
    move-exception v3

    .line 566
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 563
    .end local v3    # "e":Landroid/os/RemoteException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_c1
    move-exception v3

    .line 564
    .local v3, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "instance image missing"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v4

    .line 529
    .end local v2    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_ca
    move-exception v2

    .line 530
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v4, "failed to create instance image"

    invoke-direct {v3, v4, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v3
    :try_end_d3
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_9a .. :try_end_d3} :catch_d3
    .catch Ljava/lang/RuntimeException; {:try_start_9a .. :try_end_d3} :catch_d3

    .line 587
    .end local v1    # "vm":Landroid/system/virtualmachine/VirtualMachine;
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_d3
    move-exception v1

    .line 590
    .local v1, "e":Ljava/lang/Exception;
    :try_start_d4
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->vmInstanceCleanup(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_d7
    .catch Ljava/lang/Exception; {:try_start_d4 .. :try_end_d7} :catch_d8

    .line 593
    goto :goto_dc

    .line 591
    :catch_d8
    move-exception v2

    .line 592
    .local v2, "innerException":Ljava/lang/Exception;
    invoke-virtual {v1, v2}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 594
    .end local v2    # "innerException":Ljava/lang/Exception;
    :goto_dc
    throw v1
.end method

.method private blacklist createIdSigsAndUpdateConfig(Landroid/system/virtualizationservice/IVirtualizationService;Landroid/system/virtualizationservice/VirtualMachineAppConfig;)V
    .registers 8
    .param p1, "service"    # Landroid/system/virtualizationservice/IVirtualizationService;
    .param p2, "appConfig"    # Landroid/system/virtualizationservice/VirtualMachineAppConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 1232
    iget-object v0, p2, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->apk:Landroid/os/ParcelFileDescriptor;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mIdsigFilePath:Ljava/io/File;

    .line 1233
    const/high16 v2, 0x30000000

    invoke-static {v1, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 1232
    invoke-interface {p1, v0, v1}, Landroid/system/virtualizationservice/IVirtualizationService;->createOrUpdateIdsigFile(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)V

    .line 1235
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v3, 0x10000000

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    .line 1236
    .local v1, "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    iget-object v4, v1, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;->apk:Ljava/io/File;

    .line 1237
    invoke-static {v4, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    iget-object v4, v1, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;->idsig:Ljava/io/File;

    .line 1238
    invoke-static {v4, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    .line 1236
    invoke-interface {p1, v3, v4}, Landroid/system/virtualizationservice/IVirtualizationService;->createOrUpdateIdsigFile(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)V

    .line 1239
    .end local v1    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    goto :goto_13

    .line 1242
    :cond_31
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mIdsigFilePath:Ljava/io/File;

    invoke-static {v0, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p2, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->idsig:Landroid/os/ParcelFileDescriptor;

    .line 1243
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1244
    .local v0, "extraIdsigs":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelFileDescriptor;>;"
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_44
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    .line 1245
    .local v2, "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    iget-object v4, v2, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;->idsig:Ljava/io/File;

    invoke-static {v4, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1246
    .end local v2    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    goto :goto_44

    .line 1247
    :cond_5a
    iput-object v0, p2, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->extraIdsigs:Ljava/util/List;

    .line 1248
    return-void
.end method

.method private blacklist createPtyConsole()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1301
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_9

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_9

    .line 1302
    return-void

    .line 1304
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1305
    .local v0, "fd":Ljava/util/List;, "Ljava/util/List<Ljava/io/FileDescriptor;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1308
    .local v1, "nameBuilder":Ljava/lang/StringBuilder;
    :try_start_14
    new-instance v2, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Ljava/lang/StringBuilder;)V

    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine;->nativeOpenPtyRawNonblock(Landroid/system/virtualmachine/VirtualMachine$OpenPtyCallback;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1c} :catch_5d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1c} :catch_5b

    .line 1317
    nop

    .line 1321
    nop

    .line 1322
    new-instance v2, Landroid/os/ParcelFileDescriptor;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/FileDescriptor;

    invoke-direct {v2, v3}, Landroid/os/ParcelFileDescriptor;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    .line 1323
    new-instance v2, Landroid/os/ParcelFileDescriptor;

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/FileDescriptor;

    invoke-direct {v2, v3}, Landroid/os/ParcelFileDescriptor;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsFd:Landroid/os/ParcelFileDescriptor;

    .line 1324
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsName:Ljava/lang/String;

    .line 1325
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Serial console device: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VirtualMachine"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    return-void

    .line 1318
    :catch_5b
    move-exception v2

    goto :goto_68

    .line 1314
    :catch_5d
    move-exception v2

    .line 1315
    .local v2, "e":Ljava/lang/Exception;
    :try_start_5e
    new-instance v3, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1316
    nop

    .end local v0    # "fd":Ljava/util/List;, "Ljava/util/List<Ljava/io/FileDescriptor;>;"
    .end local v1    # "nameBuilder":Ljava/lang/StringBuilder;
    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_68} :catch_5b

    .line 1319
    .restart local v0    # "fd":Ljava/util/List;, "Ljava/util/List<Ljava/io/FileDescriptor;>;"
    .restart local v1    # "nameBuilder":Ljava/lang/StringBuilder;
    .local v2, "e":Ljava/io/IOException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :goto_68
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v4, "Failed to create host console to connect to the VM console"

    invoke-direct {v3, v4, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private blacklist createVirtualMachineConfigForAppFrom(Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualizationservice/IVirtualizationService;)Landroid/system/virtualizationservice/VirtualMachineConfig;
    .registers 9
    .param p1, "vmConfig"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .param p2, "service"    # Landroid/system/virtualizationservice/IVirtualizationService;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/io/IOException;,
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1091
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->toVsConfig(Landroid/content/pm/PackageManager;)Landroid/system/virtualizationservice/VirtualMachineAppConfig;

    move-result-object v0

    .line 1092
    .local v0, "appConfig":Landroid/system/virtualizationservice/VirtualMachineAppConfig;
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    const/high16 v2, 0x30000000

    invoke-static {v1, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    iput-object v1, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->instanceImage:Landroid/os/ParcelFileDescriptor;

    .line 1093
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mName:Ljava/lang/String;

    iput-object v1, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->name:Ljava/lang/String;

    .line 1094
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    if-eqz v1, :cond_29

    .line 1095
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    iput-object v1, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->instanceId:[B

    goto :goto_2f

    .line 1098
    :cond_29
    const/16 v1, 0x40

    new-array v1, v1, [B

    iput-object v1, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->instanceId:[B

    .line 1100
    :goto_2f
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    if-eqz v1, :cond_3b

    .line 1101
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    .line 1102
    invoke-static {v1, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    iput-object v1, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->encryptedStorageImage:Landroid/os/ParcelFileDescriptor;

    .line 1105
    :cond_3b
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getExtraApks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_80

    .line 1113
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1114
    .local v1, "extraApkFiles":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelFileDescriptor;>;"
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_78

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    .line 1116
    .local v3, "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    :try_start_62
    iget-object v4, v3, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;->apk:Ljava/io/File;

    const/high16 v5, 0x10000000

    invoke-static {v4, v5}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6d
    .catch Ljava/io/FileNotFoundException; {:try_start_62 .. :try_end_6d} :catch_6f

    .line 1119
    nop

    .line 1120
    .end local v3    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    goto :goto_56

    .line 1117
    .restart local v3    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    :catch_6f
    move-exception v2

    .line 1118
    .local v2, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "Failed to open extra APK"

    invoke-direct {v4, v5, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 1121
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    .end local v3    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    :cond_78
    iget-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->payload:Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;

    invoke-virtual {v2}, Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;->getPayloadConfig()Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;

    move-result-object v2

    iput-object v1, v2, Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;->extraApks:Ljava/util/List;

    .line 1125
    .end local v1    # "extraApkFiles":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelFileDescriptor;>;"
    :cond_80
    :try_start_80
    invoke-direct {p0, p2, v0}, Landroid/system/virtualmachine/VirtualMachine;->createIdSigsAndUpdateConfig(Landroid/system/virtualizationservice/IVirtualizationService;Landroid/system/virtualizationservice/VirtualMachineAppConfig;)V
    :try_end_83
    .catch Ljava/io/FileNotFoundException; {:try_start_80 .. :try_end_83} :catch_89

    .line 1128
    nop

    .line 1129
    invoke-static {v0}, Landroid/system/virtualizationservice/VirtualMachineConfig;->appConfig(Landroid/system/virtualizationservice/VirtualMachineAppConfig;)Landroid/system/virtualizationservice/VirtualMachineConfig;

    move-result-object v1

    return-object v1

    .line 1126
    :catch_89
    move-exception v1

    .line 1127
    .local v1, "e":Ljava/io/FileNotFoundException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "Failed to generate APK signature"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private blacklist createVirtualMachineConfigForRawFrom(Landroid/system/virtualmachine/VirtualMachineConfig;)Landroid/system/virtualizationservice/VirtualMachineConfig;
    .registers 9
    .param p1, "vmConfig"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 895
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->toVsRawConfig()Landroid/system/virtualizationservice/VirtualMachineRawConfig;

    move-result-object v0

    .line 898
    .local v0, "rawConfig":Landroid/system/virtualizationservice/VirtualMachineRawConfig;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 899
    .local v1, "inputDevices":Ljava/util/List;, "Ljava/util/List<Landroid/system/virtualizationservice/InputDevice;>;"
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_87

    iget-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    if-eqz v2, :cond_87

    .line 901
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->useTouch()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_43

    .line 902
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createSocketPair()[Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 903
    .local v2, "pfds":[Landroid/os/ParcelFileDescriptor;
    aget-object v5, v2, v3

    iput-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mTouchSock:Landroid/os/ParcelFileDescriptor;

    .line 904
    new-instance v5, Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    invoke-direct {v5}, Landroid/system/virtualizationservice/InputDevice$SingleTouch;-><init>()V

    .line 905
    .local v5, "t":Landroid/system/virtualizationservice/InputDevice$SingleTouch;
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    iget v6, v6, Landroid/system/virtualizationservice/DisplayConfig;->width:I

    iput v6, v5, Landroid/system/virtualizationservice/InputDevice$SingleTouch;->width:I

    .line 906
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    iget v6, v6, Landroid/system/virtualizationservice/DisplayConfig;->height:I

    iput v6, v5, Landroid/system/virtualizationservice/InputDevice$SingleTouch;->height:I

    .line 907
    aget-object v6, v2, v4

    iput-object v6, v5, Landroid/system/virtualizationservice/InputDevice$SingleTouch;->pfd:Landroid/os/ParcelFileDescriptor;

    .line 908
    invoke-static {v5}, Landroid/system/virtualizationservice/InputDevice;->singleTouch(Landroid/system/virtualizationservice/InputDevice$SingleTouch;)Landroid/system/virtualizationservice/InputDevice;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 910
    .end local v2    # "pfds":[Landroid/os/ParcelFileDescriptor;
    .end local v5    # "t":Landroid/system/virtualizationservice/InputDevice$SingleTouch;
    :cond_43
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->useKeyboard()Z

    move-result v2

    if-eqz v2, :cond_65

    .line 911
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createSocketPair()[Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 912
    .restart local v2    # "pfds":[Landroid/os/ParcelFileDescriptor;
    aget-object v5, v2, v3

    iput-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mKeySock:Landroid/os/ParcelFileDescriptor;

    .line 913
    new-instance v5, Landroid/system/virtualizationservice/InputDevice$Keyboard;

    invoke-direct {v5}, Landroid/system/virtualizationservice/InputDevice$Keyboard;-><init>()V

    .line 914
    .local v5, "k":Landroid/system/virtualizationservice/InputDevice$Keyboard;
    aget-object v6, v2, v4

    iput-object v6, v5, Landroid/system/virtualizationservice/InputDevice$Keyboard;->pfd:Landroid/os/ParcelFileDescriptor;

    .line 915
    invoke-static {v5}, Landroid/system/virtualizationservice/InputDevice;->keyboard(Landroid/system/virtualizationservice/InputDevice$Keyboard;)Landroid/system/virtualizationservice/InputDevice;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 917
    .end local v2    # "pfds":[Landroid/os/ParcelFileDescriptor;
    .end local v5    # "k":Landroid/system/virtualizationservice/InputDevice$Keyboard;
    :cond_65
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->useMouse()Z

    move-result v2

    if-eqz v2, :cond_87

    .line 918
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createSocketPair()[Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 919
    .restart local v2    # "pfds":[Landroid/os/ParcelFileDescriptor;
    aget-object v5, v2, v3

    iput-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    .line 920
    new-instance v5, Landroid/system/virtualizationservice/InputDevice$Mouse;

    invoke-direct {v5}, Landroid/system/virtualizationservice/InputDevice$Mouse;-><init>()V

    .line 921
    .local v5, "m":Landroid/system/virtualizationservice/InputDevice$Mouse;
    aget-object v4, v2, v4

    iput-object v4, v5, Landroid/system/virtualizationservice/InputDevice$Mouse;->pfd:Landroid/os/ParcelFileDescriptor;

    .line 922
    invoke-static {v5}, Landroid/system/virtualizationservice/InputDevice;->mouse(Landroid/system/virtualizationservice/InputDevice$Mouse;)Landroid/system/virtualizationservice/InputDevice;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 925
    .end local v2    # "pfds":[Landroid/os/ParcelFileDescriptor;
    .end local v5    # "m":Landroid/system/virtualizationservice/InputDevice$Mouse;
    :cond_87
    new-array v2, v3, [Landroid/system/virtualizationservice/InputDevice;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/system/virtualizationservice/InputDevice;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->inputDevices:[Landroid/system/virtualizationservice/InputDevice;

    .line 927
    invoke-static {v0}, Landroid/system/virtualizationservice/VirtualMachineConfig;->rawConfig(Landroid/system/virtualizationservice/VirtualMachineRawConfig;)Landroid/system/virtualizationservice/VirtualMachineConfig;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist createVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 683
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->getVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 686
    .local v0, "vmDir":Ljava/io/File;
    :try_start_4
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v1, v3}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 691
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v2, v2, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_1b
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_4 .. :try_end_1b} :catch_26
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_1b} :catch_1d

    .line 696
    nop

    .line 697
    return-object v0

    .line 694
    :catch_1d
    move-exception v1

    .line 695
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "failed to create directory for VM"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 692
    .end local v1    # "e":Ljava/io/IOException;
    :catch_26
    move-exception v1

    .line 693
    .local v1, "e":Ljava/nio/file/FileAlreadyExistsException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "virtual machine already exists"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private blacklist createVmInputPipes()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1272
    :try_start_0
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInReader:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_8

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInWriter:Landroid/os/ParcelFileDescriptor;

    if-nez v0, :cond_2e

    .line 1273
    :cond_8
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v0, :cond_20

    .line 1276
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createPtyConsole()V

    .line 1277
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInReader:Landroid/os/ParcelFileDescriptor;

    .line 1278
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInWriter:Landroid/os/ParcelFileDescriptor;

    goto :goto_2e

    .line 1280
    :cond_20
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 1281
    .local v0, "pipe":[Landroid/os/ParcelFileDescriptor;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInReader:Landroid/os/ParcelFileDescriptor;

    .line 1282
    const/4 v1, 0x1

    aget-object v1, v0, v1

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInWriter:Landroid/os/ParcelFileDescriptor;
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2e} :catch_30

    .line 1287
    .end local v0    # "pipe":[Landroid/os/ParcelFileDescriptor;
    :cond_2e
    :goto_2e
    nop

    .line 1288
    return-void

    .line 1285
    :catch_30
    move-exception v0

    .line 1286
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "Failed to create input stream for VM"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist createVmOutputPipes()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1253
    :try_start_0
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutReader:Landroid/os/ParcelFileDescriptor;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_a

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    if-nez v0, :cond_16

    .line 1254
    :cond_a
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 1255
    .local v0, "pipe":[Landroid/os/ParcelFileDescriptor;
    aget-object v3, v0, v2

    iput-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutReader:Landroid/os/ParcelFileDescriptor;

    .line 1256
    aget-object v3, v0, v1

    iput-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    .line 1259
    .end local v0    # "pipe":[Landroid/os/ParcelFileDescriptor;
    :cond_16
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogReader:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogWriter:Landroid/os/ParcelFileDescriptor;

    if-nez v0, :cond_2a

    .line 1260
    :cond_1e
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 1261
    .restart local v0    # "pipe":[Landroid/os/ParcelFileDescriptor;
    aget-object v2, v0, v2

    iput-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogReader:Landroid/os/ParcelFileDescriptor;

    .line 1262
    aget-object v1, v0, v1

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogWriter:Landroid/os/ParcelFileDescriptor;
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2a} :catch_2c

    .line 1266
    .end local v0    # "pipe":[Landroid/os/ParcelFileDescriptor;
    :cond_2a
    nop

    .line 1267
    return-void

    .line 1264
    :catch_2c
    move-exception v0

    .line 1265
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "Failed to create output stream for VM"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist deleteRecursively(Ljava/io/File;)V
    .registers 3
    .param p0, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1498
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-instance v1, Landroid/system/virtualmachine/VirtualMachine$1;

    invoke-direct {v1}, Landroid/system/virtualmachine/VirtualMachine$1;-><init>()V

    invoke-static {v0, v1}, Ljava/nio/file/Files;->walkFileTree(Ljava/nio/file/Path;Ljava/nio/file/FileVisitor;)Ljava/nio/file/Path;

    .line 1514
    return-void
.end method

.method private blacklist dropVm()V
    .registers 3

    .line 821
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mMemoryManagementCallbacks:Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 822
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    .line 823
    return-void
.end method

.method private blacklist executeCallback(Ljava/util/function/Consumer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/system/virtualmachine/VirtualMachineCallback;",
            ">;)V"
        }
    .end annotation

    .line 877
    .local p1, "fn":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/system/virtualmachine/VirtualMachineCallback;>;"
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 878
    :try_start_3
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallback:Landroid/system/virtualmachine/VirtualMachineCallback;

    .line 879
    .local v1, "callback":Landroid/system/virtualmachine/VirtualMachineCallback;
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 880
    .local v2, "executor":Ljava/util/concurrent/Executor;
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_24

    .line 881
    if-eqz v1, :cond_23

    if-nez v2, :cond_d

    goto :goto_23

    .line 884
    :cond_d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 886
    .local v3, "restoreToken":J
    :try_start_11
    new-instance v0, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, v1}, Landroid/system/virtualmachine/VirtualMachine$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Consumer;Landroid/system/virtualmachine/VirtualMachineCallback;)V

    invoke-interface {v2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1e

    .line 888
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 889
    nop

    .line 890
    return-void

    .line 888
    :catchall_1e
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 889
    throw v0

    .line 882
    .end local v3    # "restoreToken":J
    :cond_23
    :goto_23
    return-void

    .line 880
    .end local v1    # "callback":Landroid/system/virtualmachine/VirtualMachineCallback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    :catchall_24
    move-exception v1

    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    throw v1
.end method

.method static blacklist fromDescriptor(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineDescriptor;)Landroid/system/virtualmachine/VirtualMachine;
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "vmDescriptor"    # Landroid/system/virtualmachine/VirtualMachineDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 471
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->createVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 474
    .local v0, "vmDir":Ljava/io/File;
    nop

    .line 475
    :try_start_5
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->getConfigFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    invoke-static {v1}, Landroid/system/virtualmachine/VirtualMachineConfig;->from(Landroid/os/ParcelFileDescriptor;)Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v1

    .line 476
    .local v1, "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachine;

    invoke-static {}, Landroid/system/virtualmachine/VirtualizationService;->getInstance()Landroid/system/virtualmachine/VirtualizationService;

    move-result-object v3

    invoke-direct {v2, p0, p1, v1, v3}, Landroid/system/virtualmachine/VirtualMachine;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualmachine/VirtualizationService;)V

    .line 477
    .local v2, "vm":Landroid/system/virtualmachine/VirtualMachine;
    iget-object v3, v2, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    invoke-virtual {v1, v3}, Landroid/system/virtualmachine/VirtualMachineConfig;->serialize(Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_62

    .line 479
    :try_start_1b
    iget-object v3, v2, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_20} :catch_59
    .catchall {:try_start_1b .. :try_end_20} :catchall_62

    .line 482
    nop

    .line 483
    :try_start_21
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->getInstanceImgFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/system/virtualmachine/VirtualMachine;->importInstanceFrom(Landroid/os/ParcelFileDescriptor;)V

    .line 485
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->getEncryptedStoreFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v3
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_62

    if-eqz v3, :cond_45

    .line 487
    :try_start_2e
    iget-object v3, v2, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_3c
    .catchall {:try_start_2e .. :try_end_33} :catchall_62

    .line 491
    nop

    .line 492
    :try_start_34
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->getEncryptedStoreFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/system/virtualmachine/VirtualMachine;->importEncryptedStoreFrom(Landroid/os/ParcelFileDescriptor;)V

    goto :goto_45

    .line 488
    :catch_3c
    move-exception v3

    .line 489
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to create encrypted storage image"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    throw v4

    .line 494
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    :cond_45
    :goto_45
    iget-object v3, v2, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    if-eqz v3, :cond_53

    .line 495
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->getInstanceIdFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/system/virtualmachine/VirtualMachine;->importInstanceIdFrom(Landroid/os/ParcelFileDescriptor;)V

    .line 496
    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualMachine;->claimInstance()V
    :try_end_53
    .catchall {:try_start_34 .. :try_end_53} :catchall_62

    .line 498
    .end local v1    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :cond_53
    if-eqz p2, :cond_58

    :try_start_55
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->close()V
    :try_end_58
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_55 .. :try_end_58} :catch_6e
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_58} :catch_6e

    .line 499
    :cond_58
    return-object v2

    .line 480
    .restart local v1    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catch_59
    move-exception v3

    .line 481
    .restart local v3    # "e":Ljava/io/IOException;
    :try_start_5a
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "failed to create instance image"

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    throw v4
    :try_end_62
    .catchall {:try_start_5a .. :try_end_62} :catchall_62

    .line 474
    .end local v1    # "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    .end local v2    # "vm":Landroid/system/virtualmachine/VirtualMachine;
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    :catchall_62
    move-exception v1

    if-eqz p2, :cond_6d

    :try_start_65
    invoke-virtual {p2}, Landroid/system/virtualmachine/VirtualMachineDescriptor;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v2

    :try_start_6a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "vmDir":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    :cond_6d
    :goto_6d
    throw v1
    :try_end_6e
    .catch Landroid/system/virtualmachine/VirtualMachineException; {:try_start_6a .. :try_end_6e} :catch_6e
    .catch Ljava/lang/RuntimeException; {:try_start_6a .. :try_end_6e} :catch_6e

    .line 500
    .restart local v0    # "vmDir":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "vmDescriptor":Landroid/system/virtualmachine/VirtualMachineDescriptor;
    :catch_6e
    move-exception v1

    .line 503
    .local v1, "e":Ljava/lang/Exception;
    :try_start_6f
    invoke-static {v0}, Landroid/system/virtualmachine/VirtualMachine;->deleteRecursively(Ljava/io/File;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_72} :catch_73

    .line 506
    goto :goto_77

    .line 504
    :catch_73
    move-exception v2

    .line 505
    .local v2, "innerException":Ljava/lang/Exception;
    invoke-virtual {v1, v2}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 507
    .end local v2    # "innerException":Ljava/lang/Exception;
    :goto_77
    throw v1
.end method

.method private blacklist getRunningVm()Landroid/system/virtualizationservice/IVirtualMachine;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 829
    :try_start_0
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    .line 830
    invoke-interface {v0}, Landroid/system/virtualizationservice/IVirtualMachine;->getState()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/system/virtualmachine/VirtualMachine;->stateToStatus(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 831
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    return-object v0

    .line 833
    :cond_14
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mWasDeleted:Z

    if-nez v0, :cond_29

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmRootPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_29

    .line 836
    :cond_21
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "VM is not in running state"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v0

    .line 834
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :cond_29
    :goto_29
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "VM has been deleted"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v0
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_31} :catch_31

    .line 839
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_31
    move-exception v0

    .line 840
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private static blacklist getVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;

    .line 702
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 705
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "vm"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 706
    .local v0, "vmRoot":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 703
    .end local v0    # "vmRoot":Ljava/io/File;
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid VM name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist importEncryptedStoreFrom(Landroid/os/ParcelFileDescriptor;)V
    .registers 10
    .param p1, "encryptedStoreFd"    # Landroid/os/ParcelFileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1841
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_44

    .line 1842
    .local v0, "storeOutput":Ljava/nio/channels/FileChannel;
    :try_start_b
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v1, p1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_38

    move-object v7, v1

    .line 1843
    .local v7, "storeInput":Ljava/nio/channels/FileChannel;
    :try_start_15
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    const-wide/16 v3, 0x0

    move-object v1, v0

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_2c

    .line 1844
    if-eqz v7, :cond_25

    :try_start_22
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_38

    .end local v7    # "storeInput":Ljava/nio/channels/FileChannel;
    :cond_25
    if-eqz v0, :cond_2a

    :try_start_27
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_44

    .line 1846
    .end local v0    # "storeOutput":Ljava/nio/channels/FileChannel;
    :cond_2a
    nop

    .line 1847
    return-void

    .line 1841
    .restart local v0    # "storeOutput":Ljava/nio/channels/FileChannel;
    .restart local v7    # "storeInput":Ljava/nio/channels/FileChannel;
    :catchall_2c
    move-exception v1

    if-eqz v7, :cond_37

    :try_start_2f
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    :try_start_34
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "storeOutput":Ljava/nio/channels/FileChannel;
    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "encryptedStoreFd":Landroid/os/ParcelFileDescriptor;
    :cond_37
    :goto_37
    throw v1
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_38

    .end local v7    # "storeInput":Ljava/nio/channels/FileChannel;
    .restart local v0    # "storeOutput":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "encryptedStoreFd":Landroid/os/ParcelFileDescriptor;
    :catchall_38
    move-exception v1

    if-eqz v0, :cond_43

    :try_start_3b
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v2

    :try_start_40
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "encryptedStoreFd":Landroid/os/ParcelFileDescriptor;
    :cond_43
    :goto_43
    throw v1
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_44} :catch_44

    .line 1844
    .end local v0    # "storeOutput":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "encryptedStoreFd":Landroid/os/ParcelFileDescriptor;
    :catch_44
    move-exception v0

    .line 1845
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "failed to transfer encryptedstore image"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist importInstanceFrom(Landroid/os/ParcelFileDescriptor;)V
    .registers 10
    .param p1, "instanceFd"    # Landroid/os/ParcelFileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1831
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_44

    .line 1832
    .local v0, "instance":Ljava/nio/channels/FileChannel;
    :try_start_b
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v1, p1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_38

    move-object v7, v1

    .line 1833
    .local v7, "instanceInput":Ljava/nio/channels/FileChannel;
    :try_start_15
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    const-wide/16 v3, 0x0

    move-object v1, v0

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_2c

    .line 1834
    if-eqz v7, :cond_25

    :try_start_22
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_38

    .end local v7    # "instanceInput":Ljava/nio/channels/FileChannel;
    :cond_25
    if-eqz v0, :cond_2a

    :try_start_27
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_44

    .line 1836
    .end local v0    # "instance":Ljava/nio/channels/FileChannel;
    :cond_2a
    nop

    .line 1837
    return-void

    .line 1831
    .restart local v0    # "instance":Ljava/nio/channels/FileChannel;
    .restart local v7    # "instanceInput":Ljava/nio/channels/FileChannel;
    :catchall_2c
    move-exception v1

    if-eqz v7, :cond_37

    :try_start_2f
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    :try_start_34
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "instance":Ljava/nio/channels/FileChannel;
    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "instanceFd":Landroid/os/ParcelFileDescriptor;
    :cond_37
    :goto_37
    throw v1
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_38

    .end local v7    # "instanceInput":Ljava/nio/channels/FileChannel;
    .restart local v0    # "instance":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "instanceFd":Landroid/os/ParcelFileDescriptor;
    :catchall_38
    move-exception v1

    if-eqz v0, :cond_43

    :try_start_3b
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v2

    :try_start_40
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "instanceFd":Landroid/os/ParcelFileDescriptor;
    :cond_43
    :goto_43
    throw v1
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_44} :catch_44

    .line 1834
    .end local v0    # "instance":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "instanceFd":Landroid/os/ParcelFileDescriptor;
    :catch_44
    move-exception v0

    .line 1835
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "failed to transfer instance image"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist importInstanceIdFrom(Landroid/os/ParcelFileDescriptor;)V
    .registers 10
    .param p1, "instanceIdFd"    # Landroid/os/ParcelFileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1821
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_44

    .line 1822
    .local v0, "idOutput":Ljava/nio/channels/FileChannel;
    :try_start_b
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v1, p1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_38

    move-object v7, v1

    .line 1823
    .local v7, "idInput":Ljava/nio/channels/FileChannel;
    :try_start_15
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    const-wide/16 v3, 0x0

    move-object v1, v0

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_2c

    .line 1824
    if-eqz v7, :cond_25

    :try_start_22
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_38

    .end local v7    # "idInput":Ljava/nio/channels/FileChannel;
    :cond_25
    if-eqz v0, :cond_2a

    :try_start_27
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_44

    .line 1826
    .end local v0    # "idOutput":Ljava/nio/channels/FileChannel;
    :cond_2a
    nop

    .line 1827
    return-void

    .line 1821
    .restart local v0    # "idOutput":Ljava/nio/channels/FileChannel;
    .restart local v7    # "idInput":Ljava/nio/channels/FileChannel;
    :catchall_2c
    move-exception v1

    if-eqz v7, :cond_37

    :try_start_2f
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    :try_start_34
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "idOutput":Ljava/nio/channels/FileChannel;
    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "instanceIdFd":Landroid/os/ParcelFileDescriptor;
    :cond_37
    :goto_37
    throw v1
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_38

    .end local v7    # "idInput":Ljava/nio/channels/FileChannel;
    .restart local v0    # "idOutput":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "instanceIdFd":Landroid/os/ParcelFileDescriptor;
    :catchall_38
    move-exception v1

    if-eqz v0, :cond_43

    :try_start_3b
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v2

    :try_start_40
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "instanceIdFd":Landroid/os/ParcelFileDescriptor;
    :cond_43
    :goto_43
    throw v1
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_44} :catch_44

    .line 1824
    .end local v0    # "idOutput":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "instanceIdFd":Landroid/os/ParcelFileDescriptor;
    :catch_44
    move-exception v0

    .line 1825
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "failed to copy instance_id"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static synthetic blacklist lambda$createPtyConsole$1(Ljava/util/List;Ljava/lang/StringBuilder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[B)V
    .registers 7
    .param p0, "fd"    # Ljava/util/List;
    .param p1, "nameBuilder"    # Ljava/lang/StringBuilder;
    .param p2, "mfd"    # Ljava/io/FileDescriptor;
    .param p3, "sfd"    # Ljava/io/FileDescriptor;
    .param p4, "ptsName"    # [B

    .line 1310
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1311
    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1312
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p4, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1313
    return-void
.end method

.method static synthetic blacklist lambda$executeCallback$0(Ljava/util/function/Consumer;Landroid/system/virtualmachine/VirtualMachineCallback;)V
    .registers 2
    .param p0, "fn"    # Ljava/util/function/Consumer;
    .param p1, "callback"    # Landroid/system/virtualmachine/VirtualMachineCallback;

    .line 886
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static blacklist load(Landroid/content/Context;Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachine;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 603
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->getVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 604
    .local v0, "thisVmDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    .line 606
    const/4 v1, 0x0

    return-object v1

    .line 608
    :cond_c
    new-instance v1, Ljava/io/File;

    const-string v2, "config.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 609
    .local v1, "configFilePath":Ljava/io/File;
    invoke-static {v1}, Landroid/system/virtualmachine/VirtualMachineConfig;->from(Ljava/io/File;)Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v2

    .line 610
    .local v2, "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachine;

    .line 611
    invoke-static {}, Landroid/system/virtualmachine/VirtualizationService;->getInstance()Landroid/system/virtualmachine/VirtualizationService;

    move-result-object v4

    invoke-direct {v3, p0, p1, v2, v4}, Landroid/system/virtualmachine/VirtualMachine;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualmachine/VirtualizationService;)V

    .line 613
    .local v3, "vm":Landroid/system/virtualmachine/VirtualMachine;
    iget-object v4, v3, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    if-eqz v4, :cond_35

    iget-object v4, v3, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2d

    goto :goto_35

    .line 614
    :cond_2d
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "instance_id file missing"

    invoke-direct {v4, v5}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 616
    :cond_35
    :goto_35
    iget-object v4, v3, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_55

    .line 619
    invoke-virtual {v2}, Landroid/system/virtualmachine/VirtualMachineConfig;->isEncryptedStorageEnabled()Z

    move-result v4

    if-eqz v4, :cond_54

    iget-object v4, v3, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4c

    goto :goto_54

    .line 620
    :cond_4c
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "Storage image missing"

    invoke-direct {v4, v5}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 622
    :cond_54
    :goto_54
    return-object v3

    .line 617
    :cond_55
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v5, "instance image missing"

    invoke-direct {v4, v5}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private static native blacklist nativeConnectToVsockServer(Landroid/os/IBinder;I)Landroid/os/IBinder;
.end method

.method private static native blacklist nativeOpenPtyRawNonblock(Landroid/system/virtualmachine/VirtualMachine$OpenPtyCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static blacklist notifyInstanceRemoval(Ljava/io/File;Landroid/system/virtualmachine/VirtualizationService;)V
    .registers 6
    .param p0, "vmDirectory"    # Ljava/io/File;
    .param p1, "service"    # Landroid/system/virtualmachine/VirtualizationService;

    .line 651
    new-instance v0, Ljava/io/File;

    const-string v1, "instance_id"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 653
    .local v0, "instanceIdFile":Ljava/io/File;
    :try_start_7
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    .line 654
    .local v1, "instanceId":[B
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/system/virtualizationservice/IVirtualizationService;->removeVmInstance([B)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_16} :catch_17

    .line 659
    .end local v1    # "instanceId":[B
    goto :goto_1f

    .line 655
    :catch_17
    move-exception v1

    .line 658
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "VirtualMachine"

    const-string v3, "Failed to notify VS to remove the VM instance"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 660
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1f
    return-void
.end method

.method private static blacklist parseExtraApkListFromPayloadConfig(Landroid/util/JsonReader;)Ljava/util/List;
    .registers 4
    .param p0, "reader"    # Landroid/util/JsonReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/JsonReader;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1767
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1769
    .local v0, "apks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Landroid/util/JsonReader;->beginObject()V

    .line 1770
    :goto_8
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    .line 1771
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "extra_apks"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 1772
    invoke-virtual {p0}, Landroid/util/JsonReader;->beginArray()V

    .line 1773
    :goto_1d
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 1774
    invoke-virtual {p0}, Landroid/util/JsonReader;->beginObject()V

    .line 1775
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 1776
    .local v1, "name":Ljava/lang/String;
    const-string v2, "path"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 1777
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 1779
    :cond_3a
    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    .line 1781
    :goto_3d
    invoke-virtual {p0}, Landroid/util/JsonReader;->endObject()V

    .line 1782
    .end local v1    # "name":Ljava/lang/String;
    goto :goto_1d

    .line 1783
    :cond_41
    invoke-virtual {p0}, Landroid/util/JsonReader;->endArray()V

    goto :goto_8

    .line 1785
    :cond_45
    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_8

    .line 1788
    :cond_49
    invoke-virtual {p0}, Landroid/util/JsonReader;->endObject()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4c} :catch_4d

    .line 1789
    return-object v0

    .line 1790
    .end local v0    # "apks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_4d
    move-exception v0

    .line 1791
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v1, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist setupExtraApks(Landroid/content/Context;Landroid/system/virtualmachine/VirtualMachineConfig;Ljava/io/File;)Ljava/util/List;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "config"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .param p2, "vmDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/system/virtualmachine/VirtualMachineConfig;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1726
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getPayloadConfigPath()Ljava/lang/String;

    move-result-object v0

    .line 1727
    .local v0, "configPath":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->getExtraApks()Ljava/util/List;

    move-result-object v1

    .line 1728
    .local v1, "extraApks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_f

    .line 1729
    invoke-static {p0, p2, v0}, Landroid/system/virtualmachine/VirtualMachine;->setupExtraApksFromConfigFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 1730
    :cond_f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    .line 1731
    invoke-static {p0, p2, v1}, Landroid/system/virtualmachine/VirtualMachine;->setupExtraApksFromList(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 1733
    :cond_1a
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist setupExtraApksFromConfigFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "vmDir"    # Ljava/io/File;
    .param p2, "configPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1739
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_9} :catch_6c

    .line 1740
    .local v0, "zipFile":Ljava/util/zip/ZipFile;
    :try_start_9
    invoke-virtual {v0, p2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    .line 1741
    .local v1, "inputStream":Ljava/io/InputStream;
    new-instance v2, Landroid/util/JsonReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 1742
    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine;->parseExtraApkListFromPayloadConfig(Landroid/util/JsonReader;)Ljava/util/List;

    move-result-object v2

    .line 1745
    .local v2, "apkList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 1746
    .local v3, "extraApks":Ljava/util/List;, "Ljava/util/List<Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_29
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5d

    .line 1747
    new-instance v5, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    new-instance v6, Ljava/io/File;

    .line 1749
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "extra_idsig_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v5, v6, v7}, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;-><init>(Ljava/io/File;Ljava/io/File;)V

    .line 1747
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5a
    .catchall {:try_start_9 .. :try_end_5a} :catchall_62

    .line 1746
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    .line 1753
    .end local v4    # "i":I
    :cond_5d
    nop

    .line 1754
    :try_start_5e
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_61} :catch_6c

    .line 1753
    return-object v3

    .line 1739
    .end local v1    # "inputStream":Ljava/io/InputStream;
    .end local v2    # "apkList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "extraApks":Ljava/util/List;, "Ljava/util/List<Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;>;"
    :catchall_62
    move-exception v1

    :try_start_63
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception v2

    :try_start_68
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "vmDir":Ljava/io/File;
    .end local p2    # "configPath":Ljava/lang/String;
    :goto_6b
    throw v1
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6c} :catch_6c

    .line 1754
    .end local v0    # "zipFile":Ljava/util/zip/ZipFile;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "vmDir":Ljava/io/File;
    .restart local p2    # "configPath":Ljava/lang/String;
    :catch_6c
    move-exception v0

    .line 1755
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "Couldn\'t parse extra apks from the vm config"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist setupExtraApksFromList(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)Ljava/util/List;
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "vmDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1797
    .local p2, "extraApkInfo":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 1798
    .local v0, "count":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 1799
    .local v1, "extraApks":Ljava/util/List;, "Ljava/util/List<Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_55

    .line 1800
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1803
    .local v3, "packageName":Ljava/lang/String;
    nop

    .line 1804
    :try_start_13
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 1806
    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v5

    .line 1805
    invoke-virtual {v4, v3, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v4
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13 .. :try_end_21} :catch_4c

    .line 1809
    .local v4, "appInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 1811
    new-instance v5, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    new-instance v6, Ljava/io/File;

    iget-object v7, v4, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "extra_idsig_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v5, v6, v7}, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;-><init>(Ljava/io/File;Ljava/io/File;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1799
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v4    # "appInfo":Landroid/content/pm/ApplicationInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1807
    .restart local v3    # "packageName":Ljava/lang/String;
    :catch_4c
    move-exception v4

    .line 1808
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v5, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v6, "Extra APK package not found"

    invoke-direct {v5, v6, v4}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 1816
    .end local v2    # "i":I
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v4    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_55
    return-object v1
.end method

.method private blacklist stateToStatus(I)I
    .registers 3
    .param p1, "state"    # I

    .line 781
    packed-switch p1, :pswitch_data_8

    .line 790
    const/4 v0, 0x0

    return v0

    .line 786
    :pswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist validatePort(J)I
    .registers 6
    .param p1, "port"    # J

    .line 1617
    const-wide/16 v0, 0x400

    cmp-long v0, p1, v0

    if-ltz v0, :cond_11

    const-wide v0, 0xffffffffL

    cmp-long v0, p1, v0

    if-gtz v0, :cond_11

    .line 1620
    long-to-int v0, p1

    return v0

    .line 1618
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad port "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist vmInstanceCleanup(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 640
    invoke-static {p0, p1}, Landroid/system/virtualmachine/VirtualMachine;->getVmDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 641
    .local v0, "vmDir":Ljava/io/File;
    invoke-static {}, Landroid/system/virtualmachine/VirtualizationService;->getInstance()Landroid/system/virtualmachine/VirtualizationService;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/system/virtualmachine/VirtualMachine;->notifyInstanceRemoval(Ljava/io/File;Landroid/system/virtualmachine/VirtualizationService;)V

    .line 643
    :try_start_b
    invoke-static {v0}, Landroid/system/virtualmachine/VirtualMachine;->deleteRecursively(Ljava/io/File;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_10

    .line 646
    nop

    .line 647
    return-void

    .line 644
    :catch_10
    move-exception v1

    .line 645
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v2, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method private blacklist writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z
    .registers 8
    .param p1, "sock"    # Landroid/os/ParcelFileDescriptor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/ParcelFileDescriptor;",
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachine$InputEvent;",
            ">;)Z"
        }
    .end annotation

    .line 1068
    .local p2, "evtList":Ljava/util/List;, "Ljava/util/List<Landroid/system/virtualmachine/VirtualMachine$InputEvent;>;"
    nop

    .line 1069
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1070
    .local v0, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1071
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1072
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    .line 1073
    .local v2, "e":Landroid/system/virtualmachine/VirtualMachine$InputEvent;
    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->-$$Nest$fgettype(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)S

    move-result v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1074
    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->-$$Nest$fgetcode(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)S

    move-result v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1075
    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->-$$Nest$fgetvalue(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1076
    .end local v2    # "e":Landroid/system/virtualmachine/VirtualMachine$InputEvent;
    goto :goto_17

    .line 1078
    :cond_39
    nop

    .line 1079
    const/4 v1, 0x0

    :try_start_3b
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    array-length v4, v4

    .line 1078
    invoke-static {v2, v3, v1, v4}, Llibcore/io/IoBridge;->write(Ljava/io/FileDescriptor;[BII)V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_4b} :catch_4e

    .line 1083
    nop

    .line 1084
    const/4 v1, 0x1

    return v1

    .line 1080
    :catch_4e
    move-exception v2

    .line 1081
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "VirtualMachine"

    const-string v4, "cannot send event"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1082
    return v1
.end method


# virtual methods
.method blacklist claimInstance()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 665
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    if-eqz v0, :cond_27

    .line 666
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    invoke-virtual {v0}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v0

    .line 668
    .local v0, "service":Landroid/system/virtualizationservice/IVirtualizationService;
    :try_start_a
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    .line 669
    .local v1, "instanceId":[B
    invoke-interface {v0, v1}, Landroid/system/virtualizationservice/IVirtualizationService;->claimVmInstance([B)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_17} :catch_1e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_17} :catch_18

    .line 675
    .end local v1    # "instanceId":[B
    goto :goto_27

    .line 673
    :catch_18
    move-exception v1

    .line 674
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 671
    .end local v1    # "e":Landroid/os/RemoteException;
    :catch_1e
    move-exception v1

    .line 672
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "failed to read instance_id"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 677
    .end local v0    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    .end local v1    # "e":Ljava/io/IOException;
    :cond_27
    :goto_27
    return-void
.end method

.method public whitelist clearCallback()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 867
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 868
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallback:Landroid/system/virtualmachine/VirtualMachineCallback;

    .line 869
    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 870
    monitor-exit v0

    .line 871
    return-void

    .line 870
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public whitelist test-api close()V
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1476
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1477
    :try_start_3
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    if-nez v1, :cond_9

    .line 1478
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_2f

    return-void

    .line 1481
    :cond_9
    :try_start_9
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    invoke-interface {v1}, Landroid/system/virtualizationservice/IVirtualMachine;->getState()I

    move-result v1

    invoke-direct {p0, v1}, Landroid/system/virtualmachine/VirtualMachine;->stateToStatus(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1e

    .line 1482
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    invoke-interface {v1}, Landroid/system/virtualizationservice/IVirtualMachine;->stop()V

    .line 1483
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->dropVm()V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_9 .. :try_end_1e} :catch_1f
    .catchall {:try_start_9 .. :try_end_1e} :catchall_2f

    .line 1491
    :cond_1e
    goto :goto_27

    .line 1487
    :catch_1f
    move-exception v1

    .line 1490
    .local v1, "e":Landroid/os/ServiceSpecificException;
    :try_start_20
    const-string v2, "VirtualMachine"

    const-string v3, "Ignoring error on close()"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1492
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    :goto_27
    monitor-exit v0

    .line 1493
    return-void

    .line 1485
    :catch_29
    move-exception v1

    .line 1486
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2

    .line 1492
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_20 .. :try_end_31} :catchall_2f

    throw v1
.end method

.method public whitelist connectToVsockServer(J)Landroid/os/IBinder;
    .registers 7
    .param p1, "port"    # J
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1576
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1577
    nop

    .line 1578
    :try_start_4
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->getRunningVm()Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v1

    invoke-interface {v1}, Landroid/system/virtualizationservice/IVirtualMachine;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-direct {p0, p1, p2}, Landroid/system/virtualmachine/VirtualMachine;->validatePort(J)I

    move-result v2

    invoke-static {v1, v2}, Landroid/system/virtualmachine/VirtualMachine;->nativeConnectToVsockServer(Landroid/os/IBinder;I)Landroid/os/IBinder;

    move-result-object v1

    .line 1579
    .local v1, "iBinder":Landroid/os/IBinder;
    if-eqz v1, :cond_18

    .line 1582
    monitor-exit v0

    return-object v1

    .line 1580
    :cond_18
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "Failed to connect to vsock server"

    invoke-direct {v2, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "port":J
    throw v2

    .line 1583
    .end local v1    # "iBinder":Landroid/os/IBinder;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "port":J
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_4 .. :try_end_22} :catchall_20

    throw v1
.end method

.method public whitelist connectVsock(J)Landroid/os/ParcelFileDescriptor;
    .registers 6
    .param p1, "port"    # J
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1602
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1604
    :try_start_3
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->getRunningVm()Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v1

    invoke-direct {p0, p1, p2}, Landroid/system/virtualmachine/VirtualMachine;->validatePort(J)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/system/virtualizationservice/IVirtualMachine;->connectVsock(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_f} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_f} :catch_13
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    :try_start_f
    monitor-exit v0

    return-object v1

    .line 1610
    :catchall_11
    move-exception v1

    goto :goto_20

    .line 1607
    :catch_13
    move-exception v1

    .line 1608
    .local v1, "e":Landroid/os/ServiceSpecificException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v2, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "port":J
    throw v2

    .line 1605
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "port":J
    :catch_1a
    move-exception v1

    .line 1606
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "port":J
    throw v2

    .line 1610
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "port":J
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_11

    throw v1
.end method

.method blacklist delete(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 627
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 628
    :try_start_3
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->checkStopped()V

    .line 631
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mWasDeleted:Z

    .line 632
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_e

    .line 633
    invoke-static {p1, p2}, Landroid/system/virtualmachine/VirtualMachine;->vmInstanceCleanup(Landroid/content/Context;Ljava/lang/String;)V

    .line 634
    return-void

    .line 632
    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist enableTestAttestation()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1651
    :try_start_0
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    invoke-virtual {v0}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v0

    invoke-interface {v0}, Landroid/system/virtualizationservice/IVirtualizationService;->enableTestAttestation()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_b

    .line 1654
    nop

    .line 1655
    return-void

    .line 1652
    :catch_b
    move-exception v0

    .line 1653
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getConfig()Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 735
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 736
    :try_start_3
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfig:Landroid/system/virtualmachine/VirtualMachineConfig;

    monitor-exit v0

    return-object v1

    .line 737
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getConsoleInput()Ljava/io/OutputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1390
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmConsoleInputSupported:Z

    if-eqz v0, :cond_1a

    .line 1393
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1394
    :try_start_7
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createVmInputPipes()V

    .line 1395
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInWriter:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    monitor-exit v0

    return-object v1

    .line 1396
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 1391
    :cond_1a
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "VM console input is not supported"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getConsoleOutput()Ljava/io/InputStream;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1366
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    if-eqz v0, :cond_1a

    .line 1369
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1370
    :try_start_7
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createVmOutputPipes()V

    .line 1371
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutReader:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    monitor-exit v0

    return-object v1

    .line 1372
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 1367
    :cond_1a
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "Capturing vm outputs is turned off"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getHostConsoleName()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1339
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v0, :cond_11

    .line 1342
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1343
    :try_start_7
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createPtyConsole()V

    .line 1344
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtsName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 1345
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1

    .line 1340
    :cond_11
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "Host console is not enabled"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getLogOutput()Ljava/io/InputStream;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1418
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    if-eqz v0, :cond_1a

    .line 1421
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1422
    :try_start_7
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createVmOutputPipes()V

    .line 1423
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogReader:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    monitor-exit v0

    return-object v1

    .line 1424
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 1419
    :cond_1a
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v1, "Capturing vm outputs is turned off"

    invoke-direct {v0, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getName()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 718
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRootDir()Ljava/io/File;
    .registers 2

    .line 1632
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmRootPath:Ljava/io/File;

    return-object v0
.end method

.method public whitelist getStatus()I
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 752
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 753
    :try_start_3
    iget-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mWasDeleted:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_a

    .line 754
    monitor-exit v0

    return v2

    .line 756
    :cond_a
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    .line 757
    .local v1, "virtualMachine":Landroid/system/virtualizationservice/IVirtualMachine;
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_36

    .line 760
    if-nez v1, :cond_11

    .line 761
    const/4 v0, 0x0

    .local v0, "status":I
    goto :goto_1a

    .line 764
    .end local v0    # "status":I
    :cond_11
    :try_start_11
    invoke-interface {v1}, Landroid/system/virtualizationservice/IVirtualMachine;->getState()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/system/virtualmachine/VirtualMachine;->stateToStatus(I)I

    move-result v0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_19} :catch_30

    .line 767
    .restart local v0    # "status":I
    nop

    .line 769
    :goto_1a
    if-nez v0, :cond_2f

    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmRootPath:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2f

    .line 772
    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 773
    :try_start_27
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->dropVm()V

    .line 774
    monitor-exit v3

    .line 775
    return v2

    .line 774
    :catchall_2c
    move-exception v2

    monitor-exit v3
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_2c

    throw v2

    .line 777
    :cond_2f
    return v0

    .line 765
    .end local v0    # "status":I
    :catch_30
    move-exception v0

    .line 766
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 757
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "virtualMachine":Landroid/system/virtualizationservice/IVirtualMachine;
    :catchall_36
    move-exception v1

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v1
.end method

.method public whitelist run()V
    .registers 11
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1147
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1148
    :try_start_3
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->checkStopped()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_112

    .line 1151
    :try_start_6
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mIdsigFilePath:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 1152
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mExtraApks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;

    .line 1153
    .local v2, "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    iget-object v3, v2, Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;->idsig:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_22} :catch_109
    .catchall {:try_start_6 .. :try_end_22} :catchall_112

    .line 1154
    nop

    .end local v2    # "extraApk":Landroid/system/virtualmachine/VirtualMachine$ExtraApkSpec;
    goto :goto_11

    .line 1158
    :cond_24
    nop

    .line 1160
    :try_start_25
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualizationService:Landroid/system/virtualmachine/VirtualizationService;

    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualizationService;->getBinder()Landroid/system/virtualizationservice/IVirtualizationService;

    move-result-object v1
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_112

    .line 1163
    .local v1, "service":Landroid/system/virtualizationservice/IVirtualizationService;
    :try_start_2b
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v2, :cond_32

    .line 1164
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createPtyConsole()V

    .line 1167
    :cond_32
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    if-eqz v2, :cond_39

    .line 1168
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createVmOutputPipes()V

    .line 1171
    :cond_39
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmConsoleInputSupported:Z

    if-eqz v2, :cond_40

    .line 1172
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->createVmInputPipes()V

    .line 1175
    :cond_40
    const/4 v2, 0x0

    .line 1176
    .local v2, "consoleOutFd":Landroid/os/ParcelFileDescriptor;
    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v3, :cond_9f

    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    if-eqz v3, :cond_9f

    .line 1179
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 1180
    .local v3, "pipe":[Landroid/os/ParcelFileDescriptor;
    const/4 v4, 0x0

    aget-object v4, v3, v4

    iput-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mTeeConsoleOutReader:Landroid/os/ParcelFileDescriptor;

    .line 1181
    const/4 v4, 0x1

    aget-object v4, v3, v4

    iput-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mTeeConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    .line 1182
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mTeeConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    move-object v2, v4

    .line 1183
    new-instance v4, Landroid/system/virtualmachine/VirtualMachine$TeeWorker;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " console"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/FileInputStream;

    iget-object v7, p0, Landroid/system/virtualmachine/VirtualMachine;->mTeeConsoleOutReader:Landroid/os/ParcelFileDescriptor;

    .line 1186
    invoke-virtual {v7}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    new-instance v7, Ljava/io/FileOutputStream;

    iget-object v8, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    .line 1188
    invoke-virtual {v8}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    new-instance v8, Ljava/io/FileOutputStream;

    iget-object v9, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    .line 1190
    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 1187
    invoke-static {v7, v8}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v4, v5, v6, v7}, Landroid/system/virtualmachine/VirtualMachine$TeeWorker;-><init>(Ljava/lang/String;Ljava/io/InputStream;Ljava/util/Collection;)V

    .line 1193
    .local v4, "tee":Landroid/system/virtualmachine/VirtualMachine$TeeWorker;
    iget-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v5, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1194
    .end local v3    # "pipe":[Landroid/os/ParcelFileDescriptor;
    .end local v4    # "tee":Landroid/system/virtualmachine/VirtualMachine$TeeWorker;
    goto :goto_ae

    :cond_9f
    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v3, :cond_a7

    .line 1195
    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    move-object v2, v3

    goto :goto_ae

    .line 1196
    :cond_a7
    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmOutputCaptured:Z

    if-eqz v3, :cond_ae

    .line 1197
    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleOutWriter:Landroid/os/ParcelFileDescriptor;

    move-object v2, v3

    .line 1200
    :cond_ae
    :goto_ae
    const/4 v3, 0x0

    .line 1201
    .local v3, "consoleInFd":Landroid/os/ParcelFileDescriptor;
    iget-boolean v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mConnectVmConsole:Z

    if-eqz v4, :cond_b7

    .line 1202
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mPtyFd:Landroid/os/ParcelFileDescriptor;

    move-object v3, v4

    goto :goto_be

    .line 1203
    :cond_b7
    iget-boolean v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mVmConsoleInputSupported:Z

    if-eqz v4, :cond_be

    .line 1204
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mConsoleInReader:Landroid/os/ParcelFileDescriptor;

    move-object v3, v4

    .line 1207
    :cond_be
    :goto_be
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachine;->getConfig()Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v4

    .line 1209
    .local v4, "vmConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    invoke-virtual {v4}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v5

    if-eqz v5, :cond_cd

    .line 1210
    invoke-direct {p0, v4}, Landroid/system/virtualmachine/VirtualMachine;->createVirtualMachineConfigForRawFrom(Landroid/system/virtualmachine/VirtualMachineConfig;)Landroid/system/virtualizationservice/VirtualMachineConfig;

    move-result-object v5

    goto :goto_d1

    .line 1211
    :cond_cd
    invoke-direct {p0, v4, v1}, Landroid/system/virtualmachine/VirtualMachine;->createVirtualMachineConfigForAppFrom(Landroid/system/virtualmachine/VirtualMachineConfig;Landroid/system/virtualizationservice/IVirtualizationService;)Landroid/system/virtualizationservice/VirtualMachineConfig;

    move-result-object v5

    :goto_d1
    nop

    .line 1213
    .local v5, "vmConfigParcel":Landroid/system/virtualizationservice/VirtualMachineConfig;
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mLogWriter:Landroid/os/ParcelFileDescriptor;

    .line 1214
    invoke-interface {v1, v5, v2, v3, v6}, Landroid/system/virtualizationservice/IVirtualizationService;->createVm(Landroid/system/virtualizationservice/VirtualMachineConfig;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v6

    iput-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    .line 1215
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    new-instance v7, Landroid/system/virtualmachine/VirtualMachine$CallbackTranslator;

    invoke-direct {v7, p0, v1}, Landroid/system/virtualmachine/VirtualMachine$CallbackTranslator;-><init>(Landroid/system/virtualmachine/VirtualMachine;Landroid/system/virtualizationservice/IVirtualizationService;)V

    invoke-interface {v6, v7}, Landroid/system/virtualizationservice/IVirtualMachine;->registerCallback(Landroid/system/virtualizationservice/IVirtualMachineCallback;)V

    .line 1216
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mContext:Landroid/content/Context;

    iget-object v7, p0, Landroid/system/virtualmachine/VirtualMachine;->mMemoryManagementCallbacks:Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;

    invoke-virtual {v6, v7}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 1217
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    invoke-interface {v6}, Landroid/system/virtualizationservice/IVirtualMachine;->start()V
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_f0} :catch_100
    .catch Ljava/lang/IllegalStateException; {:try_start_2b .. :try_end_f0} :catch_f9
    .catch Landroid/os/ServiceSpecificException; {:try_start_2b .. :try_end_f0} :catch_f9
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_f0} :catch_f3
    .catchall {:try_start_2b .. :try_end_f0} :catchall_112

    .line 1224
    .end local v2    # "consoleOutFd":Landroid/os/ParcelFileDescriptor;
    .end local v3    # "consoleInFd":Landroid/os/ParcelFileDescriptor;
    .end local v4    # "vmConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    .end local v5    # "vmConfigParcel":Landroid/system/virtualizationservice/VirtualMachineConfig;
    nop

    .line 1225
    .end local v1    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    :try_start_f1
    monitor-exit v0

    .line 1226
    return-void

    .line 1222
    .restart local v1    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    :catch_f3
    move-exception v2

    .line 1223
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v3

    .line 1220
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_f9
    move-exception v2

    .line 1221
    .local v2, "e":Ljava/lang/RuntimeException;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v3, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v3

    .line 1218
    .end local v2    # "e":Ljava/lang/RuntimeException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_100
    move-exception v2

    .line 1219
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v4, "failed to persist files"

    invoke-direct {v3, v4, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v3

    .line 1155
    .end local v1    # "service":Landroid/system/virtualizationservice/IVirtualizationService;
    .end local v2    # "e":Ljava/io/IOException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_109
    move-exception v1

    .line 1157
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "Failed to create APK signature file"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2

    .line 1225
    .end local v1    # "e":Ljava/io/IOException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catchall_112
    move-exception v1

    monitor-exit v0
    :try_end_114
    .catchall {:try_start_f1 .. :try_end_114} :catchall_112

    throw v1
.end method

.method public blacklist sendKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 14
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 934
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mKeySock:Landroid/os/ParcelFileDescriptor;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 935
    const-string v0, "VirtualMachine"

    const-string v2, "mKeySock == null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    return v1

    .line 939
    :cond_d
    const/4 v0, 0x0

    .line 940
    .local v0, "EV_SYN":S
    const/4 v2, 0x1

    .line 941
    .local v2, "EV_KEY":S
    const/4 v3, 0x0

    .line 942
    .local v3, "SYN_REPORT":S
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_19

    move v4, v5

    goto :goto_1a

    :cond_19
    move v4, v1

    .line 944
    .local v4, "down":Z
    :goto_1a
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mKeySock:Landroid/os/ParcelFileDescriptor;

    const/4 v7, 0x2

    new-array v7, v7, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v8, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    .line 947
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v9

    int-to-short v9, v9

    if-eqz v4, :cond_2a

    move v10, v5

    goto :goto_2b

    :cond_2a
    move v10, v1

    :goto_2b
    const/4 v11, 0x0

    invoke-direct {v8, v2, v9, v10, v11}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    aput-object v8, v7, v1

    new-instance v8, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v8, v0, v3, v1, v11}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    aput-object v8, v7, v5

    .line 946
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 944
    invoke-direct {p0, v6, v1}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v1

    return v1
.end method

.method public blacklist sendMouseEvent(Landroid/view/MotionEvent;)Z
    .registers 20
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 953
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    const-string v3, "VirtualMachine"

    const/4 v4, 0x0

    if-nez v2, :cond_11

    .line 954
    const-string v2, "mMouseSock == null"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    return v4

    .line 958
    :cond_11
    const/4 v2, 0x0

    .line 959
    .local v2, "EV_SYN":S
    const/4 v5, 0x2

    .line 960
    .local v5, "EV_REL":S
    const/4 v6, 0x1

    .line 961
    .local v6, "EV_KEY":S
    const/4 v7, 0x0

    .line 962
    .local v7, "REL_X":S
    const/4 v8, 0x1

    .line 963
    .local v8, "REL_Y":S
    const/4 v9, 0x0

    .line 964
    .local v9, "SYN_REPORT":S
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v10

    const/4 v11, 0x2

    sparse-switch v10, :sswitch_data_106

    .line 1034
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1035
    const/4 v1, 0x0

    return v1

    .line 976
    :sswitch_28
    const/16 v10, 0x110

    .line 977
    .local v10, "BTN_LEFT":S
    const/16 v14, 0x111

    .line 978
    .local v14, "BTN_RIGHT":S
    const/16 v15, 0x112

    .line 980
    .local v15, "BTN_MIDDLE":S
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionButton()I

    move-result v16

    packed-switch v16, :pswitch_data_120

    .line 991
    :pswitch_35
    move/from16 v17, v10

    move v10, v4

    .end local v10    # "BTN_LEFT":S
    .local v17, "BTN_LEFT":S
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    return v10

    .line 988
    .end local v17    # "BTN_LEFT":S
    .restart local v10    # "BTN_LEFT":S
    :pswitch_40
    move v3, v15

    .line 989
    .local v3, "keyCode":S
    goto :goto_46

    .line 985
    .end local v3    # "keyCode":S
    :pswitch_42
    move v3, v14

    .line 986
    .restart local v3    # "keyCode":S
    goto :goto_46

    .line 982
    .end local v3    # "keyCode":S
    :pswitch_44
    move v3, v10

    .line 983
    .restart local v3    # "keyCode":S
    nop

    .line 994
    :goto_46
    iget-object v12, v0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    new-array v11, v11, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v4, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    .line 1000
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v13

    move/from16 v17, v10

    .end local v10    # "BTN_LEFT":S
    .restart local v17    # "BTN_LEFT":S
    const/16 v10, 0xb

    if-ne v13, v10, :cond_58

    .line 1001
    const/4 v10, 0x1

    goto :goto_59

    .line 1002
    :cond_58
    const/4 v10, 0x0

    :goto_59
    const/4 v13, 0x0

    invoke-direct {v4, v6, v3, v10, v13}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v10, 0x0

    aput-object v4, v11, v10

    new-instance v4, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v4, v2, v9, v10, v13}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v10, 0x1

    aput-object v4, v11, v10

    .line 996
    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 994
    invoke-direct {v0, v12, v4}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v4

    return v4

    .line 1005
    .end local v3    # "keyCode":S
    .end local v14    # "BTN_RIGHT":S
    .end local v15    # "BTN_MIDDLE":S
    .end local v17    # "BTN_LEFT":S
    :sswitch_71
    const/4 v4, 0x6

    .line 1006
    .local v4, "REL_HWHEEL":S
    const/16 v10, 0x8

    .line 1007
    .local v10, "REL_WHEEL":S
    const/16 v12, 0xa

    invoke-virtual {v1, v12}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v12

    float-to-int v12, v12

    .line 1008
    .local v12, "scrollX":I
    const/16 v13, 0x9

    invoke-virtual {v1, v13}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v13

    float-to-int v13, v13

    .line 1009
    .local v13, "scrollY":I
    const/4 v14, 0x1

    .line 1010
    .local v14, "status":Z
    if-eqz v12, :cond_a7

    .line 1011
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    new-array v11, v11, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v15, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    const/4 v1, 0x0

    invoke-direct {v15, v5, v4, v12, v1}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v1, 0x0

    aput-object v15, v11, v1

    new-instance v15, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    move/from16 v17, v4

    const/4 v4, 0x0

    .end local v4    # "REL_HWHEEL":S
    .local v17, "REL_HWHEEL":S
    invoke-direct {v15, v2, v9, v1, v4}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v1, 0x1

    aput-object v15, v11, v1

    .line 1014
    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1012
    invoke-direct {v0, v3, v1}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v1

    and-int/2addr v1, v14

    .end local v14    # "status":Z
    .local v1, "status":Z
    goto :goto_c9

    .line 1017
    .end local v1    # "status":Z
    .end local v17    # "REL_HWHEEL":S
    .restart local v4    # "REL_HWHEEL":S
    .restart local v14    # "status":Z
    :cond_a7
    move/from16 v17, v4

    .end local v4    # "REL_HWHEEL":S
    .restart local v17    # "REL_HWHEEL":S
    if-eqz v13, :cond_ca

    .line 1018
    iget-object v1, v0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    new-array v3, v11, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v4, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    const/4 v11, 0x0

    invoke-direct {v4, v5, v10, v13, v11}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v15, 0x0

    aput-object v4, v3, v15

    new-instance v4, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v4, v2, v9, v15, v11}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v11, 0x1

    aput-object v4, v3, v11

    .line 1021
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1019
    invoke-direct {v0, v1, v3}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v1

    and-int/2addr v1, v14

    .line 1028
    .end local v14    # "status":Z
    .restart local v1    # "status":Z
    :goto_c9
    return v1

    .line 1025
    .end local v1    # "status":Z
    .restart local v14    # "status":Z
    :cond_ca
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    const/4 v1, 0x0

    return v1

    .line 966
    .end local v10    # "REL_WHEEL":S
    .end local v12    # "scrollX":I
    .end local v13    # "scrollY":I
    .end local v14    # "status":Z
    .end local v17    # "REL_HWHEEL":S
    :sswitch_d3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 967
    .local v1, "x":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    .line 968
    .local v3, "y":I
    iget-object v4, v0, Landroid/system/virtualmachine/VirtualMachine;->mMouseSock:Landroid/os/ParcelFileDescriptor;

    const/4 v10, 0x3

    new-array v10, v10, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v12, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    const/4 v13, 0x0

    invoke-direct {v12, v5, v7, v1, v13}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v14, 0x0

    aput-object v12, v10, v14

    new-instance v12, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v12, v5, v8, v3, v13}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v15, 0x1

    aput-object v12, v10, v15

    new-instance v12, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v12, v2, v9, v14, v13}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    aput-object v12, v10, v11

    .line 970
    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 968
    invoke-direct {v0, v4, v10}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v4

    return v4

    .line 1032
    .end local v1    # "x":I
    .end local v3    # "y":I
    :sswitch_103
    const/4 v15, 0x1

    return v15

    nop

    :sswitch_data_106
    .sparse-switch
        0x0 -> :sswitch_103
        0x1 -> :sswitch_103
        0x2 -> :sswitch_d3
        0x8 -> :sswitch_71
        0xb -> :sswitch_28
        0xc -> :sswitch_28
    .end sparse-switch

    :pswitch_data_120
    .packed-switch 0x1
        :pswitch_44
        :pswitch_42
        :pswitch_35
        :pswitch_40
    .end packed-switch
.end method

.method public blacklist sendSingleTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 19
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 1041
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/system/virtualmachine/VirtualMachine;->mTouchSock:Landroid/os/ParcelFileDescriptor;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    .line 1042
    const-string v1, "VirtualMachine"

    const-string v3, "mTouchSock == null"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    return v2

    .line 1046
    :cond_f
    const/4 v1, 0x0

    .line 1047
    .local v1, "EV_SYN":S
    const/4 v3, 0x3

    .line 1048
    .local v3, "EV_ABS":S
    const/4 v4, 0x1

    .line 1049
    .local v4, "EV_KEY":S
    const/16 v5, 0x14a

    .line 1050
    .local v5, "BTN_TOUCH":S
    const/4 v6, 0x0

    .line 1051
    .local v6, "ABS_X":S
    const/4 v7, 0x1

    .line 1052
    .local v7, "ABS_Y":S
    const/4 v8, 0x0

    .line 1054
    .local v8, "SYN_REPORT":S
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    .line 1055
    .local v9, "x":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v10

    float-to-int v10, v10

    .line 1056
    .local v10, "y":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_2a

    move v11, v12

    goto :goto_2b

    :cond_2a
    move v11, v2

    .line 1058
    .local v11, "down":Z
    :goto_2b
    iget-object v13, v0, Landroid/system/virtualmachine/VirtualMachine;->mTouchSock:Landroid/os/ParcelFileDescriptor;

    const/4 v14, 0x4

    new-array v14, v14, [Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    new-instance v15, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    const/4 v12, 0x0

    invoke-direct {v15, v3, v6, v9, v12}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    aput-object v15, v14, v2

    new-instance v15, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    invoke-direct {v15, v3, v7, v10, v12}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/16 v16, 0x1

    aput-object v15, v14, v16

    new-instance v15, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    .line 1063
    if-eqz v11, :cond_47

    move/from16 v2, v16

    :cond_47
    invoke-direct {v15, v4, v5, v2, v12}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v2, 0x2

    aput-object v15, v14, v2

    new-instance v2, Landroid/system/virtualmachine/VirtualMachine$InputEvent;

    const/4 v15, 0x0

    invoke-direct {v2, v1, v8, v15, v12}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V

    const/4 v12, 0x3

    aput-object v2, v14, v12

    .line 1060
    invoke-static {v14}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1058
    invoke-direct {v0, v13, v2}, Landroid/system/virtualmachine/VirtualMachine;->writeEventsToSock(Landroid/os/ParcelFileDescriptor;Ljava/util/List;)Z

    move-result v2

    return v2
.end method

.method public whitelist setCallback(Ljava/util/concurrent/Executor;Landroid/system/virtualmachine/VirtualMachineCallback;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/system/virtualmachine/VirtualMachineCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 854
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 855
    :try_start_3
    iput-object p2, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallback:Landroid/system/virtualmachine/VirtualMachineCallback;

    .line 856
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachine;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 857
    monitor-exit v0

    .line 858
    return-void

    .line 857
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method public whitelist setConfig(Landroid/system/virtualmachine/VirtualMachineConfig;)Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 6
    .param p1, "newConfig"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1536
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1537
    :try_start_3
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfig:Landroid/system/virtualmachine/VirtualMachineConfig;

    .line 1538
    .local v1, "oldConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    invoke-virtual {v1, p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->isCompatibleWith(Landroid/system/virtualmachine/VirtualMachineConfig;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 1541
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->checkStopped()V

    .line 1543
    if-eq v1, p1, :cond_1c

    .line 1546
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1547
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    invoke-virtual {p1, v2}, Landroid/system/virtualmachine/VirtualMachineConfig;->serialize(Ljava/io/File;)V

    .line 1548
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfig:Landroid/system/virtualmachine/VirtualMachineConfig;

    .line 1550
    :cond_1c
    monitor-exit v0

    return-object v1

    .line 1539
    :cond_1e
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "incompatible config"

    invoke-direct {v2, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .end local p1    # "newConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    throw v2

    .line 1551
    .end local v1    # "oldConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    .restart local p1    # "newConfig":Landroid/system/virtualmachine/VirtualMachineConfig;
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v1
.end method

.method public whitelist stop()V
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1449
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1450
    :try_start_3
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_27

    if-eqz v1, :cond_1f

    .line 1454
    :try_start_7
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine;->mVirtualMachine:Landroid/system/virtualizationservice/IVirtualMachine;

    invoke-interface {v1}, Landroid/system/virtualizationservice/IVirtualMachine;->stop()V

    .line 1455
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->dropVm()V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_f} :catch_19
    .catch Landroid/os/ServiceSpecificException; {:try_start_7 .. :try_end_f} :catch_12
    .catchall {:try_start_7 .. :try_end_f} :catchall_27

    .line 1460
    nop

    .line 1461
    :try_start_10
    monitor-exit v0

    .line 1462
    return-void

    .line 1458
    :catch_12
    move-exception v1

    .line 1459
    .local v1, "e":Landroid/os/ServiceSpecificException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v2, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2

    .line 1456
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catch_19
    move-exception v1

    .line 1457
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2

    .line 1451
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :cond_1f
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "VM is not running"

    invoke-direct {v1, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v1

    .line 1461
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public whitelist toDescriptor()Landroid/system/virtualmachine/VirtualMachineDescriptor;
    .registers 9
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 1676
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1677
    :try_start_3
    invoke-direct {p0}, Landroid/system/virtualmachine/VirtualMachine;->checkStopped()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_3b

    .line 1679
    :try_start_6
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineDescriptor;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine;->mConfigFilePath:Ljava/io/File;

    .line 1680
    const/high16 v3, 0x10000000

    invoke-static {v2, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 1681
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    const/4 v5, 0x0

    if-eqz v4, :cond_1c

    .line 1682
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceIdPath:Ljava/io/File;

    invoke-static {v4, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    goto :goto_1d

    .line 1683
    :cond_1c
    move-object v4, v5

    :goto_1d
    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachine;->mInstanceFilePath:Ljava/io/File;

    .line 1684
    invoke-static {v6, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v6

    .line 1685
    iget-object v7, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    if-eqz v7, :cond_2e

    .line 1686
    iget-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mEncryptedStoreFilePath:Ljava/io/File;

    invoke-static {v5, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v5

    goto :goto_2f

    .line 1687
    :cond_2e
    nop

    :goto_2f
    invoke-direct {v1, v2, v4, v6, v5}, Landroid/system/virtualmachine/VirtualMachineDescriptor;-><init>(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_32} :catch_34
    .catchall {:try_start_6 .. :try_end_32} :catchall_3b

    :try_start_32
    monitor-exit v0

    .line 1679
    return-object v1

    .line 1688
    :catch_34
    move-exception v1

    .line 1689
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    invoke-direct {v2, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    throw v2

    .line 1691
    .end local v1    # "e":Ljava/io/IOException;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachine;
    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 7

    .line 1696
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachine;->getConfig()Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v0

    .line 1697
    .local v0, "config":Landroid/system/virtualmachine/VirtualMachineConfig;
    invoke-virtual {v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->getPayloadConfigPath()Ljava/lang/String;

    move-result-object v1

    .line 1698
    .local v1, "payloadConfigPath":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->getPayloadBinaryName()Ljava/lang/String;

    move-result-object v2

    .line 1700
    .local v2, "payloadBinaryName":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1701
    .local v3, "result":Ljava/lang/StringBuilder;
    const-string v4, "VirtualMachine("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1702
    const-string v5, "name:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1703
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachine;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1704
    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1705
    if-eqz v2, :cond_39

    .line 1706
    const-string v4, "payload:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1708
    :cond_39
    if-eqz v1, :cond_48

    .line 1709
    const-string v4, "config:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1710
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1711
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1713
    :cond_48
    const-string v4, "package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/system/virtualmachine/VirtualMachine;->mPackageName:Ljava/lang/String;

    .line 1714
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1715
    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1716
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method
