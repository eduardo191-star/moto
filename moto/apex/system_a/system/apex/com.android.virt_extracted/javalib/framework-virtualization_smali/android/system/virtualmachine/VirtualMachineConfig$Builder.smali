.class public final Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
.super Ljava/lang/Object;
.source "VirtualMachineConfig.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachineConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist DEFAULT_OS:Ljava/lang/String;

.field private blacklist mApkPath:Ljava/lang/String;

.field private blacklist mConnectVmConsole:Z

.field private blacklist mConsoleInputDevice:Ljava/lang/String;

.field private blacklist mCpuTopology:I

.field private blacklist mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

.field private blacklist mDebugLevel:I

.field private blacklist mEncryptedStorageBytes:J

.field private final blacklist mExtraApks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMemoryBytes:J

.field private blacklist mNetworkSupported:Z

.field private blacklist mOs:Ljava/lang/String;

.field private final blacklist mPackageName:Ljava/lang/String;

.field private blacklist mPayloadBinaryName:Ljava/lang/String;

.field private blacklist mPayloadConfigPath:Ljava/lang/String;

.field private blacklist mProtectedVm:Z

.field private blacklist mProtectedVmSet:Z

.field private blacklist mShouldBoostUclamp:Z

.field private blacklist mShouldUseHugepages:Z

.field private blacklist mVendorDiskImage:Ljava/io/File;

.field private blacklist mVmConsoleInputSupported:Z

.field private blacklist mVmOutputCaptured:Z


# direct methods
.method public constructor whitelist <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 891
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 861
    const-string v0, "microdroid"

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->DEFAULT_OS:Ljava/lang/String;

    .line 865
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mExtraApks:Ljava/util/List;

    .line 869
    const/4 v1, 0x0

    iput v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    .line 873
    iput v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCpuTopology:I

    .line 876
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmOutputCaptured:Z

    .line 877
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmConsoleInputSupported:Z

    .line 878
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConnectVmConsole:Z

    .line 880
    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mOs:Ljava/lang/String;

    .line 882
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldBoostUclamp:Z

    .line 883
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldUseHugepages:Z

    .line 892
    const-string v0, "context must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPackageName:Ljava/lang/String;

    .line 893
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 899
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 861
    const-string v0, "microdroid"

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->DEFAULT_OS:Ljava/lang/String;

    .line 865
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mExtraApks:Ljava/util/List;

    .line 869
    const/4 v1, 0x0

    iput v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    .line 873
    iput v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCpuTopology:I

    .line 876
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmOutputCaptured:Z

    .line 877
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmConsoleInputSupported:Z

    .line 878
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConnectVmConsole:Z

    .line 880
    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mOs:Ljava/lang/String;

    .line 882
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldBoostUclamp:Z

    .line 883
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldUseHugepages:Z

    .line 900
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPackageName:Ljava/lang/String;

    .line 901
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig$Builder-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public blacklist addExtraApk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 1016
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mExtraApks:Ljava/util/List;

    const-string v1, "extra APK package name must not be null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1017
    return-object p0
.end method

.method public whitelist build()Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 29
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 911
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 912
    .local v1, "apkPath":Ljava/lang/String;
    const/4 v2, 0x0

    .line 914
    .local v2, "packageName":Ljava/lang/String;
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mApkPath:Ljava/lang/String;

    if-eqz v3, :cond_b

    .line 915
    iget-object v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mApkPath:Ljava/lang/String;

    goto :goto_11

    .line 916
    :cond_b
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPackageName:Ljava/lang/String;

    if-eqz v3, :cond_e6

    .line 917
    iget-object v2, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPackageName:Ljava/lang/String;

    .line 922
    :goto_11
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    if-eqz v3, :cond_26

    .line 923
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadBinaryName:Ljava/lang/String;

    if-nez v3, :cond_1e

    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadConfigPath:Ljava/lang/String;

    if-nez v3, :cond_1e

    goto :goto_4b

    .line 924
    :cond_1e
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "setCustomImageConfig and (setPayloadBinaryName or setPayloadConfigPath) may not both be called"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 928
    :cond_26
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadBinaryName:Ljava/lang/String;

    if-nez v3, :cond_47

    .line 929
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadConfigPath:Ljava/lang/String;

    if-eqz v3, :cond_3f

    .line 932
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mExtraApks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_37

    goto :goto_4b

    .line 933
    :cond_37
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "setPayloadConfigPath and addExtraApk may not both be called"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 930
    :cond_3f
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "setPayloadBinaryName must be called"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 937
    :cond_47
    iget-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadConfigPath:Ljava/lang/String;

    if-nez v3, :cond_de

    .line 943
    :goto_4b
    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mProtectedVmSet:Z

    if-eqz v3, :cond_d6

    .line 947
    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmOutputCaptured:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_61

    iget v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    if-ne v3, v4, :cond_59

    goto :goto_61

    .line 948
    :cond_59
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "debug level must be FULL to capture output"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 951
    :cond_61
    :goto_61
    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmConsoleInputSupported:Z

    if-eqz v3, :cond_72

    iget v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    if-ne v3, v4, :cond_6a

    goto :goto_72

    .line 952
    :cond_6a
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "debug level must be FULL to use console input"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 955
    :cond_72
    :goto_72
    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConnectVmConsole:Z

    if-eqz v3, :cond_83

    iget v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    if-ne v3, v4, :cond_7b

    goto :goto_83

    .line 956
    :cond_7b
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "debug level must be FULL to connect to the console"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 960
    :cond_83
    :goto_83
    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mNetworkSupported:Z

    if-eqz v3, :cond_94

    iget-boolean v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mProtectedVm:Z

    if-nez v3, :cond_8c

    goto :goto_94

    .line 961
    :cond_8c
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "network is not supported on pVM"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 964
    :cond_94
    :goto_94
    new-instance v27, Landroid/system/virtualmachine/VirtualMachineConfig;

    move-object/from16 v3, v27

    iget-object v6, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mExtraApks:Ljava/util/List;

    iget-object v7, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadConfigPath:Ljava/lang/String;

    iget-object v8, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadBinaryName:Ljava/lang/String;

    iget-object v9, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    iget v10, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    iget-boolean v11, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mProtectedVm:Z

    iget-wide v12, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mMemoryBytes:J

    iget v14, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCpuTopology:I

    iget-object v15, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConsoleInputDevice:Ljava/lang/String;

    iget-wide v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mEncryptedStorageBytes:J

    move-wide/from16 v16, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmOutputCaptured:Z

    move/from16 v18, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmConsoleInputSupported:Z

    move/from16 v19, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConnectVmConsole:Z

    move/from16 v20, v4

    iget-object v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVendorDiskImage:Ljava/io/File;

    move-object/from16 v21, v4

    iget-object v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mOs:Ljava/lang/String;

    move-object/from16 v22, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mNetworkSupported:Z

    move/from16 v23, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldBoostUclamp:Z

    move/from16 v24, v4

    iget-boolean v4, v0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldUseHugepages:Z

    move/from16 v25, v4

    const/16 v26, 0x0

    move-object v4, v2

    move-object v5, v1

    invoke-direct/range {v3 .. v26}, Landroid/system/virtualmachine/VirtualMachineConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;IZJILjava/lang/String;JZZZLjava/io/File;Ljava/lang/String;ZZZLandroid/system/virtualmachine/VirtualMachineConfig-IA;)V

    return-object v27

    .line 944
    :cond_d6
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "setProtectedVm must be called explicitly"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 938
    :cond_de
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "setPayloadBinaryName and setPayloadConfigPath may not both be called"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 920
    :cond_e6
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "apkPath or packageName must be specified"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public whitelist setApkPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 4
    .param p1, "apkPath"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 997
    const-string v0, "apkPath must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 998
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1001
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mApkPath:Ljava/lang/String;

    .line 1002
    return-object p0

    .line 999
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "APK path must be an absolute path"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setConnectVmConsole(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 1255
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConnectVmConsole:Z

    .line 1256
    return-object p0
.end method

.method public blacklist setConsoleInputDevice(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "consoleInputDevice"    # Ljava/lang/String;

    .line 1168
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mConsoleInputDevice:Ljava/lang/String;

    .line 1169
    return-object p0
.end method

.method public whitelist setCpuTopology(I)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 5
    .param p1, "cpuTopology"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1154
    if-eqz p1, :cond_1f

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    goto :goto_1f

    .line 1155
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid cpuTopology: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1157
    :cond_1f
    :goto_1f
    iput p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCpuTopology:I

    .line 1158
    return-object p0
.end method

.method public blacklist setCustomImageConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "customImageConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    .line 1045
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    .line 1046
    return-object p0
.end method

.method public whitelist setDebugLevel(I)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 5
    .param p1, "debugLevel"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1086
    if-eqz p1, :cond_1f

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    goto :goto_1f

    .line 1087
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid debugLevel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1089
    :cond_1f
    :goto_1f
    iput p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mDebugLevel:I

    .line 1090
    return-object p0
.end method

.method public whitelist setEncryptedStorageBytes(J)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 5
    .param p1, "encryptedStorageBytes"    # J
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1191
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_9

    .line 1194
    iput-wide p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mEncryptedStorageBytes:J

    .line 1195
    return-object p0

    .line 1192
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Encrypted Storage size must be positive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setMemoryBytes(J)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 5
    .param p1, "memoryBytes"    # J
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1135
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_9

    .line 1138
    iput-wide p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mMemoryBytes:J

    .line 1139
    return-object p0

    .line 1136
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Memory size must be positive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setNetworkSupported(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "networkSupported"    # Z

    .line 1303
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mNetworkSupported:Z

    .line 1304
    return-object p0
.end method

.method public blacklist setOs(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 3
    .param p1, "os"    # Ljava/lang/String;

    .line 1286
    const-string v0, "os must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mOs:Ljava/lang/String;

    .line 1287
    return-object p0
.end method

.method public whitelist setPayloadBinaryName(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 5
    .param p1, "payloadBinaryName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1061
    const-string v0, "payloadBinaryName must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1062
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 1066
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadBinaryName:Ljava/lang/String;

    .line 1067
    return-object p0

    .line 1063
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid binary file name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPayloadConfigPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 3
    .param p1, "payloadConfigPath"    # Ljava/lang/String;

    .line 1031
    nop

    .line 1032
    const-string v0, "payloadConfigPath must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mPayloadConfigPath:Ljava/lang/String;

    .line 1033
    return-object p0
.end method

.method public whitelist setProtectedVm(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 4
    .param p1, "protectedVm"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1110
    const/4 v0, 0x0

    .line 1116
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1110
    if-eqz p1, :cond_20

    .line 1111
    invoke-static {}, Lcom/android/system/virtualmachine/sysprop/HypervisorProperties;->hypervisor_protected_vm_supported()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_30

    .line 1112
    :cond_18
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Protected VMs are not supported on this device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1116
    :cond_20
    invoke-static {}, Lcom/android/system/virtualmachine/sysprop/HypervisorProperties;->hypervisor_vm_supported()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1121
    :goto_30
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mProtectedVm:Z

    .line 1122
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mProtectedVmSet:Z

    .line 1123
    return-object p0

    .line 1117
    :cond_36
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Non-protected VMs are not supported on this device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setShouldBoostUclamp(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "shouldBoostUclamp"    # Z

    .line 1309
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldBoostUclamp:Z

    .line 1310
    return-object p0
.end method

.method public blacklist setShouldUseHugepages(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "shouldUseHugepages"    # Z

    .line 1315
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mShouldUseHugepages:Z

    .line 1316
    return-object p0
.end method

.method public blacklist setVendorDiskImage(Ljava/io/File;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 3
    .param p1, "vendorDiskImage"    # Ljava/io/File;

    .line 1269
    nop

    .line 1270
    const-string v0, "vendor disk image must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVendorDiskImage:Ljava/io/File;

    .line 1271
    return-object p0
.end method

.method public blacklist setVmConsoleInputSupported(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 1238
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmConsoleInputSupported:Z

    .line 1239
    return-object p0
.end method

.method public whitelist setVmOutputCaptured(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .registers 2
    .param p1, "captured"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1220
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->mVmOutputCaptured:Z

    .line 1221
    return-object p0
.end method
