.class public Lcom/mediatek/server/pm/PmsExt;
.super Ljava/lang/Object;
.source "PmsExt.java"


# static fields
.field public static final INDEX_CIP_FW:I = 0x1

.field public static final INDEX_CUSTOM_APP:I = 0x6

.field public static final INDEX_CUSTOM_PLUGIN:I = 0x7

.field public static final INDEX_ROOT_PLUGIN:I = 0x4

.field public static final INDEX_RSC_PRODUCT_APP:I = 0x13

.field public static final INDEX_RSC_PRODUCT_OVERLAY:I = 0xa

.field public static final INDEX_RSC_PRODUCT_PRIV:I = 0x12

.field public static final INDEX_RSC_SYSTEM_APP:I = 0xf

.field public static final INDEX_RSC_SYSTEM_EXT_APP:I = 0x11

.field public static final INDEX_RSC_SYSTEM_EXT_OVERLAY:I = 0x9

.field public static final INDEX_RSC_SYSTEM_EXT_PRIV:I = 0x10

.field public static final INDEX_RSC_SYSTEM_FW:I = 0xc

.field public static final INDEX_RSC_SYSTEM_OVERLAY:I = 0x8

.field public static final INDEX_RSC_SYSTEM_PLUGIN:I = 0x16

.field public static final INDEX_RSC_SYSTEM_PRIV:I = 0xe

.field public static final INDEX_RSC_VENDOR_APP:I = 0x15

.field public static final INDEX_RSC_VENDOR_FW:I = 0xd

.field public static final INDEX_RSC_VENDOR_OVERLAY:I = 0xb

.field public static final INDEX_RSC_VENDOR_PLUGIN:I = 0x17

.field public static final INDEX_RSC_VENDOR_PRIV:I = 0x14

.field public static final INDEX_VENDOR_FW:I = 0x2

.field public static final INDEX_VENDOR_OP_APP:I = 0x3

.field public static final INDEX_VENDOR_PLUGIN:I = 0x5


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    return-void
.end method


# virtual methods
.method public checkMtkResPkg(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 2
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 109
    return-void
.end method

.method public customizeDeletePkg([ILjava/lang/String;IIZ)I
    .registers 7
    .param p1, "users"    # [I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "versionCode"    # I
    .param p4, "delFlags"    # I
    .param p5, "removedBySystem"    # Z

    .line 146
    const/4 v0, 0x1

    return v0
.end method

.method public customizeDeletePkgFlags(ILjava/lang/String;)I
    .registers 3
    .param p1, "deleteFlags"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 141
    return p1
.end method

.method public customizeInstallPkgFlags(ILjava/lang/String;Lcom/android/server/utils/WatchedArrayMap;Landroid/os/UserHandle;)I
    .registers 5
    .param p1, "installFlags"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p4, "user"    # Landroid/os/UserHandle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/PackageSetting;",
            ">;",
            "Landroid/os/UserHandle;",
            ")I"
        }
    .end annotation

    .line 132
    .local p3, "settingsPackages":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    return p1
.end method

.method public dumpCmdHandle(Ljava/lang/String;Ljava/io/PrintWriter;[Ljava/lang/String;I)Z
    .registers 6
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;
    .param p4, "opti"    # I

    .line 151
    const/4 v0, 0x0

    return v0
.end method

.method public init(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserManagerService;)V
    .registers 3
    .param p1, "pms"    # Lcom/android/server/pm/PackageManagerService;
    .param p2, "ums"    # Lcom/android/server/pm/UserManagerService;

    .line 93
    return-void
.end method

.method public initAfterScan(Lcom/android/server/utils/WatchedArrayMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/PackageSetting;",
            ">;)V"
        }
    .end annotation

    .line 127
    .local p1, "settingsPackages":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    return-void
.end method

.method public initBeforeScan()V
    .registers 1

    .line 124
    return-void
.end method

.method public isRemovableSysApp(Ljava/lang/String;)Z
    .registers 3
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 184
    const/4 v0, 0x0

    return v0
.end method

.method public needSkipAppInfo(Landroid/content/pm/ApplicationInfo;)Z
    .registers 3
    .param p1, "ai"    # Landroid/content/pm/ApplicationInfo;

    .line 117
    const/4 v0, 0x0

    return v0
.end method

.method public needSkipScanning(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;)Z
    .registers 5
    .param p1, "pkg"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p2, "updatedPkg"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "ps"    # Lcom/android/server/pm/PackageSetting;

    .line 113
    const/4 v0, 0x0

    return v0
.end method

.method public onPackageAdded(Ljava/lang/String;Lcom/android/server/pm/PackageSetting;I)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "userId"    # I

    .line 121
    return-void
.end method

.method public scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 8
    .param p1, "ident"    # I
    .param p2, "defParseFlags"    # I
    .param p3, "defScanFlags"    # I
    .param p4, "currentTime"    # J
    .param p6, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p7, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 101
    return-void
.end method

.method public scanDirLI(IZIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 9
    .param p1, "partitionType"    # I
    .param p2, "isScanOverlay"    # Z
    .param p3, "parseFlags"    # I
    .param p4, "scanFlags"    # I
    .param p5, "currentTime"    # J
    .param p7, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p8, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 97
    return-void
.end method

.method public scanMoreDirLi(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 5
    .param p1, "defParseFlags"    # I
    .param p2, "defScanFlags"    # I
    .param p3, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p4, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 105
    return-void
.end method

.method public setPerfLockAcquire(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 193
    return-void
.end method

.method public setRemovableSysApp(Ljava/lang/String;)V
    .registers 2
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 180
    return-void
.end method

.method public updateActivityInfoForRemovable(Landroid/content/pm/ActivityInfo;)Landroid/content/pm/ActivityInfo;
    .registers 2
    .param p1, "info"    # Landroid/content/pm/ActivityInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 166
    return-object p1
.end method

.method public updateApplicationInfoForRemovable(Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;
    .registers 2
    .param p1, "oldAppInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 156
    return-object p1
.end method

.method public updateApplicationInfoForRemovable(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;
    .registers 3
    .param p1, "nameForUid"    # Ljava/lang/String;
    .param p2, "oldAppInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 161
    return-object p2
.end method

.method public updateNativeLibDir(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)Z
    .registers 4
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "codePath"    # Ljava/lang/String;

    .line 188
    const/4 v0, 0x0

    return v0
.end method

.method public updatePackageInfoForRemovable(Landroid/content/pm/PackageInfo;)Landroid/content/pm/PackageInfo;
    .registers 2
    .param p1, "oldPkgInfo"    # Landroid/content/pm/PackageInfo;

    .line 175
    return-object p1
.end method

.method public updatePackageSettings(ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;[ILjava/lang/String;)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .param p3, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p4, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p5, "allUsers"    # [I
    .param p6, "installerPackageName"    # Ljava/lang/String;

    .line 138
    return-void
.end method

.method public updateResolveInfoListForRemovable(Ljava/util/List;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfoInternal;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfoInternal;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 171
    .local p1, "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfoInternal;>;"
    return-object p1
.end method
