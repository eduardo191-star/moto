.class public final Landroid/system/virtualmachine/VirtualMachineConfig;
.super Ljava/lang/Object;
.source "VirtualMachineConfig.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualmachine/VirtualMachineConfig$Builder;,
        Landroid/system/virtualmachine/VirtualMachineConfig$OsName;,
        Landroid/system/virtualmachine/VirtualMachineConfig$CpuTopology;,
        Landroid/system/virtualmachine/VirtualMachineConfig$DebugLevel;
    }
.end annotation


# static fields
.field public static final whitelist CPU_TOPOLOGY_MATCH_HOST:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CPU_TOPOLOGY_ONE_CPU:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DEBUG_LEVEL_FULL:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DEBUG_LEVEL_NONE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static blacklist EMPTY_STRING_ARRAY:[Ljava/lang/String; = null

.field private static final blacklist KEY_APKPATH:Ljava/lang/String; = "apkPath"

.field private static final blacklist KEY_CONNECT_VM_CONSOLE:Ljava/lang/String; = "connectVmConsole"

.field private static final blacklist KEY_CONSOLE_INPUT_DEVICE:Ljava/lang/String; = "consoleInputDevice"

.field private static final blacklist KEY_CPU_TOPOLOGY:Ljava/lang/String; = "cpuTopology"

.field private static final blacklist KEY_CUSTOMIMAGECONFIG:Ljava/lang/String; = "customImageConfig"

.field private static final blacklist KEY_DEBUGLEVEL:Ljava/lang/String; = "debugLevel"

.field private static final blacklist KEY_ENCRYPTED_STORAGE_BYTES:Ljava/lang/String; = "encryptedStorageBytes"

.field private static final blacklist KEY_EXTRA_APKS:Ljava/lang/String; = "extraApks"

.field private static final blacklist KEY_MEMORY_BYTES:Ljava/lang/String; = "memoryBytes"

.field private static final blacklist KEY_NETWORK_SUPPORTED:Ljava/lang/String; = "networkSupported"

.field private static final blacklist KEY_OS:Ljava/lang/String; = "os"

.field private static final blacklist KEY_PACKAGENAME:Ljava/lang/String; = "packageName"

.field private static final blacklist KEY_PAYLOADBINARYNAME:Ljava/lang/String; = "payloadBinaryPath"

.field private static final blacklist KEY_PAYLOADCONFIGPATH:Ljava/lang/String; = "payloadConfigPath"

.field private static final blacklist KEY_PROTECTED_VM:Ljava/lang/String; = "protectedVm"

.field private static final blacklist KEY_SHOULD_BOOST_UCLAMP:Ljava/lang/String; = "shouldBoostUclamp"

.field private static final blacklist KEY_SHOULD_USE_HUGEPAGES:Ljava/lang/String; = "shouldUseHugepages"

.field private static final blacklist KEY_VENDOR_DISK_IMAGE_PATH:Ljava/lang/String; = "vendorDiskImagePath"

.field private static final blacklist KEY_VERSION:Ljava/lang/String; = "version"

.field private static final blacklist KEY_VM_CONSOLE_INPUT_SUPPORTED:Ljava/lang/String; = "vmConsoleInputSupported"

.field private static final blacklist KEY_VM_OUTPUT_CAPTURED:Ljava/lang/String; = "vmOutputCaptured"

.field public static final blacklist MICRODROID:Ljava/lang/String; = "microdroid"

.field private static final blacklist TAG:Ljava/lang/String; = "VirtualMachineConfig"

.field private static final blacklist U_BOOT_PREBUILT_PATH:Ljava/lang/String; = "/apex/com.android.virt/etc/u-boot.bin"

.field private static final blacklist VERSION:I = 0x9


# instance fields
.field private final blacklist mApkPath:Ljava/lang/String;

.field private final blacklist mConnectVmConsole:Z

.field private final blacklist mConsoleInputDevice:Ljava/lang/String;

.field private final blacklist mCpuTopology:I

.field private final blacklist mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

.field private final blacklist mDebugLevel:I

.field private final blacklist mEncryptedStorageBytes:J

.field private final blacklist mExtraApks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mMemoryBytes:J

.field private final blacklist mNetworkSupported:Z

.field private final blacklist mOs:Ljava/lang/String;

.field private final blacklist mPackageName:Ljava/lang/String;

.field private final blacklist mPayloadBinaryName:Ljava/lang/String;

.field private final blacklist mPayloadConfigPath:Ljava/lang/String;

.field private final blacklist mProtectedVm:Z

.field private final blacklist mShouldBoostUclamp:Z

.field private final blacklist mShouldUseHugepages:Z

.field private final blacklist mVendorDiskImage:Ljava/io/File;

.field private final blacklist mVmConsoleInputSupported:Z

.field private final blacklist mVmOutputCaptured:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$3_58sqxSk-2JJhmQ8-cu_a6oMk8(Landroid/system/virtualmachine/VirtualMachineConfig;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 2

    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->lambda$toVsRawConfig$1(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$dDURXP83uYIGYK3EDa9MGIKOZ-A(Landroid/system/virtualmachine/VirtualMachineConfig;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 2

    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->lambda$toVsRawConfig$2(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 80
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Landroid/system/virtualmachine/VirtualMachineConfig;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;IZJILjava/lang/String;JZZZLjava/io/File;Ljava/lang/String;ZZZ)V
    .registers 39
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "apkPath"    # Ljava/lang/String;
    .param p4, "payloadConfigPath"    # Ljava/lang/String;
    .param p5, "payloadBinaryName"    # Ljava/lang/String;
    .param p6, "customImageConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
    .param p7, "debugLevel"    # I
    .param p8, "protectedVm"    # Z
    .param p9, "memoryBytes"    # J
    .param p11, "cpuTopology"    # I
    .param p12, "consoleInputDevice"    # Ljava/lang/String;
    .param p13, "encryptedStorageBytes"    # J
    .param p15, "vmOutputCaptured"    # Z
    .param p16, "vmConsoleInputSupported"    # Z
    .param p17, "connectVmConsole"    # Z
    .param p18, "vendorDiskImage"    # Ljava/io/File;
    .param p19, "os"    # Ljava/lang/String;
    .param p20, "networkSupported"    # Z
    .param p21, "shouldBoostUclamp"    # Z
    .param p22, "shouldUseHugepages"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;",
            "IZJI",
            "Ljava/lang/String;",
            "JZZZ",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "ZZZ)V"
        }
    .end annotation

    .line 258
    .local p3, "extraApks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 260
    move-object/from16 v1, p1

    iput-object v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    .line 261
    move-object/from16 v2, p2

    iput-object v2, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    .line 262
    nop

    .line 263
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 264
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    move-object/from16 v4, p3

    goto :goto_2e

    .line 265
    :cond_1b
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    .line 266
    move-object/from16 v4, p3

    invoke-interface {v4, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 265
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    :goto_2e
    iput-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    .line 267
    move-object/from16 v3, p4

    iput-object v3, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    .line 268
    move-object/from16 v5, p5

    iput-object v5, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    .line 269
    move-object/from16 v6, p6

    iput-object v6, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    .line 270
    move/from16 v7, p7

    iput v7, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    .line 271
    move/from16 v8, p8

    iput-boolean v8, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    .line 272
    move-wide/from16 v9, p9

    iput-wide v9, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    .line 273
    move/from16 v11, p11

    iput v11, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCpuTopology:I

    .line 274
    move-object/from16 v12, p12

    iput-object v12, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    .line 275
    move-wide/from16 v13, p13

    iput-wide v13, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    .line 276
    move/from16 v15, p15

    iput-boolean v15, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmOutputCaptured:Z

    .line 277
    move/from16 v1, p16

    iput-boolean v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmConsoleInputSupported:Z

    .line 278
    move/from16 v1, p17

    iput-boolean v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConnectVmConsole:Z

    .line 279
    move-object/from16 v1, p18

    iput-object v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    .line 280
    move-object/from16 v1, p19

    iput-object v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    .line 281
    move/from16 v1, p20

    iput-boolean v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    .line 282
    move/from16 v1, p21

    iput-boolean v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldBoostUclamp:Z

    .line 283
    move/from16 v1, p22

    iput-boolean v1, v0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldUseHugepages:Z

    .line 284
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;IZJILjava/lang/String;JZZZLjava/io/File;Ljava/lang/String;ZZZLandroid/system/virtualmachine/VirtualMachineConfig-IA;)V
    .registers 24

    invoke-direct/range {p0 .. p22}, Landroid/system/virtualmachine/VirtualMachineConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;IZJILjava/lang/String;JZZZLjava/io/File;Ljava/lang/String;ZZZ)V

    return-void
.end method

.method private blacklist bytesToMebiBytes(J)I
    .registers 9
    .param p1, "mMemoryBytes"    # J

    .line 845
    const-wide/32 v0, 0x100000

    .line 848
    .local v0, "oneMebi":J
    const-wide/32 v2, 0x7ffffffe

    mul-long/2addr v2, v0

    cmp-long v2, p1, v2

    if-lez v2, :cond_f

    .line 849
    const v2, 0x7fffffff

    return v2

    .line 851
    :cond_f
    add-long v2, p1, v0

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    div-long/2addr v2, v0

    long-to-int v2, v2

    return v2
.end method

.method private blacklist findPayloadApk(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .registers 16
    .param p1, "packageManager"    # Landroid/content/pm/PackageManager;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 808
    const-string v0, "VirtualMachineConfig"

    :try_start_2
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    .line 810
    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v2

    .line 809
    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_e} :catch_aa

    .line 813
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 815
    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 816
    .local v2, "splitApkPaths":[Ljava/lang/String;
    sget-object v3, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    .line 820
    .local v3, "abis":[Ljava/lang/String;
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    if-eqz v4, :cond_a7

    if-eqz v2, :cond_a7

    array-length v4, v3

    if-eqz v4, :cond_a7

    .line 821
    array-length v4, v3

    new-array v4, v4, [Ljava/lang/String;

    .line 822
    .local v4, "libraryNames":[Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_20
    array-length v6, v3

    if-ge v5, v6, :cond_49

    .line 823
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "lib/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v3, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 822
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 826
    .end local v5    # "i":I
    :cond_49
    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_4c
    if-ge v7, v5, :cond_a7

    aget-object v8, v2, v7

    .line 827
    .local v8, "path":Ljava/lang/String;
    :try_start_50
    new-instance v9, Ljava/util/zip/ZipFile;

    invoke-direct {v9, v8}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_55} :catch_8d

    .line 828
    .local v9, "zip":Ljava/util/zip/ZipFile;
    :try_start_55
    array-length v10, v4

    move v11, v6

    :goto_57
    if-ge v11, v10, :cond_7f

    aget-object v12, v4, v11

    .line 829
    .local v12, "name":Ljava/lang/String;
    invoke-virtual {v9, v12}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v13

    if-eqz v13, :cond_7c

    .line 830
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Found payload in "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_55 .. :try_end_77} :catchall_83

    .line 831
    nop

    .line 834
    :try_start_78
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V

    .line 831
    return-object v8

    .line 828
    .end local v12    # "name":Ljava/lang/String;
    :cond_7c
    add-int/lit8 v11, v11, 0x1

    goto :goto_57

    .line 834
    :cond_7f
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_82} :catch_8d

    .line 836
    .end local v9    # "zip":Ljava/util/zip/ZipFile;
    goto :goto_a4

    .line 827
    .restart local v9    # "zip":Ljava/util/zip/ZipFile;
    :catchall_83
    move-exception v10

    :try_start_84
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_8c

    :catchall_88
    move-exception v11

    :try_start_89
    invoke-virtual {v10, v11}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "splitApkPaths":[Ljava/lang/String;
    .end local v3    # "abis":[Ljava/lang/String;
    .end local v4    # "libraryNames":[Ljava/lang/String;
    .end local v8    # "path":Ljava/lang/String;
    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachineConfig;
    .end local p1    # "packageManager":Landroid/content/pm/PackageManager;
    :goto_8c
    throw v10
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_89 .. :try_end_8d} :catch_8d

    .line 834
    .end local v9    # "zip":Ljava/util/zip/ZipFile;
    .restart local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v2    # "splitApkPaths":[Ljava/lang/String;
    .restart local v3    # "abis":[Ljava/lang/String;
    .restart local v4    # "libraryNames":[Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachineConfig;
    .restart local p1    # "packageManager":Landroid/content/pm/PackageManager;
    :catch_8d
    move-exception v9

    .line 835
    .local v9, "e":Ljava/io/IOException;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Failed to scan split APK: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 826
    .end local v8    # "path":Ljava/lang/String;
    .end local v9    # "e":Ljava/io/IOException;
    :goto_a4
    add-int/lit8 v7, v7, 0x1

    goto :goto_4c

    .line 841
    .end local v4    # "libraryNames":[Ljava/lang/String;
    :cond_a7
    iget-object v0, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    return-object v0

    .line 811
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "splitApkPaths":[Ljava/lang/String;
    .end local v3    # "abis":[Ljava/lang/String;
    :catch_aa
    move-exception v0

    .line 812
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "Package not found"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static blacklist from(Landroid/os/ParcelFileDescriptor;)Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 4
    .param p0, "fd"    # Landroid/os/ParcelFileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 300
    :try_start_0
    new-instance v0, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v0, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_17

    .line 301
    .local v0, "input":Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;
    :try_start_5
    invoke-static {v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->fromInputStream(Ljava/io/InputStream;)Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 302
    :try_start_9
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_17

    .line 301
    return-object v1

    .line 300
    :catchall_d
    move-exception v1

    :try_start_e
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v2

    :try_start_13
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "fd":Landroid/os/ParcelFileDescriptor;
    :goto_16
    throw v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_17

    .line 302
    .end local v0    # "input":Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;
    .restart local p0    # "fd":Landroid/os/ParcelFileDescriptor;
    :catch_17
    move-exception v0

    .line 303
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "failed to read VM config from file descriptor"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static blacklist from(Ljava/io/File;)Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 4
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 289
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_17

    .line 290
    .local v0, "input":Ljava/io/FileInputStream;
    :try_start_5
    invoke-static {v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->fromInputStream(Ljava/io/InputStream;)Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 291
    :try_start_9
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_17

    .line 290
    return-object v1

    .line 289
    :catchall_d
    move-exception v1

    :try_start_e
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v2

    :try_start_13
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "file":Ljava/io/File;
    :goto_16
    throw v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_17

    .line 291
    .end local v0    # "input":Ljava/io/FileInputStream;
    .restart local p0    # "file":Ljava/io/File;
    :catch_17
    move-exception v0

    .line 292
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "Failed to read VM config from file"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist fromInputStream(Ljava/io/InputStream;)Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 5
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 311
    invoke-static {p0}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 313
    .local v0, "b":Landroid/os/PersistableBundle;
    :try_start_4
    invoke-static {v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->fromPersistableBundle(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_8} :catch_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_8} :catch_9
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_8} :catch_9

    return-object v1

    .line 314
    :catch_9
    move-exception v1

    .line 315
    .local v1, "e":Ljava/lang/RuntimeException;
    new-instance v2, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v3, "Persisted VM config is invalid"

    invoke-direct {v2, v3, v1}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static blacklist fromPersistableBundle(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineConfig;
    .registers 20
    .param p0, "b"    # Landroid/os/PersistableBundle;

    .line 321
    move-object/from16 v0, p0

    const-string v1, "version"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 322
    .local v1, "version":I
    const/16 v2, 0x9

    if-gt v1, v2, :cond_121

    .line 327
    const-string v2, "packageName"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 328
    .local v2, "packageName":Ljava/lang/String;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;-><init>(Ljava/lang/String;Landroid/system/virtualmachine/VirtualMachineConfig$Builder-IA;)V

    .line 330
    .local v3, "builder":Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    const-string v4, "apkPath"

    invoke-virtual {v0, v4}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 331
    .local v4, "apkPath":Ljava/lang/String;
    if-eqz v4, :cond_23

    .line 332
    invoke-virtual {v3, v4}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setApkPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 335
    :cond_23
    const-string v5, "payloadConfigPath"

    invoke-virtual {v0, v5}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 336
    .local v5, "payloadConfigPath":Ljava/lang/String;
    const-string v6, "payloadBinaryPath"

    invoke-virtual {v0, v6}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 337
    .local v6, "payloadBinaryName":Ljava/lang/String;
    const-string v7, "customImageConfig"

    invoke-virtual {v0, v7}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v7

    .line 338
    .local v7, "customImageConfigBundle":Landroid/os/PersistableBundle;
    if-eqz v7, :cond_40

    .line 339
    nop

    .line 340
    invoke-static {v7}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->from(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v8

    .line 339
    invoke-virtual {v3, v8}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setCustomImageConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    goto :goto_49

    .line 341
    :cond_40
    if-eqz v5, :cond_46

    .line 342
    invoke-virtual {v3, v5}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setPayloadConfigPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    goto :goto_49

    .line 344
    :cond_46
    invoke-virtual {v3, v6}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setPayloadBinaryName(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 347
    :goto_49
    const-string v8, "debugLevel"

    invoke-virtual {v0, v8}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 348
    .local v8, "debugLevel":I
    if-eqz v8, :cond_6e

    const/4 v9, 0x1

    if-ne v8, v9, :cond_55

    goto :goto_6e

    .line 349
    :cond_55
    new-instance v9, Ljava/lang/IllegalArgumentException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Invalid debugLevel: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 351
    :cond_6e
    :goto_6e
    invoke-virtual {v3, v8}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setDebugLevel(I)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 352
    const-string v9, "protectedVm"

    invoke-virtual {v0, v9}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v3, v9}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setProtectedVm(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 353
    const-string v9, "memoryBytes"

    invoke-virtual {v0, v9}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 354
    .local v9, "memoryBytes":J
    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-eqz v13, :cond_89

    .line 355
    invoke-virtual {v3, v9, v10}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setMemoryBytes(J)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 357
    :cond_89
    const-string v13, "cpuTopology"

    invoke-virtual {v0, v13}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setCpuTopology(I)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 358
    const-string v13, "consoleInputDevice"

    invoke-virtual {v0, v13}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 359
    .local v13, "consoleInputDevice":Ljava/lang/String;
    if-eqz v13, :cond_9d

    .line 360
    invoke-virtual {v3, v13}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setConsoleInputDevice(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 362
    :cond_9d
    const-string v14, "encryptedStorageBytes"

    invoke-virtual {v0, v14}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    .line 363
    .local v14, "encryptedStorageBytes":J
    cmp-long v11, v14, v11

    if-eqz v11, :cond_aa

    .line 364
    invoke-virtual {v3, v14, v15}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setEncryptedStorageBytes(J)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 366
    :cond_aa
    const-string v11, "vmOutputCaptured"

    invoke-virtual {v0, v11}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-virtual {v3, v11}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setVmOutputCaptured(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 367
    const-string v11, "vmConsoleInputSupported"

    invoke-virtual {v0, v11}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-virtual {v3, v11}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setVmConsoleInputSupported(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 368
    const-string v11, "connectVmConsole"

    invoke-virtual {v0, v11}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-virtual {v3, v11}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setConnectVmConsole(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 370
    const-string v11, "vendorDiskImagePath"

    invoke-virtual {v0, v11}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 371
    .local v11, "vendorDiskImagePath":Ljava/lang/String;
    if-eqz v11, :cond_d5

    .line 372
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setVendorDiskImage(Ljava/io/File;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 375
    :cond_d5
    const-string v12, "os"

    invoke-virtual {v0, v12}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setOs(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 377
    const-string v12, "extraApks"

    invoke-virtual {v0, v12}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 378
    .local v12, "extraApks":[Ljava/lang/String;
    if-eqz v12, :cond_fd

    .line 379
    move-object/from16 v16, v2

    .end local v2    # "packageName":Ljava/lang/String;
    .local v16, "packageName":Ljava/lang/String;
    array-length v2, v12

    const/16 v17, 0x0

    move-object/from16 v18, v4

    move/from16 v4, v17

    .end local v4    # "apkPath":Ljava/lang/String;
    .local v18, "apkPath":Ljava/lang/String;
    :goto_ef
    if-ge v4, v2, :cond_101

    move/from16 v17, v2

    aget-object v2, v12, v4

    .line 380
    .local v2, "extraApk":Ljava/lang/String;
    invoke-virtual {v3, v2}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->addExtraApk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 379
    .end local v2    # "extraApk":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v17

    goto :goto_ef

    .line 378
    .end local v16    # "packageName":Ljava/lang/String;
    .end local v18    # "apkPath":Ljava/lang/String;
    .local v2, "packageName":Ljava/lang/String;
    .restart local v4    # "apkPath":Ljava/lang/String;
    :cond_fd
    move-object/from16 v16, v2

    move-object/from16 v18, v4

    .line 384
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v4    # "apkPath":Ljava/lang/String;
    .restart local v16    # "packageName":Ljava/lang/String;
    .restart local v18    # "apkPath":Ljava/lang/String;
    :cond_101
    const-string v2, "networkSupported"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setNetworkSupported(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 385
    const-string v2, "shouldBoostUclamp"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setShouldBoostUclamp(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 386
    const-string v2, "shouldUseHugepages"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->setShouldUseHugepages(Z)Landroid/system/virtualmachine/VirtualMachineConfig$Builder;

    .line 387
    invoke-virtual {v3}, Landroid/system/virtualmachine/VirtualMachineConfig$Builder;->build()Landroid/system/virtualmachine/VirtualMachineConfig;

    move-result-object v2

    return-object v2

    .line 323
    .end local v3    # "builder":Landroid/system/virtualmachine/VirtualMachineConfig$Builder;
    .end local v5    # "payloadConfigPath":Ljava/lang/String;
    .end local v6    # "payloadBinaryName":Ljava/lang/String;
    .end local v7    # "customImageConfigBundle":Landroid/os/PersistableBundle;
    .end local v8    # "debugLevel":I
    .end local v9    # "memoryBytes":J
    .end local v11    # "vendorDiskImagePath":Ljava/lang/String;
    .end local v12    # "extraApks":[Ljava/lang/String;
    .end local v13    # "consoleInputDevice":Ljava/lang/String;
    .end local v14    # "encryptedStorageBytes":J
    .end local v16    # "packageName":Ljava/lang/String;
    .end local v18    # "apkPath":Ljava/lang/String;
    :cond_121
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Version "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " too high; current is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method static synthetic blacklist lambda$toVsRawConfig$0(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 3
    .param p0, "path"    # Ljava/lang/String;

    .line 675
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    .line 677
    :catch_c
    move-exception v0

    .line 678
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private synthetic blacklist lambda$toVsRawConfig$1(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    .line 685
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-direct {p0, v0, v1}, Landroid/system/virtualmachine/VirtualMachineConfig;->openOrNull(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method private synthetic blacklist lambda$toVsRawConfig$2(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    .line 689
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-direct {p0, v0, v1}, Landroid/system/virtualmachine/VirtualMachineConfig;->openOrNull(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$toVsRawConfig$3([Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "params"    # [Ljava/lang/String;

    .line 698
    const-string v0, " "

    invoke-static {v0, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$toVsRawConfig$4([Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Ljava/lang/Integer;
    .registers 2
    .param p0, "arr"    # [Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    .line 703
    array-length v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$toVsRawConfig$5(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;)Landroid/system/virtualizationservice/DisplayConfig;
    .registers 2
    .param p0, "dc"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 718
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;->toParcelable()Landroid/system/virtualizationservice/DisplayConfig;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$toVsRawConfig$6(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)Landroid/system/virtualizationservice/GpuConfig;
    .registers 2
    .param p0, "dc"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 722
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;->toParcelable()Landroid/system/virtualizationservice/GpuConfig;

    move-result-object v0

    return-object v0
.end method

.method private blacklist openOrNull(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;
    .registers 6
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mode"    # I

    .line 657
    :try_start_0
    invoke-static {p1, p2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 658
    :catch_5
    move-exception v0

    .line 659
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v1, "VirtualMachineConfig"

    const-string v2, "cannot open"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 660
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist serializeOutputStream(Ljava/io/OutputStream;)V
    .registers 9
    .param p1, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 402
    .local v0, "b":Landroid/os/PersistableBundle;
    const-string v1, "version"

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 403
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    if-eqz v1, :cond_17

    .line 404
    const-string v1, "packageName"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    :cond_17
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    if-eqz v1, :cond_22

    .line 407
    const-string v1, "apkPath"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    :cond_22
    const-string v1, "payloadConfigPath"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    const-string v1, "payloadBinaryPath"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    if-eqz v1, :cond_3f

    .line 412
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->toPersistableBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    const-string v2, "customImageConfig"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 414
    :cond_3f
    const-string v1, "debugLevel"

    iget v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 415
    const-string v1, "protectedVm"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 416
    const-string v1, "cpuTopology"

    iget v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCpuTopology:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 417
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    if-eqz v1, :cond_5f

    .line 418
    const-string v1, "consoleInputDevice"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    :cond_5f
    iget-wide v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_6e

    .line 421
    const-string v1, "memoryBytes"

    iget-wide v5, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    invoke-virtual {v0, v1, v5, v6}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 423
    :cond_6e
    iget-wide v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_7b

    .line 424
    const-string v1, "encryptedStorageBytes"

    iget-wide v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 426
    :cond_7b
    const-string v1, "vmOutputCaptured"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmOutputCaptured:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 427
    const-string v1, "vmConsoleInputSupported"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmConsoleInputSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 428
    const-string v1, "connectVmConsole"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConnectVmConsole:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 429
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    if-eqz v1, :cond_9f

    .line 430
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "vendorDiskImagePath"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    :cond_9f
    const-string v1, "os"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_be

    .line 434
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 435
    .local v1, "extraApks":[Ljava/lang/String;
    const-string v2, "extraApks"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 437
    .end local v1    # "extraApks":[Ljava/lang/String;
    :cond_be
    const-string v1, "networkSupported"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 438
    const-string v1, "shouldBoostUclamp"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldBoostUclamp:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 439
    const-string v1, "shouldUseHugepages"

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldUseHugepages:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 440
    invoke-virtual {v0, p1}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    .line 441
    return-void
.end method


# virtual methods
.method public whitelist getApkPath()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 452
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getCpuTopology()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 543
    iget v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCpuTopology:I

    return v0
.end method

.method public blacklist getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
    .registers 2

    .line 487
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCustomImageConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    return-object v0
.end method

.method public whitelist getDebugLevel()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 510
    iget v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    return v0
.end method

.method public whitelist getEncryptedStorageBytes()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 565
    iget-wide v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    return-wide v0
.end method

.method public blacklist getExtraApks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 465
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getMemoryBytes()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 532
    iget-wide v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    return-wide v0
.end method

.method public blacklist getOs()Ljava/lang/String;
    .registers 2

    .line 612
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getPayloadBinaryName()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 499
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPayloadConfigPath()Ljava/lang/String;
    .registers 2

    .line 477
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist isCompatibleWith(Landroid/system/virtualmachine/VirtualMachineConfig;)Z
    .registers 8
    .param p1, "other"    # Landroid/system/virtualmachine/VirtualMachineConfig;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 637
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 638
    return v0

    .line 640
    :cond_4
    iget v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    iget v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_74

    iget-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    iget-boolean v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    if-ne v1, v2, :cond_74

    iget-wide v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    iget-wide v4, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_74

    iget-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmOutputCaptured:Z

    iget-boolean v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmOutputCaptured:Z

    if-ne v1, v2, :cond_74

    iget-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmConsoleInputSupported:Z

    iget-boolean v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmConsoleInputSupported:Z

    if-ne v1, v2, :cond_74

    iget-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConnectVmConsole:Z

    iget-boolean v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mConnectVmConsole:Z

    if-ne v1, v2, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    if-ne v1, v2, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    if-nez v1, :cond_37

    move v1, v0

    goto :goto_38

    :cond_37
    move v1, v3

    :goto_38
    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    if-nez v2, :cond_3e

    move v2, v0

    goto :goto_3f

    :cond_3e
    move v2, v3

    :goto_3f
    if-ne v1, v2, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    .line 648
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    .line 649
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mPackageName:Ljava/lang/String;

    .line 650
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    .line 651
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    iget-object v2, p1, Landroid/system/virtualmachine/VirtualMachineConfig;->mExtraApks:Ljava/util/List;

    .line 652
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    goto :goto_75

    :cond_74
    move v0, v3

    .line 640
    :goto_75
    return v0
.end method

.method public blacklist isConnectVmConsole()Z
    .registers 2

    .line 598
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConnectVmConsole:Z

    return v0
.end method

.method public whitelist isEncryptedStorageEnabled()Z
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 553
    iget-wide v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mEncryptedStorageBytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isNetworkSupported()Z
    .registers 2

    .line 622
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    return v0
.end method

.method public whitelist isProtectedVm()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 520
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    return v0
.end method

.method public blacklist isVmConsoleInputSupported()Z
    .registers 2

    .line 588
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmConsoleInputSupported:Z

    return v0
.end method

.method public whitelist isVmOutputCaptured()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 577
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVmOutputCaptured:Z

    return v0
.end method

.method blacklist serialize(Ljava/io/File;)V
    .registers 5
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 392
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_17

    .line 393
    .local v0, "output":Ljava/io/FileOutputStream;
    :try_start_5
    invoke-direct {p0, v0}, Landroid/system/virtualmachine/VirtualMachineConfig;->serializeOutputStream(Ljava/io/OutputStream;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_d

    .line 394
    :try_start_8
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_17

    .line 396
    .end local v0    # "output":Ljava/io/FileOutputStream;
    nop

    .line 397
    return-void

    .line 392
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    :catchall_d
    move-exception v1

    :try_start_e
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v2

    :try_start_13
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/system/virtualmachine/VirtualMachineConfig;
    .end local p1    # "file":Ljava/io/File;
    :goto_16
    throw v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_17

    .line 394
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .restart local p0    # "this":Landroid/system/virtualmachine/VirtualMachineConfig;
    .restart local p1    # "file":Ljava/io/File;
    :catch_17
    move-exception v0

    .line 395
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v2, "failed to write VM config"

    invoke-direct {v1, v2, v0}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method blacklist toVsConfig(Landroid/content/pm/PackageManager;)Landroid/system/virtualizationservice/VirtualMachineAppConfig;
    .registers 10
    .param p1, "packageManager"    # Landroid/content/pm/PackageManager;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/virtualmachine/VirtualMachineException;
        }
    .end annotation

    .line 743
    new-instance v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;

    invoke-direct {v0}, Landroid/system/virtualizationservice/VirtualMachineAppConfig;-><init>()V

    .line 745
    .local v0, "vsConfig":Landroid/system/virtualizationservice/VirtualMachineAppConfig;
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    if-eqz v1, :cond_c

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mApkPath:Ljava/lang/String;

    goto :goto_10

    :cond_c
    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachineConfig;->findPayloadApk(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v1

    .line 748
    .local v1, "apkPath":Ljava/lang/String;
    :goto_10
    :try_start_10
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x10000000

    invoke-static {v2, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->apk:Landroid/os/ParcelFileDescriptor;
    :try_end_1d
    .catch Ljava/io/FileNotFoundException; {:try_start_10 .. :try_end_1d} :catch_b6

    .line 751
    nop

    .line 752
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    if-eqz v2, :cond_39

    .line 753
    new-instance v2, Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;

    invoke-direct {v2}, Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;-><init>()V

    .line 754
    .local v2, "payloadConfig":Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadBinaryName:Ljava/lang/String;

    iput-object v4, v2, Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;->payloadBinaryName:Ljava/lang/String;

    .line 755
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v2, Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;->extraApks:Ljava/util/List;

    .line 756
    nop

    .line 757
    invoke-static {v2}, Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;->payloadConfig(Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;)Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;

    move-result-object v4

    iput-object v4, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->payload:Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;

    .line 758
    .end local v2    # "payloadConfig":Landroid/system/virtualizationservice/VirtualMachinePayloadConfig;
    goto :goto_41

    .line 759
    :cond_39
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mPayloadConfigPath:Ljava/lang/String;

    .line 760
    invoke-static {v2}, Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;->configPath(Ljava/lang/String;)Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;

    move-result-object v2

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->payload:Landroid/system/virtualizationservice/VirtualMachineAppConfig$Payload;

    .line 762
    :goto_41
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mOs:Ljava/lang/String;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->osName:Ljava/lang/String;

    .line 763
    iget v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mDebugLevel:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v2, :pswitch_data_c0

    .line 768
    iput-byte v4, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->debugLevel:B

    goto :goto_52

    .line 765
    :pswitch_4f
    iput-byte v5, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->debugLevel:B

    .line 766
    nop

    .line 771
    :goto_52
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    iput-boolean v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->protectedVm:Z

    .line 772
    iget-wide v6, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    invoke-direct {p0, v6, v7}, Landroid/system/virtualmachine/VirtualMachineConfig;->bytesToMebiBytes(J)I

    move-result v2

    iput v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->memoryMib:I

    .line 773
    iget v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCpuTopology:I

    packed-switch v2, :pswitch_data_c6

    .line 778
    iput-byte v4, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->cpuTopology:B

    goto :goto_69

    .line 775
    :pswitch_66
    iput-byte v5, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->cpuTopology:B

    .line 776
    nop

    .line 782
    :goto_69
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    if-nez v2, :cond_71

    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    if-eqz v2, :cond_ad

    .line 783
    :cond_71
    new-instance v2, Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;

    invoke-direct {v2}, Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;-><init>()V

    .line 785
    .local v2, "customConfig":Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;
    sget-object v4, Landroid/system/virtualmachine/VirtualMachineConfig;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    iput-object v4, v2, Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;->devices:[Ljava/lang/String;

    .line 786
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    if-eqz v4, :cond_a7

    .line 788
    :try_start_7e
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    .line 789
    invoke-static {v4, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    iput-object v3, v2, Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;->vendorImage:Landroid/os/ParcelFileDescriptor;
    :try_end_86
    .catch Ljava/io/FileNotFoundException; {:try_start_7e .. :try_end_86} :catch_87

    .line 795
    goto :goto_a7

    .line 790
    :catch_87
    move-exception v3

    .line 791
    .local v3, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Landroid/system/virtualmachine/VirtualMachineException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to open vendor disk image "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mVendorDiskImage:Ljava/io/File;

    .line 793
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 797
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    :cond_a7
    :goto_a7
    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    iput-boolean v3, v2, Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;->networkSupported:Z

    .line 798
    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->customConfig:Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;

    .line 800
    .end local v2    # "customConfig":Landroid/system/virtualizationservice/VirtualMachineAppConfig$CustomConfig;
    :cond_ad
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldBoostUclamp:Z

    iput-boolean v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->boostUclamp:Z

    .line 801
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mShouldUseHugepages:Z

    iput-boolean v2, v0, Landroid/system/virtualizationservice/VirtualMachineAppConfig;->hugePages:Z

    .line 802
    return-object v0

    .line 749
    :catch_b6
    move-exception v2

    .line 750
    .local v2, "e":Ljava/io/FileNotFoundException;
    new-instance v3, Landroid/system/virtualmachine/VirtualMachineException;

    const-string v4, "Failed to open APK"

    invoke-direct {v3, v4, v2}, Landroid/system/virtualmachine/VirtualMachineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_4f
    .end packed-switch

    :pswitch_data_c6
    .packed-switch 0x1
        :pswitch_66
    .end packed-switch
.end method

.method blacklist toVsRawConfig()Landroid/system/virtualizationservice/VirtualMachineRawConfig;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 665
    new-instance v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;

    invoke-direct {v0}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;-><init>()V

    .line 666
    .local v0, "config":Landroid/system/virtualizationservice/VirtualMachineRawConfig;
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachineConfig;->getCustomImageConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v1

    .line 667
    .local v1, "customImageConfig":Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->name:Ljava/lang/String;

    .line 669
    const/16 v2, 0x40

    new-array v2, v2, [B

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->instanceId:[B

    .line 670
    nop

    .line 671
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getKernelPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v4, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 672
    invoke-virtual {v2, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 681
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->kernel:Landroid/os/ParcelFileDescriptor;

    .line 683
    nop

    .line 684
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getInitrdPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v5, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda1;-><init>(Landroid/system/virtualmachine/VirtualMachineConfig;)V

    .line 685
    invoke-virtual {v2, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 686
    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->initrd:Landroid/os/ParcelFileDescriptor;

    .line 687
    nop

    .line 688
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getBootloaderPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v5, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda2;-><init>(Landroid/system/virtualmachine/VirtualMachineConfig;)V

    .line 689
    invoke-virtual {v2, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 690
    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    .line 692
    iget-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->kernel:Landroid/os/ParcelFileDescriptor;

    const/high16 v5, 0x10000000

    if-nez v2, :cond_8a

    iget-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    if-nez v2, :cond_8a

    .line 693
    new-instance v2, Ljava/io/File;

    const-string v6, "/apex/com.android.virt/etc/u-boot.bin"

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2, v5}, Landroid/system/virtualmachine/VirtualMachineConfig;->openOrNull(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    .line 696
    :cond_8a
    nop

    .line 697
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getParams()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v6, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda3;-><init>()V

    .line 698
    invoke-virtual {v2, v6}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 699
    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->params:Ljava/lang/String;

    .line 700
    nop

    .line 702
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getDisks()[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda4;-><init>()V

    .line 703
    invoke-virtual {v2, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 704
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    new-array v2, v2, [Landroid/system/virtualizationservice/DiskImage;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    .line 705
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_ca
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    array-length v6, v6

    if-ge v2, v6, :cond_118

    .line 706
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    new-instance v7, Landroid/system/virtualizationservice/DiskImage;

    invoke-direct {v7}, Landroid/system/virtualizationservice/DiskImage;-><init>()V

    aput-object v7, v6, v2

    .line 707
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    aget-object v6, v6, v2

    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getDisks()[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    move-result-object v7

    aget-object v7, v7, v2

    invoke-virtual {v7}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->isWritable()Z

    move-result v7

    iput-boolean v7, v6, Landroid/system/virtualizationservice/DiskImage;->writable:Z

    .line 709
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    aget-object v6, v6, v2

    new-instance v7, Ljava/io/File;

    .line 711
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getDisks()[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    move-result-object v8

    aget-object v8, v8, v2

    invoke-virtual {v8}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->getImagePath()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 712
    iget-object v8, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    aget-object v8, v8, v2

    iget-boolean v8, v8, Landroid/system/virtualizationservice/DiskImage;->writable:Z

    if-eqz v8, :cond_106

    const/high16 v8, 0x30000000

    goto :goto_107

    :cond_106
    move v8, v5

    .line 710
    :goto_107
    invoke-static {v7, v8}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v7

    iput-object v7, v6, Landroid/system/virtualizationservice/DiskImage;->image:Landroid/os/ParcelFileDescriptor;

    .line 713
    iget-object v6, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    aget-object v6, v6, v2

    new-array v7, v3, [Landroid/system/virtualizationservice/Partition;

    iput-object v7, v6, Landroid/system/virtualizationservice/DiskImage;->partitions:[Landroid/system/virtualizationservice/Partition;

    .line 705
    add-int/lit8 v2, v2, 0x1

    goto :goto_ca

    .line 716
    .end local v2    # "i":I
    :cond_118
    nop

    .line 717
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getDisplayConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda5;-><init>()V

    .line 718
    invoke-virtual {v2, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 719
    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualizationservice/DisplayConfig;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    .line 720
    nop

    .line 721
    invoke-virtual {v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->getGpuConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Landroid/system/virtualmachine/VirtualMachineConfig$$ExternalSyntheticLambda6;-><init>()V

    .line 722
    invoke-virtual {v2, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    .line 723
    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualizationservice/GpuConfig;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gpuConfig:Landroid/system/virtualizationservice/GpuConfig;

    .line 724
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mProtectedVm:Z

    iput-boolean v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->protectedVm:Z

    .line 725
    iget-wide v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mMemoryBytes:J

    invoke-direct {p0, v2, v3}, Landroid/system/virtualmachine/VirtualMachineConfig;->bytesToMebiBytes(J)I

    move-result v2

    iput v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->memoryMib:I

    .line 726
    iget v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mCpuTopology:I

    int-to-byte v2, v2

    iput-byte v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->cpuTopology:B

    .line 727
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mConsoleInputDevice:Ljava/lang/String;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->consoleInputDevice:Ljava/lang/String;

    .line 728
    sget-object v2, Landroid/system/virtualmachine/VirtualMachineConfig;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->devices:[Ljava/lang/String;

    .line 729
    iget-boolean v2, p0, Landroid/system/virtualmachine/VirtualMachineConfig;->mNetworkSupported:Z

    iput-boolean v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->networkSupported:Z

    .line 730
    const-string v2, "~1.0"

    iput-object v2, v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->platformVersion:Ljava/lang/String;

    .line 731
    return-object v0
.end method
