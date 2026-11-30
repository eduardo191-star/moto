.class public Lcom/mediatek/server/pm/PmsExtImpl;
.super Lcom/mediatek/server/pm/PmsExt;
.source "PmsExtImpl.java"


# static fields
.field private static final PERF_RES_SCHED_CURR_TASK_UCLAMP:I = 0x1458400

.field private static final PRODUCT_RSC_PATH_CAP:Ljava/lang/String; = "/product"

.field private static final REMOVABLE_SYS_APP_LIST_BAK:Ljava/io/File;

.field private static final REMOVABLE_SYS_APP_LIST_SYSTEM:Ljava/io/File;

.field private static final REMOVABLE_SYS_APP_LIST_VENDOR:Ljava/io/File;

.field private static final SYS_EXT_RSC_PATH_CAP:Ljava/lang/String; = "/system_ext"

.field private static final SYS_RSC_PATH_CAP:Ljava/lang/String; = "/system"

.field static final TAG:Ljava/lang/String; = "PmsExtImpl"

.field private static final VND_RSC_PATH_CAP:Ljava/lang/String; = "/vendor"

.field private static mAppLib32InstallDir:Ljava/io/File;

.field private static sLogEnabled:Z

.field private static sProductRscPath:Ljava/lang/String;

.field private static sRemovableSysAppEnabled:Z

.field private static sRemovableSystemAppSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sRemovableSystemAppSetBak:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sSkipScanAppSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sSysExtRscPath:Ljava/lang/String;

.field private static sSysRscPath:Ljava/lang/String;

.field private static sUninstallerAppSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sVndRscPath:Ljava/lang/String;


# instance fields
.field private mMediatekApplication:Landroid/content/pm/ApplicationInfo;

.field private mPms:Lcom/android/server/pm/PackageManagerService;

.field private mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private mPrePowerHalHandle:I

.field private mUms:Lcom/android/server/pm/UserManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 109
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    .line 116
    const-string v1, "ro.sys.current_rsc_path"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    .line 118
    const-string v1, "ro.vendor.vnd.current_rsc_path"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    .line 120
    const-string v1, "ro.product.current_rsc_path"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    .line 122
    const-string v1, "ro.sys_ext.current_rsc_path"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    .line 131
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    .line 134
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSetBak:Ljava/util/HashSet;

    .line 135
    const-string v1, "persist.vendor.pms_removable"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3d

    move v0, v2

    :cond_3d
    sput-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    .line 138
    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "pms_sysapp_removable_system_list.txt"

    const-string v2, "etc"

    const-string v3, "permissions"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_SYSTEM:Ljava/io/File;

    .line 141
    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "pms_sysapp_removable_vendor_list.txt"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_VENDOR:Ljava/io/File;

    .line 145
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "system"

    const-string v2, "pms_sysapp_removable_list_bak.txt"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_BAK:Ljava/io/File;

    .line 147
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    .line 150
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sSkipScanAppSet:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 159
    invoke-direct {p0}, Lcom/mediatek/server/pm/PmsExt;-><init>()V

    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mMediatekApplication:Landroid/content/pm/ApplicationInfo;

    .line 152
    iput-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 156
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    .line 161
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 162
    const-string v0, "/system"

    sget-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_1f

    .line 163
    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    .line 165
    :cond_1f
    const-string v0, "/vendor"

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 166
    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    .line 168
    :cond_2b
    const-string v0, "/product"

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 169
    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    .line 171
    :cond_37
    const-string v0, "/system_ext"

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 172
    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    .line 174
    :cond_43
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    .line 175
    .local v0, "dataDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "app-lib"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->mAppLib32InstallDir:Ljava/io/File;

    .line 176
    return-void
.end method

.method private buildRemovableSystemAppSet()V
    .registers 4

    .line 932
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_38

    .line 933
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_f

    .line 934
    const-string v0, "BuildRemovableSystemAppSet start"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    :cond_f
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getTnServiceEx()Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v0

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    invoke-interface {v0, v2}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->mergeRemovableSystemAppList(Ljava/util/Set;)V

    .line 938
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_SYSTEM:Ljava/io/File;

    invoke-static {v0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->sGetRemovableSystemAppFromFile(Ljava/util/HashSet;Ljava/io/File;)V

    .line 940
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_VENDOR:Ljava/io/File;

    invoke-static {v0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->sGetRemovableSystemAppFromFile(Ljava/util/HashSet;Ljava/io/File;)V

    .line 942
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSetBak:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_BAK:Ljava/io/File;

    invoke-static {v0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->sGetRemovableSystemAppFromFile(Ljava/util/HashSet;Ljava/io/File;)V

    .line 944
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v0, :cond_38

    .line 945
    const-string v0, "BuildRemovableSystemAppSet end"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    :cond_38
    return-void
.end method

.method private buildSkipScanAppSet()V
    .registers 5

    .line 1215
    const-string v0, "ro.vendor.mtk_skip_pkg_file"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1217
    .local v0, "fileNameStr":Ljava/lang/String;
    sget-boolean v1, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v2, "PmsExtImpl"

    if-eqz v1, :cond_11

    .line 1218
    const-string v1, "BuildSkipScanAppSet start"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1219
    :cond_11
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1221
    .local v1, "targetFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_23

    .line 1222
    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSkipScanAppSet:Ljava/util/HashSet;

    invoke-static {v3, v1}, Lcom/mediatek/server/pm/PmsExtImpl;->sGetRemovableSystemAppFromFile(Ljava/util/HashSet;Ljava/io/File;)V

    .line 1224
    :cond_23
    sget-boolean v3, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v3, :cond_2c

    .line 1225
    const-string v3, "BuildSkipScanAppSet end"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    :cond_2c
    return-void
.end method

.method private buildUninstallerAppSet()V
    .registers 14

    .line 953
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_9a

    .line 954
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_f

    .line 955
    const-string v0, "buildUninstallerAppSet start"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 956
    :cond_f
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mUms:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v0

    .line 957
    .local v0, "allUserIds":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_16
    array-length v3, v0

    if-ge v2, v3, :cond_9a

    .line 959
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.SETTINGS"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 961
    .local v3, "settingIntent":Landroid/content/Intent;
    const-string v4, "android.intent.category.DEFAULT"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 962
    sget-object v5, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    aget v6, v0, v2

    invoke-direct {p0, v5, v3, v6}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 965
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 966
    .local v5, "launcherIntent":Landroid/content/Intent;
    const-string v7, "android.intent.category.HOME"

    invoke-virtual {v5, v7}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 967
    invoke-virtual {v5, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 968
    sget-object v7, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    aget v8, v0, v2

    invoke-direct {p0, v7, v5, v8}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 971
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v6, v7

    .line 972
    .local v6, "storeIntent":Landroid/content/Intent;
    const-string v7, "android.intent.category.APP_MARKET"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 973
    invoke-virtual {v6, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 974
    sget-object v7, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    aget v8, v0, v2

    invoke-direct {p0, v7, v6, v8}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 977
    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.INSTALL_PACKAGE"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 978
    .local v7, "installIntent":Landroid/content/Intent;
    invoke-virtual {v7, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 979
    nop

    .line 980
    const-string v8, "package"

    const-string v9, "foo.bar"

    const/4 v10, 0x0

    invoke-static {v8, v9, v10}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 981
    new-instance v11, Landroid/content/Intent;

    const-string v12, "android.intent.action.UNINSTALL_PACKAGE"

    invoke-direct {v11, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 983
    .local v11, "uninstallIntent":Landroid/content/Intent;
    invoke-virtual {v11, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 984
    invoke-static {v8, v9, v10}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 986
    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    aget v8, v0, v2

    invoke-direct {p0, v4, v7, v8}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 988
    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    aget v8, v0, v2

    invoke-direct {p0, v4, v11, v8}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 991
    sget-boolean v4, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v4, :cond_96

    .line 992
    const-string v4, "buildUninstallerAppSet end"

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    .end local v3    # "settingIntent":Landroid/content/Intent;
    .end local v5    # "launcherIntent":Landroid/content/Intent;
    .end local v6    # "storeIntent":Landroid/content/Intent;
    .end local v7    # "installIntent":Landroid/content/Intent;
    .end local v11    # "uninstallIntent":Landroid/content/Intent;
    :cond_96
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_16

    .line 995
    .end local v0    # "allUserIds":[I
    .end local v2    # "i":I
    :cond_9a
    return-void
.end method

.method private carrierExpressInstall(IIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 26
    .param p1, "defParseFlags"    # I
    .param p2, "defScanFlags"    # I
    .param p3, "currentTime"    # J
    .param p5, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p6, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 827
    move/from16 v0, p2

    .line 828
    const-string v1, "ro.vendor.mtk_carrierexpress_inst_sup"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 827
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 829
    .local v1, "isCarrierExpressInstallEnabled":Z
    if-nez v1, :cond_33

    .line 831
    or-int/lit8 v4, p1, 0x10

    const/high16 v10, 0x10000

    or-int v5, v0, v10

    const/4 v3, 0x6

    move-object/from16 v2, p0

    move-wide/from16 v6, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-virtual/range {v2 .. v9}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 834
    or-int/lit8 v13, p1, 0x10

    or-int v14, v0, v10

    const/4 v12, 0x7

    move-object/from16 v11, p0

    move-wide/from16 v15, p3

    move-object/from16 v17, p5

    move-object/from16 v18, p6

    invoke-virtual/range {v11 .. v18}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    goto :goto_38

    .line 840
    :cond_33
    move-object/from16 v2, p0

    invoke-direct {v2, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->scanOperatorDirLI(I)V

    .line 842
    :goto_38
    return-void
.end method

.method private configLogTag(Ljava/io/PrintWriter;[Ljava/lang/String;I)V
    .registers 9
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 780
    const/4 v0, 0x0

    .line 781
    .local v0, "tag":Ljava/lang/String;
    const/4 v1, 0x0

    .line 782
    .local v1, "on":Z
    add-int/lit8 v2, p3, 0x1

    array-length v3, p2

    if-lt v2, v3, :cond_d

    .line 783
    const-string v2, "  Invalid argument!"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6f

    .line 785
    :cond_d
    aget-object v0, p2, p3

    .line 786
    add-int/lit8 v2, p3, 0x1

    aget-object v2, p2, v2

    const-string v3, "on"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 787
    const-string v2, "a"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 788
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_SETTINGS:Z

    .line 789
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_PREFERRED:Z

    .line 790
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_UPGRADE:Z

    .line 791
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_DOMAIN_VERIFICATION:Z

    .line 792
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    .line 793
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    .line 794
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    .line 795
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_INFO:Z

    .line 796
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    .line 797
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    .line 798
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    .line 799
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    .line 800
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_DEXOPT:Z

    .line 801
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    .line 802
    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    .line 803
    sput-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    goto :goto_6f

    .line 805
    :cond_42
    const-string v2, "DEBUG_LOGGING"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 806
    sput-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    goto :goto_6f

    .line 807
    :cond_4d
    const-string v2, "DEBUG_TRACING"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_58

    .line 808
    sput-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    goto :goto_6f

    .line 811
    :cond_58
    :try_start_58
    const-string v2, "com.android.server.pm.PackageManagerService"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 812
    .local v2, "c":Ljava/lang/Class;
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 813
    .local v3, "tagField":Ljava/lang/reflect/Field;
    if-eqz v3, :cond_68

    .line 814
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_68} :catch_69

    .line 818
    .end local v2    # "c":Ljava/lang/Class;
    .end local v3    # "tagField":Ljava/lang/reflect/Field;
    :cond_68
    goto :goto_6f

    .line 816
    :catch_69
    move-exception v2

    .line 817
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "set Tag fail!"

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 822
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_6f
    return-void
.end method

.method private dumpRemovableSysApps(Ljava/io/PrintWriter;[Ljava/lang/String;I)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 918
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " sRemovableSysAppEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 919
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 920
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    const-string v1, " sRemovableSystemAppSet:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 921
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "  "

    if-eqz v1, :cond_46

    .line 922
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_23

    .line 924
    :cond_46
    sget-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 925
    const-string v1, " sUninstallerAppSet:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 926
    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 927
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_51

    .line 929
    :cond_72
    return-void
.end method

.method private getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V
    .registers 11
    .param p2, "targetIntent"    # Landroid/content/Intent;
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Intent;",
            "I)V"
        }
    .end annotation

    .line 1149
    .local p1, "resultSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_60

    .line 1152
    :cond_d
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    const/4 v3, 0x0

    const-wide/32 v4, 0xc0200

    move-object v2, p2

    move v6, p3

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v0

    .line 1156
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 1157
    .local v1, "size":I
    sget-boolean v2, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v2, :cond_47

    .line 1158
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAppSetByIntent:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PmsExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1159
    :cond_47
    const/4 v2, 0x1

    if-lt v1, v2, :cond_5f

    .line 1160
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4b
    if-ge v2, v1, :cond_5f

    .line 1161
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v3}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1160
    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    .line 1164
    .end local v2    # "i":I
    :cond_5f
    return-void

    .line 1150
    .end local v0    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v1    # "size":I
    :cond_60
    :goto_60
    return-void
.end method

.method private static isUninstallerApp(Ljava/lang/String;)Z
    .registers 3
    .param p0, "pkgName"    # Ljava/lang/String;

    .line 1130
    const/4 v0, 0x0

    .line 1131
    .local v0, "ret":Z
    sget-boolean v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v1, :cond_b

    .line 1132
    sget-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 1134
    :cond_b
    return v0
.end method

.method private onUpgradeRemovableSystemAppList(Ljava/util/HashSet;Ljava/util/HashSet;Lcom/android/server/utils/WatchedArrayMap;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/PackageSetting;",
            ">;)Z"
        }
    .end annotation

    .line 1178
    .local p1, "oldSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .local p2, "newSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .local p3, "settingsPackages":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1179
    .local v0, "added":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1180
    .local v1, "removed":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    invoke-virtual {v0, p2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1181
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->removeAll(Ljava/util/Collection;)Z

    .line 1182
    invoke-virtual {v1, p1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1183
    invoke-virtual {v1, p2}, Ljava/util/HashSet;->removeAll(Ljava/util/Collection;)Z

    .line 1184
    sget-boolean v2, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v2, :cond_44

    .line 1185
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onUpgradeRemovableSystemAppList: add="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " removed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1186
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1185
    const-string v3, "PmsExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    :cond_44
    iget-object v2, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mUms:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v2

    .line 1188
    .local v2, "allUserIds":[I
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1189
    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 1190
    .local v4, "updated":Z
    :goto_4f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_7b

    .line 1191
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1192
    .local v5, "removedPkg":Ljava/lang/String;
    invoke-virtual {p3, v5}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/PackageSetting;

    .line 1193
    .local v7, "ps":Lcom/android/server/pm/PackageSetting;
    if-eqz v7, :cond_7a

    .line 1194
    invoke-virtual {v7, v2, v6}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v8

    .line 1196
    .local v8, "uninstalledUsers":[I
    array-length v9, v8

    if-lez v9, :cond_7a

    .line 1197
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_6c
    array-length v10, v8

    if-ge v9, v10, :cond_7a

    .line 1199
    aget v10, v8, v9

    const-string v11, "android"

    invoke-virtual {v7, v6, v10, v11}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    .line 1202
    const/4 v4, 0x1

    .line 1197
    add-int/lit8 v9, v9, 0x1

    goto :goto_6c

    .line 1206
    .end local v5    # "removedPkg":Ljava/lang/String;
    .end local v7    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "uninstalledUsers":[I
    .end local v9    # "i":I
    :cond_7a
    goto :goto_4f

    .line 1207
    :cond_7b
    if-eqz v4, :cond_82

    .line 1208
    iget-object v5, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerService;->scheduleWriteSettings()V

    .line 1210
    :cond_82
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v5

    if-gtz v5, :cond_8e

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v5

    if-lez v5, :cond_8f

    :cond_8e
    const/4 v6, 0x1

    :cond_8f
    return v6
.end method

.method private readPathsFromFile(Ljava/io/File;)Ljava/util/List;
    .registers 11
    .param p1, "packagePathsFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 893
    const-string v0, "PmsExtImpl"

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    .line 894
    .local v1, "length":I
    new-array v2, v1, [B

    .line 895
    .local v2, "bytes":[B
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 897
    .local v3, "fileContents":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_e
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 898
    .local v4, "inputStream":Ljava/io/FileInputStream;
    nop

    .line 899
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 901
    .local v5, "inputStreamReader":Ljava/io/InputStreamReader;
    new-instance v6, Ljava/io/BufferedReader;

    invoke-direct {v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 903
    .local v6, "bufferedReader":Ljava/io/BufferedReader;
    const-string v7, ""

    .line 904
    .local v7, "receiveString":Ljava/lang/String;
    :goto_20
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    move-object v7, v8

    if-eqz v8, :cond_2b

    .line 905
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 907
    :cond_2b
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_2e
    .catch Ljava/io/FileNotFoundException; {:try_start_e .. :try_end_2e} :catch_4b
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_2e} :catch_2f

    goto :goto_66

    .line 911
    .end local v4    # "inputStream":Ljava/io/FileInputStream;
    .end local v5    # "inputStreamReader":Ljava/io/InputStreamReader;
    .end local v6    # "bufferedReader":Ljava/io/BufferedReader;
    .end local v7    # "receiveString":Ljava/lang/String;
    :catch_2f
    move-exception v4

    .line 912
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can not read file: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    .line 909
    .end local v4    # "e":Ljava/io/IOException;
    :catch_4b
    move-exception v4

    .line 910
    .local v4, "e":Ljava/io/FileNotFoundException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "File not found: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    .end local v4    # "e":Ljava/io/FileNotFoundException;
    :goto_66
    nop

    .line 914
    :goto_67
    return-object v3
.end method

.method private static sGetRemovableSystemAppFromFile(Ljava/util/HashSet;Ljava/io/File;)V
    .registers 8
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 1041
    .local p0, "resultSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const-string v0, "PmsExtImpl"

    const/4 v1, 0x0

    .line 1042
    .local v1, "fr":Ljava/io/FileReader;
    const/4 v2, 0x0

    .line 1044
    .local v2, "br":Ljava/io/BufferedReader;
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_57

    .line 1045
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    move-object v1, v3

    .line 1050
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v2, v3

    .line 1052
    :cond_16
    :goto_16
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "line":Ljava/lang/String;
    if-eqz v3, :cond_45

    .line 1053
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1054
    .end local v4    # "line":Ljava/lang/String;
    .local v3, "line":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 1055
    sget-boolean v4, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v4, :cond_41

    .line 1056
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "read line "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1057
    :cond_41
    invoke-virtual {p0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_44} :catch_8d
    .catchall {:try_start_4 .. :try_end_44} :catchall_8b

    goto :goto_16

    .line 1064
    .end local v3    # "line":Ljava/lang/String;
    :cond_45
    nop

    .line 1065
    :try_start_46
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 1067
    nop

    .line 1068
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4d} :catch_4e

    .line 1072
    :cond_4d
    :goto_4d
    goto :goto_a0

    .line 1070
    :catch_4e
    move-exception v3

    .line 1071
    .local v3, "io":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1073
    .end local v3    # "io":Ljava/io/IOException;
    goto :goto_a0

    .line 1047
    :cond_57
    :try_start_57
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " does not exist!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_73} :catch_8d
    .catchall {:try_start_57 .. :try_end_73} :catchall_8b

    .line 1064
    if-eqz v2, :cond_7b

    .line 1065
    :try_start_75
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_7b

    .line 1070
    :catch_79
    move-exception v3

    goto :goto_81

    .line 1067
    :cond_7b
    :goto_7b
    if-eqz v1, :cond_89

    .line 1068
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_80} :catch_79

    goto :goto_89

    .line 1071
    .restart local v3    # "io":Ljava/io/IOException;
    :goto_81
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8a

    .line 1072
    .end local v3    # "io":Ljava/io/IOException;
    :cond_89
    :goto_89
    nop

    .line 1048
    :goto_8a
    return-void

    .line 1063
    :catchall_8b
    move-exception v3

    goto :goto_a1

    .line 1060
    :catch_8d
    move-exception v3

    .line 1061
    .restart local v3    # "io":Ljava/io/IOException;
    :try_start_8e
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_95
    .catchall {:try_start_8e .. :try_end_95} :catchall_8b

    .line 1064
    .end local v3    # "io":Ljava/io/IOException;
    if-eqz v2, :cond_9a

    .line 1065
    :try_start_97
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 1067
    :cond_9a
    if-eqz v1, :cond_4d

    .line 1068
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_9f
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_9f} :catch_4e

    goto :goto_4d

    .line 1074
    :goto_a0
    return-void

    .line 1064
    :goto_a1
    if-eqz v2, :cond_a9

    .line 1065
    :try_start_a3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_a9

    .line 1070
    :catch_a7
    move-exception v4

    goto :goto_af

    .line 1067
    :cond_a9
    :goto_a9
    if-eqz v1, :cond_b7

    .line 1068
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_ae} :catch_a7

    goto :goto_b7

    .line 1071
    .local v4, "io":Ljava/io/IOException;
    :goto_af
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b8

    .line 1072
    .end local v4    # "io":Ljava/io/IOException;
    :cond_b7
    :goto_b7
    nop

    .line 1073
    :goto_b8
    throw v3
.end method

.method private static sWriteRemovableSystemAppToFile(Ljava/util/HashSet;Ljava/io/File;)V
    .registers 8
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 1086
    .local p0, "resultSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const-string v0, "PmsExtImpl"

    const/4 v1, 0x0

    .line 1087
    .local v1, "fw":Ljava/io/FileWriter;
    const/4 v2, 0x0

    .line 1089
    .local v2, "bw":Ljava/io/BufferedWriter;
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 1090
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1092
    :cond_d
    new-instance v3, Ljava/io/FileWriter;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    move-object v1, v3

    .line 1093
    new-instance v3, Ljava/io/BufferedWriter;

    invoke-direct {v3, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    move-object v2, v3

    .line 1094
    if-eqz p0, :cond_4f

    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_4f

    .line 1099
    :cond_23
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1100
    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_27
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3a

    .line 1101
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1102
    .local v4, "next":Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1103
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->newLine()V

    .line 1104
    .end local v4    # "next":Ljava/lang/String;
    goto :goto_27

    .line 1105
    :cond_3a
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_3d} :catch_6b
    .catchall {:try_start_4 .. :try_end_3d} :catchall_69

    .line 1110
    .end local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    nop

    .line 1111
    :try_start_3e
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    .line 1113
    nop

    .line 1114
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_45} :catch_46

    .line 1118
    :cond_45
    :goto_45
    goto :goto_7e

    .line 1116
    :catch_46
    move-exception v3

    .line 1117
    .local v3, "io":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    .end local v3    # "io":Ljava/io/IOException;
    goto :goto_7e

    .line 1095
    :cond_4f
    :goto_4f
    :try_start_4f
    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1096
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_57} :catch_6b
    .catchall {:try_start_4f .. :try_end_57} :catchall_69

    .line 1110
    nop

    .line 1111
    :try_start_58
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    .line 1113
    nop

    .line 1114
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5f} :catch_60

    .line 1118
    goto :goto_68

    .line 1116
    :catch_60
    move-exception v3

    .line 1117
    .restart local v3    # "io":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    .end local v3    # "io":Ljava/io/IOException;
    :goto_68
    return-void

    .line 1109
    :catchall_69
    move-exception v3

    goto :goto_7f

    .line 1106
    :catch_6b
    move-exception v3

    .line 1107
    .restart local v3    # "io":Ljava/io/IOException;
    :try_start_6c
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_73
    .catchall {:try_start_6c .. :try_end_73} :catchall_69

    .line 1110
    .end local v3    # "io":Ljava/io/IOException;
    if-eqz v2, :cond_78

    .line 1111
    :try_start_75
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    .line 1113
    :cond_78
    if-eqz v1, :cond_45

    .line 1114
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_7d} :catch_46

    goto :goto_45

    .line 1120
    :goto_7e
    return-void

    .line 1110
    :goto_7f
    if-eqz v2, :cond_87

    .line 1111
    :try_start_81
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    goto :goto_87

    .line 1116
    :catch_85
    move-exception v4

    goto :goto_8d

    .line 1113
    :cond_87
    :goto_87
    if-eqz v1, :cond_95

    .line 1114
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_81 .. :try_end_8c} :catch_85

    goto :goto_95

    .line 1117
    .local v4, "io":Ljava/io/IOException;
    :goto_8d
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    .line 1118
    .end local v4    # "io":Ljava/io/IOException;
    :cond_95
    :goto_95
    nop

    .line 1119
    :goto_96
    throw v3
.end method

.method private scanCxpApp(Ljava/io/File;Ljava/lang/String;I)V
    .registers 20
    .param p1, "uniPath"    # Ljava/io/File;
    .param p2, "opFileName"    # Ljava/lang/String;
    .param p3, "scanFlags"    # I

    .line 865
    new-instance v0, Ljava/io/File;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 866
    .local v0, "opFilePath":Ljava/io/File;
    move-object/from16 v3, p0

    invoke-direct {v3, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->readPathsFromFile(Ljava/io/File;)Ljava/util/List;

    move-result-object v4

    .line 867
    .local v4, "appPathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-wide/16 v5, 0x0

    .line 868
    .local v5, "startScanTime":J
    const-wide/16 v7, 0x0

    .line 869
    .local v7, "endScanTime":J
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_14
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_92

    .line 870
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 871
    .local v10, "path":Ljava/lang/String;
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 874
    .local v11, "file":Ljava/io/File;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 875
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "scan package: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " , start at: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, "ms."

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v15, "PmsExtImpl"

    invoke-static {v15, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 886
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " , end at: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "ms. elapsed time = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-object v13, v0

    .end local v0    # "opFilePath":Ljava/io/File;
    .local v13, "opFilePath":Ljava/io/File;
    sub-long v0, v7, v5

    invoke-virtual {v12, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    .end local v10    # "path":Ljava/lang/String;
    .end local v11    # "file":Ljava/io/File;
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    move-object v0, v13

    goto :goto_14

    .line 890
    .end local v9    # "i":I
    .end local v13    # "opFilePath":Ljava/io/File;
    .restart local v0    # "opFilePath":Ljava/io/File;
    :cond_92
    return-void
.end method

.method private scanOperatorDirLI(I)V
    .registers 8
    .param p1, "scanFlags"    # I

    .line 845
    const-string v0, "persist.vendor.operator.optr"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 846
    .local v0, "opStr":Ljava/lang/String;
    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_11

    goto :goto_52

    .line 849
    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "usp-apks-path-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 850
    .local v2, "opFileName":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    const-string v4, "/custom/usp"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 851
    .local v3, "customUniDir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 852
    invoke-direct {p0, v3, v2, p1}, Lcom/mediatek/server/pm/PmsExtImpl;->scanCxpApp(Ljava/io/File;Ljava/lang/String;I)V

    goto :goto_57

    .line 854
    :cond_3b
    new-instance v4, Ljava/io/File;

    const-string v5, "/system/usp"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 855
    .local v4, "systemUniDir":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 856
    invoke-direct {p0, v4, v2, p1}, Lcom/mediatek/server/pm/PmsExtImpl;->scanCxpApp(Ljava/io/File;Ljava/lang/String;I)V

    goto :goto_57

    .line 858
    :cond_4c
    const-string v5, "No Carrier Express Pack directory."

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    .line 847
    .end local v2    # "opFileName":Ljava/lang/String;
    .end local v3    # "customUniDir":Ljava/io/File;
    .end local v4    # "systemUniDir":Ljava/io/File;
    :cond_52
    :goto_52
    const-string v2, "No operater defined."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    :goto_57
    return-void
.end method

.method private updateUninstallerAppSetWithPkg(Ljava/lang/String;I)V
    .registers 7
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1006
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_80

    if-eqz p1, :cond_80

    .line 1007
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_27

    .line 1008
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "already in set:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1009
    return-void

    .line 1011
    :cond_27
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v0, :cond_4b

    .line 1012
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUninstallerAppSetWithPkg for:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " with:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1016
    :cond_4b
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1017
    .local v0, "launcherIntent":Landroid/content/Intent;
    const-string v3, "android.intent.category.HOME"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1018
    const-string v3, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1019
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1020
    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    invoke-direct {p0, v3, v0, p2}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 1022
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    .line 1023
    .local v2, "storeIntent":Landroid/content/Intent;
    const-string v3, "android.intent.category.APP_MARKET"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1024
    invoke-virtual {v2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1025
    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sUninstallerAppSet:Ljava/util/HashSet;

    invoke-direct {p0, v3, v2, p2}, Lcom/mediatek/server/pm/PmsExtImpl;->getAppSetByIntent(Ljava/util/HashSet;Landroid/content/Intent;I)V

    .line 1026
    sget-boolean v3, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v3, :cond_80

    .line 1027
    const-string v3, "updateUninstallerAppSetWithPkg end"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1029
    .end local v0    # "launcherIntent":Landroid/content/Intent;
    .end local v2    # "storeIntent":Landroid/content/Intent;
    :cond_80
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

    .line 411
    return-void
.end method

.method public customizeDeletePkg([ILjava/lang/String;IIZ)I
    .registers 21
    .param p1, "users"    # [I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "versionCode"    # I
    .param p4, "delFlags"    # I
    .param p5, "removedBySystem"    # Z

    .line 587
    move-object/from16 v0, p1

    const/4 v1, 0x1

    .line 588
    .local v1, "returnCode":I
    and-int/lit8 v9, p4, -0x3

    .line 589
    .local v9, "userFlags":I
    array-length v10, v0

    const/4 v2, 0x0

    move v11, v2

    :goto_8
    if-ge v11, v10, :cond_46

    aget v12, v0, v11

    .line 590
    .local v12, "userId":I
    move-object v13, p0

    iget-object v2, v13, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    move/from16 v14, p3

    int-to-long v4, v14

    move-object/from16 v3, p2

    move v6, v12

    move v7, v9

    move/from16 v8, p5

    invoke-virtual/range {v2 .. v8}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v1

    .line 593
    const/4 v2, 0x1

    if-eq v1, v2, :cond_43

    .line 594
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package delete failed for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", returnCode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PmsExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    .end local v12    # "userId":I
    :cond_43
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 598
    :cond_46
    move-object v13, p0

    move/from16 v14, p3

    return v1
.end method

.method public customizeDeletePkgFlags(ILjava/lang/String;)I
    .registers 5
    .param p1, "deleteFlags"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 576
    move v0, p1

    .line 577
    .local v0, "newDelFlags":I
    invoke-virtual {p0, p2}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 579
    or-int/lit8 v0, v0, 0x4

    .line 581
    :cond_9
    return v0
.end method

.method public customizeInstallPkgFlags(ILjava/lang/String;Lcom/android/server/utils/WatchedArrayMap;Landroid/os/UserHandle;)I
    .registers 11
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

    .line 526
    .local p3, "settingsPackages":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    move v0, p1

    .line 527
    .local v0, "ret":I
    invoke-virtual {p3, p2}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/PackageSetting;

    .line 528
    .local v1, "ps":Lcom/android/server/pm/PackageSetting;
    if-eqz v1, :cond_69

    .line 529
    invoke-virtual {p0, p2}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_69

    .line 530
    iget-object v2, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mUms:Lcom/android/server/pm/UserManagerService;

    .line 531
    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v2

    .line 530
    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v2

    .line 532
    .local v2, "installedUsers":[I
    sget-boolean v3, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v4, "PmsExtImpl"

    if-eqz v3, :cond_44

    .line 533
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getUser()="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " installedUsers="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 534
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 533
    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    :cond_44
    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    if-eq p4, v3, :cond_52

    .line 539
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    .line 538
    invoke-static {v2, v3}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v3

    if-nez v3, :cond_69

    .line 540
    :cond_52
    if-eqz v2, :cond_69

    array-length v3, v2

    iget-object v5, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mUms:Lcom/android/server/pm/UserManagerService;

    .line 541
    invoke-virtual {v5}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v5

    array-length v5, v5

    if-eq v3, v5, :cond_69

    .line 542
    nop

    .line 543
    const-string v3, "built in app, set replace and allow downgrade"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    const/high16 v3, 0x100000

    or-int/2addr v0, v3

    .line 550
    or-int/lit8 v0, v0, 0x2

    .line 555
    .end local v2    # "installedUsers":[I
    :cond_69
    return v0
.end method

.method public dumpCmdHandle(Ljava/lang/String;Ljava/io/PrintWriter;[Ljava/lang/String;I)Z
    .registers 7
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;
    .param p4, "opti"    # I

    .line 604
    const/4 v0, 0x1

    .line 605
    .local v0, "ret":Z
    const-string v1, "log"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 606
    invoke-direct {p0, p2, p3, p4}, Lcom/mediatek/server/pm/PmsExtImpl;->configLogTag(Ljava/io/PrintWriter;[Ljava/lang/String;I)V

    goto :goto_1d

    .line 607
    :cond_d
    const-string v1, "removable"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 608
    invoke-direct {p0, p2, p3, p4}, Lcom/mediatek/server/pm/PmsExtImpl;->dumpRemovableSysApps(Ljava/io/PrintWriter;[Ljava/lang/String;I)V

    goto :goto_1d

    .line 610
    :cond_19
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mediatek/server/pm/PmsExt;->dumpCmdHandle(Ljava/lang/String;Ljava/io/PrintWriter;[Ljava/lang/String;I)Z

    move-result v0

    .line 612
    :goto_1d
    return v0
.end method

.method public init(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserManagerService;)V
    .registers 3
    .param p1, "pms"    # Lcom/android/server/pm/PackageManagerService;
    .param p2, "ums"    # Lcom/android/server/pm/UserManagerService;

    .line 180
    iput-object p1, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    .line 181
    iput-object p2, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mUms:Lcom/android/server/pm/UserManagerService;

    .line 182
    return-void
.end method

.method public initAfterScan(Lcom/android/server/utils/WatchedArrayMap;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/PackageSetting;",
            ">;)V"
        }
    .end annotation

    .line 500
    .local p1, "settingsPackages":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_4c

    .line 501
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_f

    .line 502
    const-string v0, "initAfterScan start"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    :cond_f
    invoke-direct {p0}, Lcom/mediatek/server/pm/PmsExtImpl;->buildUninstallerAppSet()V

    .line 504
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 505
    :cond_22
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSetBak:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 506
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSetBak:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    invoke-direct {p0, v0, v2, p1}, Lcom/mediatek/server/pm/PmsExtImpl;->onUpgradeRemovableSystemAppList(Ljava/util/HashSet;Ljava/util/HashSet;Lcom/android/server/utils/WatchedArrayMap;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 509
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_BAK:Ljava/io/File;

    invoke-static {v0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->sWriteRemovableSystemAppToFile(Ljava/util/HashSet;Ljava/io/File;)V

    goto :goto_43

    .line 513
    :cond_3c
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->REMOVABLE_SYS_APP_LIST_BAK:Ljava/io/File;

    invoke-static {v0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->sWriteRemovableSystemAppToFile(Ljava/util/HashSet;Ljava/io/File;)V

    .line 517
    :cond_43
    :goto_43
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v0, :cond_4c

    .line 518
    const-string v0, "initAfterScan end"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    :cond_4c
    return-void
.end method

.method public initBeforeScan()V
    .registers 3

    .line 481
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    const-string v1, "PmsExtImpl"

    if-eqz v0, :cond_b

    .line 482
    const-string v0, "initBeforeScan start"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    :cond_b
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_12

    .line 484
    invoke-direct {p0}, Lcom/mediatek/server/pm/PmsExtImpl;->buildRemovableSystemAppSet()V

    .line 488
    :cond_12
    invoke-direct {p0}, Lcom/mediatek/server/pm/PmsExtImpl;->buildSkipScanAppSet()V

    .line 490
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v0, :cond_1e

    .line 491
    const-string v0, "initBeforeScan end"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    :cond_1e
    return-void
.end method

.method public isRemovableSysApp(Ljava/lang/String;)Z
    .registers 4
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 758
    const/4 v0, 0x0

    .line 759
    .local v0, "ret":Z
    sget-boolean v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v1, :cond_b

    .line 760
    sget-object v1, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 762
    :cond_b
    return v0
.end method

.method public needSkipAppInfo(Landroid/content/pm/ApplicationInfo;)Z
    .registers 5
    .param p1, "ai"    # Landroid/content/pm/ApplicationInfo;

    .line 447
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_16

    if-nez p1, :cond_7

    goto :goto_16

    .line 451
    :cond_7
    const/4 v0, 0x0

    .line 452
    .local v0, "ret":Z
    iget v1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v2, 0x800000

    and-int/2addr v1, v2

    if-nez v1, :cond_15

    .line 453
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    .line 455
    :cond_15
    return v0

    .line 448
    .end local v0    # "ret":Z
    :cond_16
    :goto_16
    const/4 v0, 0x0

    return v0
.end method

.method public needSkipScanning(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;)Z
    .registers 9
    .param p1, "pkg"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p2, "updatedPkg"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "ps"    # Lcom/android/server/pm/PackageSetting;

    .line 417
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sSkipScanAppSet:Ljava/util/HashSet;

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "PmsExtImpl"

    if-eqz v0, :cond_2a

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip scan package:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    return v1

    .line 421
    :cond_2a
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_8b

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8b

    if-nez p3, :cond_8b

    if-nez p2, :cond_8b

    .line 423
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0

    if-eqz v0, :cond_70

    .line 424
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSetBak:Ljava/util/HashSet;

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New added removable sys app by OTA:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    return v3

    .line 429
    :cond_70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip scanning uninstalled sys package "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    return v1

    .line 431
    :cond_8b
    if-nez p3, :cond_aa

    if-eqz p2, :cond_aa

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip scanning uninstalled package: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    return v1

    .line 434
    :cond_aa
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v0

    if-nez v0, :cond_f3

    if-eqz p1, :cond_f3

    if-eqz p3, :cond_f3

    .line 435
    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f3

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v4, "/system/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f3

    .line 436
    invoke-virtual {p3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "/data/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f3

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip scanning the sys package which uninstalled before, \n but then installed later: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 438
    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 437
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    return v1

    .line 442
    :cond_f3
    return v3
.end method

.method public onPackageAdded(Ljava/lang/String;Lcom/android/server/pm/PackageSetting;I)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "userId"    # I

    .line 470
    nop

    .line 473
    invoke-direct {p0, p1, p3}, Lcom/mediatek/server/pm/PmsExtImpl;->updateUninstallerAppSetWithPkg(Ljava/lang/String;I)V

    .line 474
    return-void
.end method

.method public scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 19
    .param p1, "index"    # I
    .param p2, "parseFlags"    # I
    .param p3, "scanFlags"    # I
    .param p4, "currentTime"    # J
    .param p6, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p7, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 253
    move v1, p1

    const/4 v0, 0x0

    .line 255
    .local v0, "targetFile":Ljava/io/File;
    const-string v2, "framework"

    const-string v3, "app"

    const-string v4, "priv-app"

    const-string v5, "overlay"

    const-string v6, "plugin"

    packed-switch v1, :pswitch_data_1b2

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown index for ext:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PmsExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_194

    .line 354
    :pswitch_29
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 355
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 349
    :pswitch_3b
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 350
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 344
    :pswitch_4d
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 345
    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 339
    :pswitch_5f
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 340
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 334
    :pswitch_71
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 335
    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 329
    :pswitch_83
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 330
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 324
    :pswitch_95
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 325
    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 319
    :pswitch_a7
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 320
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 314
    :pswitch_b9
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 315
    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 309
    :pswitch_cb
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 310
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 304
    :pswitch_dd
    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_194

    .line 305
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v3

    move-object v2, v0

    goto/16 :goto_195

    .line 299
    :pswitch_f0
    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_194

    .line 300
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v3

    move-object v2, v0

    goto/16 :goto_195

    .line 294
    :pswitch_103
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 295
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sVndRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 289
    :pswitch_115
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 290
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sProductRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 284
    :pswitch_127
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 285
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysExtRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_195

    .line 279
    :pswitch_139
    sget-object v2, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    .line 280
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->sSysRscPath:Ljava/lang/String;

    invoke-direct {v2, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto :goto_195

    .line 276
    :pswitch_14a
    new-instance v2, Ljava/io/File;

    const-string v3, "/custom/plugin"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 277
    goto :goto_195

    .line 273
    :pswitch_153
    new-instance v2, Ljava/io/File;

    const-string v3, "/custom/app"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 274
    goto :goto_195

    .line 270
    :pswitch_15c
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v2

    .line 271
    goto :goto_195

    .line 267
    :pswitch_167
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v2

    .line 268
    goto :goto_195

    .line 263
    :pswitch_172
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "/operator/app"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v2

    .line 265
    goto :goto_195

    .line 260
    :pswitch_17f
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v3

    .line 261
    move-object v2, v0

    goto :goto_195

    .line 257
    :pswitch_18b
    new-instance v2, Ljava/io/File;

    const-string v3, "/custom/framework"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 258
    goto :goto_195

    .line 362
    :cond_194
    :goto_194
    move-object v2, v0

    .end local v0    # "targetFile":Ljava/io/File;
    .local v2, "targetFile":Ljava/io/File;
    :goto_195
    if-eqz v2, :cond_1af

    .line 364
    :try_start_197
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0
    :try_end_19b
    .catch Ljava/io/IOException; {:try_start_197 .. :try_end_19b} :catch_19d

    move-object v2, v0

    .line 367
    goto :goto_19e

    .line 365
    :catch_19d
    move-exception v0

    .line 368
    :goto_19e
    move-object v10, p0

    iget-object v0, v10, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    const/4 v9, 0x0

    move-object v4, v2

    move v5, p2

    move v6, p3

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    goto :goto_1b0

    .line 362
    :cond_1af
    move-object v10, p0

    .line 371
    :goto_1b0
    return-void

    nop

    :pswitch_data_1b2
    .packed-switch 0x1
        :pswitch_18b
        :pswitch_17f
        :pswitch_172
        :pswitch_167
        :pswitch_15c
        :pswitch_153
        :pswitch_14a
        :pswitch_139
        :pswitch_127
        :pswitch_115
        :pswitch_103
        :pswitch_f0
        :pswitch_dd
        :pswitch_cb
        :pswitch_b9
        :pswitch_a7
        :pswitch_95
        :pswitch_83
        :pswitch_71
        :pswitch_5f
        :pswitch_4d
        :pswitch_3b
        :pswitch_29
    .end packed-switch
.end method

.method public scanDirLI(IZIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 19
    .param p1, "partitionType"    # I
    .param p2, "isScanOverlay"    # Z
    .param p3, "parseFlags"    # I
    .param p4, "scanFlags"    # I
    .param p5, "currentTime"    # J
    .param p7, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p8, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 208
    const/high16 v0, 0x800000

    and-int/2addr v0, p4

    if-eqz v0, :cond_6

    .line 209
    return-void

    .line 211
    :cond_6
    const/4 v0, -0x1

    .line 212
    .local v0, "index":I
    const/high16 v1, 0x20000

    and-int/2addr v1, p4

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    move v8, v1

    .line 213
    .local v8, "isPrivApp":Z
    packed-switch p1, :pswitch_data_64

    :pswitch_13
    move v9, v0

    goto :goto_54

    .line 236
    :pswitch_15
    if-eqz p2, :cond_1b

    .line 237
    const/16 v0, 0x9

    move v9, v0

    goto :goto_54

    .line 239
    :cond_1b
    if-eqz v8, :cond_20

    const/16 v1, 0x10

    goto :goto_22

    :cond_20
    const/16 v1, 0x11

    :goto_22
    move v0, v1

    .line 241
    move v9, v0

    goto :goto_54

    .line 229
    :pswitch_25
    if-eqz p2, :cond_2b

    .line 230
    const/16 v0, 0xa

    move v9, v0

    goto :goto_54

    .line 232
    :cond_2b
    if-eqz v8, :cond_30

    const/16 v1, 0x12

    goto :goto_32

    :cond_30
    const/16 v1, 0x13

    :goto_32
    move v0, v1

    .line 234
    move v9, v0

    goto :goto_54

    .line 222
    :pswitch_35
    if-eqz p2, :cond_3b

    .line 223
    const/16 v0, 0xb

    move v9, v0

    goto :goto_54

    .line 225
    :cond_3b
    if-eqz v8, :cond_40

    const/16 v1, 0x14

    goto :goto_42

    :cond_40
    const/16 v1, 0x15

    :goto_42
    move v0, v1

    .line 227
    move v9, v0

    goto :goto_54

    .line 215
    :pswitch_45
    if-eqz p2, :cond_4b

    .line 216
    const/16 v0, 0x8

    move v9, v0

    goto :goto_54

    .line 218
    :cond_4b
    if-eqz v8, :cond_50

    const/16 v1, 0xe

    goto :goto_52

    :cond_50
    const/16 v1, 0xf

    :goto_52
    move v0, v1

    .line 220
    move v9, v0

    .line 245
    .end local v0    # "index":I
    .local v9, "index":I
    :goto_54
    if-lez v9, :cond_63

    .line 246
    const-wide/16 v4, 0x0

    move-object v0, p0

    move v1, v9

    move v2, p3

    move v3, p4

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 248
    :cond_63
    return-void

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_45
        :pswitch_35
        :pswitch_13
        :pswitch_13
        :pswitch_25
        :pswitch_15
    .end packed-switch
.end method

.method public scanMoreDirLi(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 23
    .param p1, "defParseFlags"    # I
    .param p2, "defScanFlags"    # I
    .param p3, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p4, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 377
    or-int/lit8 v2, p1, 0x10

    const/high16 v8, 0x10000

    or-int v3, p2, v8

    const-wide/16 v4, 0x0

    const/16 v1, 0x16

    move-object/from16 v0, p0

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 380
    or-int/lit8 v11, p1, 0x10

    or-int v12, p2, v8

    const-wide/16 v13, 0x0

    const/4 v10, 0x4

    move-object/from16 v9, p0

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    invoke-virtual/range {v9 .. v16}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 383
    or-int/lit8 v2, p1, 0x10

    or-int v0, p2, v8

    const/high16 v9, 0x80000

    or-int v3, v0, v9

    const/16 v1, 0x17

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 386
    or-int/lit8 v12, p1, 0x10

    or-int v0, p2, v8

    or-int v13, v0, v9

    const-wide/16 v14, 0x0

    const/4 v11, 0x5

    move-object/from16 v10, p0

    move-object/from16 v16, p3

    move-object/from16 v17, p4

    invoke-virtual/range {v10 .. v17}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 389
    or-int/lit8 v2, p1, 0x10

    or-int v0, p2, v8

    or-int v3, v0, v9

    const/4 v1, 0x3

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 392
    or-int/lit8 v11, p1, 0x10

    or-int v0, p2, v8

    or-int/lit8 v12, v0, 0x1

    const-wide/16 v13, 0x0

    const/4 v10, 0x1

    move-object/from16 v9, p0

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    invoke-virtual/range {v9 .. v16}, Lcom/mediatek/server/pm/PmsExtImpl;->scanDirLI(IIIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 395
    const-wide/16 v3, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/pm/PmsExtImpl;->carrierExpressInstall(IIJLcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 397
    return-void
.end method

.method public setPerfLockAcquire(Z)V
    .registers 5
    .param p1, "enable"    # Z

    .line 186
    const/4 v0, -0x1

    if-eqz p1, :cond_3d

    .line 187
    iget v1, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    if-ne v1, v0, :cond_18

    .line 188
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const v1, 0x1458400

    const/4 v2, 0x1

    filled-new-array {v1, v2}, [I

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    .line 193
    :cond_18
    iget v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    const-string v1, "PmsExtImpl"

    if-gtz v0, :cond_24

    .line 194
    const-string v0, "Installation PowerHal perfLockAcquire fail"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_46

    .line 196
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Installation PowerHal perfLockAcquire success ,perfLockAcquireResult is:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_46

    .line 200
    :cond_3d
    iget-object v1, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v2, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    invoke-virtual {v1, v2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockRelease(I)V

    .line 201
    iput v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPrePowerHalHandle:I

    .line 203
    :goto_46
    return-void
.end method

.method public setRemovableSysApp(Ljava/lang/String;)V
    .registers 3
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 741
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-nez v0, :cond_5

    .line 742
    return-void

    .line 745
    :cond_5
    sget-object v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSystemAppSet:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 746
    return-void
.end method

.method public updateActivityInfoForRemovable(Landroid/content/pm/ActivityInfo;)Landroid/content/pm/ActivityInfo;
    .registers 4
    .param p1, "info"    # Landroid/content/pm/ActivityInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 697
    if-eqz p1, :cond_17

    .line 698
    nop

    .line 699
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/content/pm/IPackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 698
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/server/pm/PmsExtImpl;->updateApplicationInfoForRemovable(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iput-object v0, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 702
    :cond_17
    return-object p1
.end method

.method public updateApplicationInfoForRemovable(Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;
    .registers 4
    .param p1, "oldAppInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 626
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-eq v0, v1, :cond_28

    if-eqz p1, :cond_28

    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 628
    invoke-virtual {p0, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_28

    .line 631
    :cond_15
    iget-object v0, p0, Lcom/mediatek/server/pm/PmsExtImpl;->mPms:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 632
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 631
    invoke-interface {v0, v1}, Lcom/android/server/pm/Computer;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/server/pm/PmsExtImpl;->updateApplicationInfoForRemovable(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    return-object v0

    .line 629
    :cond_28
    :goto_28
    return-object p1
.end method

.method public updateApplicationInfoForRemovable(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;
    .registers 15
    .param p1, "nameForUid"    # Ljava/lang/String;
    .param p2, "oldAppInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 648
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_d7

    if-nez p2, :cond_8

    goto/16 :goto_d7

    .line 651
    :cond_8
    const/4 v0, 0x0

    .line 652
    .local v0, "clearSystemFlag":Z
    const/4 v1, 0x0

    .line 653
    .local v1, "newAppInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v2, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 654
    .local v2, "packageName":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v3

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    if-eq v3, v4, :cond_c5

    .line 655
    invoke-virtual {p0, v2}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c5

    .line 656
    move-object v3, p1

    .line 657
    .local v3, "name":Ljava/lang/String;
    if-eqz v3, :cond_c5

    .line 658
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 659
    .local v4, "strs":[Ljava/lang/String;
    array-length v5, v4

    const-string v6, "PmsExtImpl"

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v5, v8, :cond_33

    .line 660
    aget-object v5, v4, v7

    invoke-static {v5}, Lcom/mediatek/server/pm/PmsExtImpl;->isUninstallerApp(Ljava/lang/String;)Z

    move-result v0

    goto :goto_97

    .line 661
    :cond_33
    array-length v5, v4

    if-le v5, v8, :cond_97

    .line 663
    aget-object v5, v4, v8

    const-string v9, "1000"

    invoke-virtual {v5, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 664
    if-nez v0, :cond_97

    .line 667
    :try_start_40
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v5

    .line 668
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    invoke-static {v9}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v9

    const v10, 0x186a0

    mul-int/2addr v9, v10

    aget-object v10, v4, v8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    add-int/2addr v9, v10

    invoke-interface {v5, v9}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v5

    .line 669
    .local v5, "pkgs":[Ljava/lang/String;
    array-length v9, v5

    :goto_60
    if-ge v7, v9, :cond_96

    aget-object v10, v5, v7

    .line 670
    .local v10, "pkg":Ljava/lang/String;
    invoke-static {v10}, Lcom/mediatek/server/pm/PmsExtImpl;->isUninstallerApp(Ljava/lang/String;)Z

    move-result v11

    move v0, v11

    .line 671
    if-eqz v0, :cond_92

    .line 672
    sget-boolean v7, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v7, :cond_96

    .line 673
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "shared uid="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v4, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " pkg="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_91
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_91} :catch_95

    goto :goto_96

    .line 669
    .end local v10    # "pkg":Ljava/lang/String;
    :cond_92
    add-int/lit8 v7, v7, 0x1

    goto :goto_60

    .line 677
    .end local v5    # "pkgs":[Ljava/lang/String;
    :catch_95
    move-exception v5

    :cond_96
    :goto_96
    nop

    .line 680
    :cond_97
    :goto_97
    sget-boolean v5, Lcom/mediatek/server/pm/PmsExtImpl;->sLogEnabled:Z

    if-eqz v5, :cond_c5

    .line 681
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "judge for "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " name="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " clear ? "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "strs":[Ljava/lang/String;
    :cond_c5
    if-eqz v0, :cond_d6

    if-eqz p2, :cond_d6

    .line 686
    new-instance v3, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v3, p2}, Landroid/content/pm/ApplicationInfo;-><init>(Landroid/content/pm/ApplicationInfo;)V

    move-object v1, v3

    .line 687
    iget v3, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v3, v3, -0x82

    iput v3, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 689
    return-object v1

    .line 691
    :cond_d6
    return-object p2

    .line 649
    .end local v0    # "clearSystemFlag":Z
    .end local v1    # "newAppInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "packageName":Ljava/lang/String;
    :cond_d7
    :goto_d7
    return-object p2
.end method

.method public updateNativeLibDir(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)Z
    .registers 7
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "codePath"    # Ljava/lang/String;

    .line 767
    const/4 v0, 0x0

    if-eqz p2, :cond_25

    const-string v1, "vendor/operator/app"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 768
    nop

    .line 769
    invoke-static {p2}, Lcom/android/server/pm/PackageManagerService;->deriveCodePathName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 770
    .local v1, "apkName":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/mediatek/server/pm/PmsExtImpl;->mAppLib32InstallDir:Ljava/io/File;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 771
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootDir:Ljava/lang/String;

    .line 772
    iput-boolean v0, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootRequiresIsa:Z

    .line 773
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootDir:Ljava/lang/String;

    iput-object v0, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 774
    const/4 v0, 0x1

    return v0

    .line 776
    .end local v1    # "apkName":Ljava/lang/String;
    :cond_25
    return v0
.end method

.method public updatePackageInfoForRemovable(Landroid/content/pm/PackageInfo;)Landroid/content/pm/PackageInfo;
    .registers 3
    .param p1, "oldPkgInfo"    # Landroid/content/pm/PackageInfo;

    .line 731
    sget-boolean v0, Lcom/mediatek/server/pm/PmsExtImpl;->sRemovableSysAppEnabled:Z

    if-eqz v0, :cond_10

    if-nez p1, :cond_7

    goto :goto_10

    .line 734
    :cond_7
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, v0}, Lcom/mediatek/server/pm/PmsExtImpl;->updateApplicationInfoForRemovable(Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iput-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 735
    return-object p1

    .line 732
    :cond_10
    :goto_10
    return-object p1
.end method

.method public updatePackageSettings(ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;[ILjava/lang/String;)V
    .registers 12
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .param p3, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p4, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p5, "allUsers"    # [I
    .param p6, "installerPackageName"    # Ljava/lang/String;

    .line 562
    const/4 v0, -0x1

    if-ne p1, v0, :cond_20

    .line 563
    invoke-virtual {p0, p2}, Lcom/mediatek/server/pm/PmsExtImpl;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p4}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 564
    array-length v0, p5

    const/4 v1, 0x0

    move v2, v1

    :goto_12
    if-ge v2, v0, :cond_20

    aget v3, p5, v2

    .line 565
    .local v3, "currentUserId":I
    const/4 v4, 0x1

    invoke-virtual {p4, v4, v3}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    .line 566
    invoke-virtual {p4, v1, v3, p6}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    .line 564
    .end local v3    # "currentUserId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 572
    :cond_20
    return-void
.end method

.method public updateResolveInfoListForRemovable(Ljava/util/List;)Ljava/util/List;
    .registers 7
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

    .line 708
    .local p1, "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfoInternal;>;"
    if-eqz p1, :cond_2f

    .line 709
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 711
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/pm/LauncherActivityInfoInternal;>;"
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 712
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/LauncherActivityInfoInternal;

    .line 713
    .local v1, "info":Landroid/content/pm/LauncherActivityInfoInternal;
    invoke-virtual {v1}, Landroid/content/pm/LauncherActivityInfoInternal;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v2

    .line 714
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v3

    .line 715
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    .line 714
    invoke-interface {v3, v4}, Landroid/content/pm/IPackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v3

    .line 716
    invoke-virtual {v1}, Landroid/content/pm/LauncherActivityInfoInternal;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 713
    invoke-virtual {p0, v3, v4}, Lcom/mediatek/server/pm/PmsExtImpl;->updateApplicationInfoForRemovable(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iput-object v3, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_6

    .line 719
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/pm/LauncherActivityInfoInternal;>;"
    .end local v1    # "info":Landroid/content/pm/LauncherActivityInfoInternal;
    :cond_2f
    return-object p1
.end method
