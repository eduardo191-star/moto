.class public Lcom/android/server/pm/TnPackageManagerServiceEx;
.super Ljava/lang/Object;
.source "TnPackageManagerServiceEx.java"

# interfaces
.implements Lcom/android/server/pm/ITnPackageManagerServiceEx;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;
    }
.end annotation


# static fields
.field private static final CCE_CHANNEL_ID_READY:Ljava/lang/String; = "com.motorola.cce.Actions.CCE_CHANNEL_ID_READY"

.field private static final CCE_CHANNEL_ID_UPDATED:Ljava/lang/String; = "com.motorola.cce.Actions.CCE_CHANNEL_ID_UPDATED"

.field private static final CCE_SUB_CHANNEL_ID_READY:Ljava/lang/String; = "com.motorola.cce.Actions.CCE_SUB_CHANNEL_ID_READY"

.field private static final CONFIG_FILE_INCLUDED_DIR:Ljava/io/File;

.field private static final CONFIG_FILE_REMOVABLE_PKG:Ljava/io/File;

.field private static GTS_CTS_PRECONDTIONS_PACKAGE_LIST:[Ljava/lang/String; = null

.field private static final LAUNCHER_TWO_LINES_LABEL_CARRIERS:[Ljava/lang/String;

.field private static final MCC_MNC_EXCLUDE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final MCC_MNC_INCLUDE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final PRELOAD_CONFIG_PATH:Ljava/io/File;

.field private static final SETTINGS_CHANNEL_ID_UPDATED:Ljava/lang/String; = "com.settings.Actions.CHANNEL_ID_UPDATED"

.field private static final TAG:Ljava/lang/String; = "TnPackageManagerServiceEx"

.field private static final TAG_F9274:Ljava/lang/String; = "PAI Home - "

.field private static final contenedorAppName:Ljava/lang/String; = "StubMotorolaClaro"

.field private static final contenedorPackageName:Ljava/lang/String; = "com.claroColombia.contenedor"


# instance fields
.field private allowlist:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private mAppOpsManager:Landroid/app/AppOpsManager;

.field private final mChannelIdLock:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;

.field private mFirstBootObserverUserSetupComplete:Landroid/database/ContentObserver;

.field private mHandler:Landroid/os/Handler;

.field private final mIncludedSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public mInstalledGtsCtsPackageNames:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMotoSettingObserver:Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;

.field private final mNotificationAllowedSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPermissionAllowlist:Lcom/android/server/pm/permission/PermissionAllowlist;

.field private final mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

.field private final mPowerSaveWhitelistSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRemovableSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private permissions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$1_hzWn0xA3YI5X9BbOD8gZoNC5w(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$checkOraeuRRO$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$D8G8VD7lgpdVcG56ruTm6U7wczE(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$uninstallBrappForSomeChannel$3(Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R1r0-ws9u7hZQXfF__eVEfI0Lh0(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$forceInstallApps$5(Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VpDXZkIbeGFH4FN5047iMspJqIQ(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$onChannelIdUpdatedLockedSpecial$4(Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic $r8$lambda$by1edwsgrGTN92CqS5TiZdxCiuU(Lcom/android/server/pm/TnPackageManagerServiceEx;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$systemReady$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$fodAZNKcFZzgotVHqGqWwcSH9kg(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$onChannelIdUpdatedLocked$2(Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jAHm6aZkgtaQCAXw81RXdOJn6j8(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->lambda$onChannelIdUpdatedLocked$1(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAppOpsManager(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/app/AppOpsManager;
    .registers 1

    iget-object p0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChannelIdLock(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mChannelIdLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAppOpsManager(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/app/AppOpsManager;)V
    .registers 2

    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckSimState(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->checkSimState(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableOverlay(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->enableOverlay(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mforceDisablePackages(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceDisablePackages(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforceInstallApps(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceInstallApps(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetInstalledDisableAppsForBusinessEdition(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/util/Set;
    .registers 1

    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->getInstalledDisableAppsForBusinessEdition()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monChannelIdUpdatedLocked(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->onChannelIdUpdatedLocked(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monChannelIdUpdatedLockedSpecial(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->onChannelIdUpdatedLockedSpecial()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendBroadcastToSettings(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->sendBroadcastToSettings(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$muninstallBrappForSomeChannel(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->uninstallBrappForSomeChannel(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMCC_MNC_EXCLUDE_MAP()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->MCC_MNC_EXCLUDE_MAP:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMCC_MNC_INCLUDE_MAP()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->MCC_MNC_INCLUDE_MAP:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetPropCarrier()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->getPropCarrier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smisOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 19

    .line 113
    invoke-static {}, Landroid/os/Environment;->getProductDirectory()Ljava/io/File;

    move-result-object v0

    .line 114
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isLenovoVersion()Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "lenovo"

    goto :goto_f

    :cond_d
    const-string v1, "moto"

    :goto_f
    const-string v2, "etc"

    const-string v3, "permissions"

    const-string v4, "3rd"

    filled-new-array {v2, v3, v4, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 112
    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->PRELOAD_CONFIG_PATH:Ljava/io/File;

    .line 115
    sget-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->PRELOAD_CONFIG_PATH:Ljava/io/File;

    const-string v1, "preload_config.xml"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->CONFIG_FILE_INCLUDED_DIR:Ljava/io/File;

    .line 117
    sget-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->PRELOAD_CONFIG_PATH:Ljava/io/File;

    const-string v1, "removable_config.xml"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->CONFIG_FILE_REMOVABLE_PKG:Ljava/io/File;

    .line 1060
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/util/Map$Entry;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/util/Map$Entry;

    .line 1062
    const-string v4, "222"

    const-string v5, "208"

    invoke-static {v4, v5}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v6

    const-string v7, "reteu"

    invoke-static {v7, v6}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    .line 1063
    invoke-static {v4, v5}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    const-string v5, "teleu"

    invoke-static {v5, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    aput-object v4, v3, v0

    .line 1061
    invoke-static {v3}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "system/operator-app/priv-app/OntimFMRadio"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v1, v7

    .line 1060
    invoke-static {v1}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/android/server/pm/TnPackageManagerServiceEx;->MCC_MNC_EXCLUDE_MAP:Ljava/util/Map;

    .line 1071
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/util/Map$Entry;

    new-array v3, v0, [Ljava/util/Map$Entry;

    .line 1073
    const-string v8, "234-15"

    const-string v9, "214-01"

    const-string v10, "262-02"

    const-string v11, "262-04"

    const-string v12, "202-05"

    const-string v13, "268-01"

    const-string v14, "268-89"

    const-string v15, "230-03"

    const-string v16, "226-01"

    const-string v17, "262-09"

    invoke-static/range {v8 .. v17}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    const-string v5, "vfeu"

    invoke-static {v5, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    aput-object v4, v3, v7

    .line 1072
    invoke-static {v3}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "system/operator-app/priv-app/AppBoxVodafone"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v1, v7

    new-array v3, v0, [Ljava/util/Map$Entry;

    .line 1076
    const-string v8, "208-01"

    const-string v9, "226-10"

    const-string v10, "214-03"

    const-string v11, "260-03"

    const-string v12, "206-10"

    const-string v13, "231-01"

    const-string v14, "270-99"

    invoke-static/range {v8 .. v14}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    const-string v5, "oraeu"

    invoke-static {v5, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    aput-object v4, v3, v7

    .line 1075
    invoke-static {v3}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "system/operator-app/priv-app/OrangeManualSelector"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v1, v0

    new-array v0, v0, [Ljava/util/Map$Entry;

    const-string v17, "214-04"

    const-string v18, "214-21"

    const-string v8, "208-01"

    const-string v9, "226-10"

    const-string v10, "214-03"

    const-string v11, "260-03"

    const-string v12, "206-10"

    const-string v13, "231-01"

    const-string v14, "270-99"

    const-string v15, "340-01"

    const-string v16, "647-00"

    filled-new-array/range {v8 .. v18}, [Ljava/lang/String;

    move-result-object v3

    .line 1079
    invoke-static {v3}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-static {v5, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v0, v7

    .line 1078
    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "system/operator-app/priv-app/Orange"

    invoke-static {v3, v0}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    aput-object v0, v1, v2

    .line 1071
    invoke-static {v1}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->MCC_MNC_INCLUDE_MAP:Ljava/util/Map;

    .line 1543
    const-string v0, "retin"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->LAUNCHER_TWO_LINES_LABEL_CARRIERS:[Ljava/lang/String;

    .line 1602
    const-string v0, "com.android.cts.packagemanager.stats.device"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->GTS_CTS_PRECONDTIONS_PACKAGE_LIST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)V
    .registers 5
    .param p1, "pms"    # Lcom/android/server/pm/ITnPackageManagerInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;

    .line 102
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mChannelIdLock:Ljava/lang/Object;

    .line 107
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getPermissionAllowlist()Lcom/android/server/pm/permission/PermissionAllowlist;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPermissionAllowlist:Lcom/android/server/pm/permission/PermissionAllowlist;

    .line 120
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mIncludedSet:Ljava/util/Set;

    .line 121
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRemovableSet:Ljava/util/Set;

    .line 122
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPowerSaveWhitelistSet:Ljava/util/Set;

    .line 123
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mNotificationAllowedSet:Ljava/util/Set;

    .line 1606
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mInstalledGtsCtsPackageNames:Ljava/util/HashSet;

    .line 1643
    new-instance v0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx$8;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mFirstBootObserverUserSetupComplete:Landroid/database/ContentObserver;

    .line 130
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    .line 131
    iput-object p2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    .line 132
    return-void
.end method

.method private addNotificationAllowedPackages(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1315
    .local p1, "packages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mNotificationAllowedSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1316
    return-void
.end method

.method private addPowerSaveWhitelistPackages(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1319
    .local p1, "packages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPowerSaveWhitelistSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1320
    return-void
.end method

.method private checkOraeuRRO(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1430
    .local p1, "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->getPropCarrier()Ljava/lang/String;

    move-result-object v0

    .line 1431
    .local v0, "carrier":Ljava/lang/String;
    const-string v1, "com.motorola.launcherconfig.layout.overlay.oraeu"

    .line 1432
    .local v1, "overlayPackage":Ljava/lang/String;
    const-string v2, "oraeu"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1433
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadLauncherConfigOraeuRRO()V

    goto :goto_52

    .line 1434
    :cond_12
    const-string v2, "TnPackageManagerServiceEx"

    if-eqz p1, :cond_32

    .line 1435
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - checkOraeuRRO - add \'com.motorola.launcherconfig.layout.overlay.oraeu\' for to be disabled carrier: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    const-string v2, "com.motorola.launcherconfig.layout.overlay.oraeu"

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_52

    .line 1438
    :cond_32
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - checkOraeuRRO - disablePackage \'com.motorola.launcherconfig.layout.overlay.oraeu\' for carrier: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1439
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1441
    :goto_52
    return-void
.end method

.method private checkSimState(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "receiver"    # Landroid/content/BroadcastReceiver;

    .line 1036
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1037
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const-string v1, "TnPackageManagerServiceEx"

    if-nez v0, :cond_12

    .line 1038
    const-string v2, "checkSimState - TelephonyManager is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    return-void

    .line 1041
    :cond_12
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v2

    .line 1042
    .local v2, "simState":I
    sparse-switch v2, :sswitch_data_6a

    .line 1052
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkSimState - NO SIM INFO GET "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_68

    .line 1044
    :sswitch_30
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkSimState - SIM_STATE_READY "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1045
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->tryGetMccMncScan()V

    .line 1046
    if-eqz p2, :cond_68

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_68

    .line 1049
    :sswitch_51
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkSimState - SIM_STATE_ABSENT "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    nop

    .line 1055
    :cond_68
    :goto_68
    return-void

    nop

    :sswitch_data_6a
    .sparse-switch
        0x1 -> :sswitch_51
        0x5 -> :sswitch_30
    .end sparse-switch
.end method

.method private disablePackage(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "nullObserver"    # Landroid/content/pm/IPackageDeleteObserver2;

    .line 1300
    if-nez p2, :cond_c

    .line 1301
    new-instance v0, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;-><init>(Landroid/content/pm/IPackageDeleteObserver;)V

    invoke-virtual {v0}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;->getBinder()Landroid/content/pm/IPackageDeleteObserver2;

    move-result-object p2

    .line 1303
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disable package: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1305
    :try_start_24
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v0, p1}, Lcom/android/server/pm/ITnPackageManagerInner;->setPackageRemovable(Ljava/lang/String;)V

    .line 1306
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    new-instance v2, Landroid/content/pm/VersionedPackage;

    const/4 v3, -0x1

    invoke-direct {v2, p1, v3}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x2

    invoke-interface {v0, v2, p2, v3, v4}, Lcom/android/server/pm/ITnPackageManagerInner;->deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_35} :catch_36

    .line 1311
    goto :goto_57

    .line 1309
    :catch_36
    move-exception v0

    .line 1310
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "disablePackage \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' failed with Exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_57
    return-void
.end method

.method private enableOverlay(Ljava/lang/String;)Z
    .registers 8
    .param p1, "overlayPackageName"    # Ljava/lang/String;

    .line 1508
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1509
    .local v0, "overlayManager":Landroid/content/om/IOverlayManager;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PAI Home - enableOverlay for package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnPackageManagerServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1511
    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_42

    .line 1512
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - Overlay package NOT available: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1513
    return v3

    .line 1516
    :cond_42
    const/4 v1, -0x2

    const/4 v4, 0x1

    :try_start_44
    invoke-interface {v0, p1, v4, v1}, Landroid/content/om/IOverlayManager;->setEnabled(Ljava/lang/String;ZI)Z
    :try_end_47
    .catch Ljava/lang/SecurityException; {:try_start_44 .. :try_end_47} :catch_5f
    .catch Ljava/lang/IllegalStateException; {:try_start_44 .. :try_end_47} :catch_5f
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_47} :catch_5f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_44 .. :try_end_47} :catch_5f

    .line 1520
    nop

    .line 1521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PAI Home - Done - enableOverlay for package: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1522
    return v4

    .line 1517
    :catch_5f
    move-exception v1

    .line 1518
    .local v1, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PAI Home - Caught exception in enabling overlay package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1519
    return v3
.end method

.method private varargs enablePackagesRRO(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4
    .param p1, "expectedCarrier"    # Ljava/lang/String;
    .param p2, "overlayPackageNames"    # [Ljava/lang/String;

    .line 1448
    new-instance v0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx$7;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;[Ljava/lang/String;)V

    .line 1504
    invoke-virtual {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->start()V

    .line 1505
    return-void
.end method

.method private forceDisablePackages(Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1290
    .local p1, "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "forceDisablePackages:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1291
    new-instance v0, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;-><init>(Landroid/content/pm/IPackageDeleteObserver;)V

    .line 1292
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;->getBinder()Landroid/content/pm/IPackageDeleteObserver2;

    move-result-object v0

    .line 1293
    .local v0, "nullObserver":Landroid/content/pm/IPackageDeleteObserver2;
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1294
    .local v2, "packageName":Ljava/lang/String;
    invoke-direct {p0, v2, v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->disablePackage(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    .line 1295
    .end local v2    # "packageName":Ljava/lang/String;
    goto :goto_26

    .line 1296
    :cond_36
    return-void
.end method

.method private forceInstallApps(Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1213
    .local p1, "scanFilePaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "forceInstallApps:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1214
    if-eqz p1, :cond_10f

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_10f

    .line 1219
    :cond_22
    invoke-static {}, Landroid/os/storage/StorageManager;->isFileEncrypted()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5b

    invoke-static {v2}, Landroid/os/storage/StorageManager;->isCeStorageUnlocked(I)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 1220
    const-string v0, "delay install until screen unlock"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    :try_start_34
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;

    new-instance v2, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_3e
    .catch Ljava/lang/InterruptedException; {:try_start_34 .. :try_end_3e} :catch_3f

    .line 1225
    goto :goto_5a

    .line 1223
    :catch_3f
    move-exception v0

    .line 1224
    .local v0, "e":Ljava/lang/InterruptedException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InterruptedException e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_5a
    return-void

    .line 1229
    :cond_5b
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1231
    .local v0, "scanFilesMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_64
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1232
    .local v4, "filePath":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "filePath:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    .line 1234
    .local v5, "index":I
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 1235
    .local v6, "pathName":Ljava/lang/String;
    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 1236
    .local v7, "fileName":Ljava/lang/String;
    new-instance v8, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda5;

    invoke-direct {v8}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v6, v8}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1237
    .end local v4    # "filePath":Ljava/lang/String;
    .end local v5    # "index":I
    .end local v6    # "pathName":Ljava/lang/String;
    .end local v7    # "fileName":Ljava/lang/String;
    goto :goto_64

    .line 1239
    :cond_a5
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_ad
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1240
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1241
    .local v4, "path":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    .line 1242
    .local v5, "files":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "path:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " files:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1244
    const v6, 0x40011610

    .line 1246
    .local v6, "scanFlags":I
    const-string v7, "system_ext"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f4

    .line 1247
    const/high16 v7, 0x200000

    or-int/2addr v6, v7

    goto :goto_ff

    .line 1248
    :cond_f4
    const-string v7, "product"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ff

    .line 1249
    const/high16 v7, 0x100000

    or-int/2addr v6, v7

    .line 1252
    :cond_ff
    :goto_ff
    const-string v7, "priv-app"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_10a

    .line 1253
    const/high16 v7, 0x20000

    or-int/2addr v6, v7

    .line 1256
    :cond_10a
    invoke-direct {p0, v4, v5, v6}, Lcom/android/server/pm/TnPackageManagerServiceEx;->installApps(Ljava/lang/String;Ljava/util/Set;I)V

    .line 1257
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v4    # "path":Ljava/lang/String;
    .end local v5    # "files":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "scanFlags":I
    goto :goto_ad

    .line 1258
    :cond_10e
    return-void

    .line 1215
    .end local v0    # "scanFilesMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :cond_10f
    :goto_10f
    const-string v0, "result == null"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1216
    return-void
.end method

.method private getInstalledDisableAppsForBusinessEdition()Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 541
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 542
    .local v0, "installedApps":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/SystemConfig;->getDisabledAppsForBusinessEdition()Landroid/util/ArraySet;

    move-result-object v1

    .line 543
    .local v1, "allDisableApps":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_62

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 544
    .local v3, "packageName":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    const-string v5, "getInstalledDisableAppsForBusinessEdition "

    const-string v6, "TnPackageManagerServiceEx"

    if-eqz v4, :cond_47

    .line 545
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 546
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is installed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_61

    .line 548
    :cond_47
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " not installed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    .end local v3    # "packageName":Ljava/lang/String;
    :goto_61
    goto :goto_11

    .line 551
    :cond_62
    return-object v0
.end method

.method private static getPropCarrier()Ljava/lang/String;
    .registers 3

    .line 1422
    const-string v0, "persist.sys.vendor.carrier"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1423
    .local v0, "propCarrier":Ljava/lang/String;
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "unknown"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 1424
    return-object v0

    .line 1426
    :cond_19
    const-string v2, "ro.carrier"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private installApps(Ljava/lang/String;Ljava/util/Set;I)V
    .registers 17
    .param p1, "path"    # Ljava/lang/String;
    .param p3, "scanFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 1264
    .local p2, "scanFiles":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installApps scanFiles:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object v10, p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnPackageManagerServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1265
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1266
    .local v3, "filePathName":Ljava/lang/String;
    const-string v4, "StubMotorolaClaro"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8a

    .line 1267
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "installApps filePathName:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1268
    iget-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPermissionAllowlist:Lcom/android/server/pm/permission/PermissionAllowlist;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/PermissionAllowlist;->getPrivilegedAppAllowlist()Landroid/util/ArrayMap;

    move-result-object v4

    iput-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->allowlist:Landroid/util/ArrayMap;

    .line 1269
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    iput-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->permissions:Landroid/util/ArrayMap;

    .line 1271
    iget-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->permissions:Landroid/util/ArrayMap;

    const-string v5, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1272
    iget-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->permissions:Landroid/util/ArrayMap;

    const-string v5, "android.permission.SCHEDULE_EXACT_ALARM"

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1274
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "installApps permissions:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->permissions:Landroid/util/ArrayMap;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1275
    iget-object v4, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->allowlist:Landroid/util/ArrayMap;

    const-string v5, "com.claroColombia.contenedor"

    iget-object v6, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->permissions:Landroid/util/ArrayMap;

    invoke-virtual {v4, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1277
    .end local v3    # "filePathName":Ljava/lang/String;
    :cond_8a
    goto :goto_1e

    .line 1279
    :cond_8b
    invoke-static {}, Lcom/android/server/pm/ParallelPackageParser;->makeExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 1280
    .local v1, "executorService":Ljava/util/concurrent/ExecutorService;
    iget-object v2, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    .line 1281
    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerInner;->getInjector()Lcom/android/server/pm/PackageManagerServiceInjector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerServiceInjector;->getScanningCachingPackageParser()Lcom/android/internal/pm/parsing/PackageParser2;

    move-result-object v11

    .line 1282
    .local v11, "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    iget-object v2, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    move-object v12, p1

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x10

    const/4 v9, 0x0

    move-object v4, p2

    move/from16 v6, p3

    move-object v7, v11

    move-object v8, v1

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;Ljava/util/Set;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 1285
    return-void
.end method

.method private final isDynamicPayJoyAccessEnabled()Z
    .registers 7

    .line 339
    const/4 v0, 0x0

    .line 341
    .local v0, "isEnabled":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lmotorola/hardware/rpmb/IMotoRpmbHardware;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 342
    .local v1, "checkService":Landroid/os/IBinder;
    const-string v2, "TnPackageManagerServiceEx"

    if-nez v1, :cond_25

    .line 343
    const-string v3, "Get Rpmb service failure"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    const/4 v3, 0x0

    .local v3, "iMotoRpmbHardware":Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    goto :goto_29

    .line 346
    .end local v3    # "iMotoRpmbHardware":Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :cond_25
    invoke-static {v1}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->asInterface(Landroid/os/IBinder;)Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    move-result-object v3

    .line 348
    .restart local v3    # "iMotoRpmbHardware":Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :goto_29
    if-eqz v3, :cond_4d

    .line 350
    :try_start_2b
    invoke-interface {v3}, Lmotorola/hardware/rpmb/IMotoRpmbHardware;->isPayJoyAccessEnabled()Z

    move-result v4

    move v0, v4

    .line 351
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "@@@ iMotoRpmbHardware.isPayJoyAccessEnabled = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_46} :catch_47

    .line 354
    goto :goto_4d

    .line 352
    :catch_47
    move-exception v4

    .line 353
    .local v4, "e":Landroid/os/RemoteException;
    const-string v5, "Exception in calling iMotoRpmbHardware.isPayJoyAccessEnabled: "

    invoke-static {v2, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 357
    .end local v4    # "e":Landroid/os/RemoteException;
    :cond_4d
    :goto_4d
    return v0
.end method

.method private isGtsCtsPackage(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 1628
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 1629
    return v1

    .line 1632
    :cond_8
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_9
    sget-object v2, Lcom/android/server/pm/TnPackageManagerServiceEx;->GTS_CTS_PRECONDTIONS_PACKAGE_LIST:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_1d

    .line 1633
    sget-object v2, Lcom/android/server/pm/TnPackageManagerServiceEx;->GTS_CTS_PRECONDTIONS_PACKAGE_LIST:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 1634
    const/4 v1, 0x1

    return v1

    .line 1632
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1637
    .end local v0    # "i":I
    :cond_1d
    return v1
.end method

.method private static isInFactoryMode()Z
    .registers 3

    .line 557
    const-string v0, "ro.boot.facmode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    move v1, v2

    :cond_b
    return v1
.end method

.method private static isLenovoVersion()Z
    .registers 2

    .line 135
    const-string v0, "ro.pt.lenovo_version"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "overlayPackage"    # Ljava/lang/String;

    .line 1592
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_9} :catch_d

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0

    .line 1593
    :catch_d
    move-exception v1

    .line 1594
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "------lly"

    const-string v3, "no preLoadWifirro change"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1596
    return v0
.end method

.method private synthetic lambda$checkOraeuRRO$7()V
    .registers 3

    .line 1439
    const-string v0, "com.motorola.launcherconfig.layout.overlay.oraeu"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->disablePackage(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    return-void
.end method

.method private synthetic lambda$forceInstallApps$5(Ljava/util/Set;)V
    .registers 2
    .param p1, "scanFilePaths"    # Ljava/util/Set;

    .line 1222
    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceInstallApps(Ljava/util/Set;)V

    return-void
.end method

.method static synthetic lambda$forceInstallApps$6(Ljava/lang/String;)Ljava/util/Set;
    .registers 2
    .param p0, "k"    # Ljava/lang/String;

    .line 1236
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0
.end method

.method private synthetic lambda$onChannelIdUpdatedLocked$1(Ljava/util/Set;)V
    .registers 2
    .param p1, "scanFilePaths"    # Ljava/util/Set;

    .line 795
    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceInstallApps(Ljava/util/Set;)V

    return-void
.end method

.method private synthetic lambda$onChannelIdUpdatedLocked$2(Ljava/util/Set;)V
    .registers 2
    .param p1, "disabledPackages"    # Ljava/util/Set;

    .line 801
    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceDisablePackages(Ljava/util/Set;)V

    return-void
.end method

.method private synthetic lambda$onChannelIdUpdatedLockedSpecial$4(Ljava/util/Set;)V
    .registers 2
    .param p1, "scanFilePaths"    # Ljava/util/Set;

    .line 845
    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceInstallApps(Ljava/util/Set;)V

    return-void
.end method

.method private synthetic lambda$systemReady$0(Z)V
    .registers 4
    .param p1, "isKeyguardLocked"    # Z

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onKeyguardLockedStateChanged, isKeyguardLocked: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    if-eqz p1, :cond_1b

    .line 479
    return-void

    .line 481
    :cond_1b
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->onKeyguardUnlocked()V

    .line 482
    return-void
.end method

.method private synthetic lambda$uninstallBrappForSomeChannel$3(Ljava/util/Set;)V
    .registers 2
    .param p1, "disabledPackages"    # Ljava/util/Set;

    .line 815
    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->forceDisablePackages(Ljava/util/Set;)V

    return-void
.end method

.method private static loadSetFromXml(Ljava/util/Set;Ljava/io/File;)V
    .registers 16
    .param p1, "xmlFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 139
    .local p0, "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v0, "TnPackageManagerServiceEx"

    if-eqz p1, :cond_1ef

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_1ef

    .line 141
    :cond_c
    const/4 v1, 0x1

    :try_start_d
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_12
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_12} :catch_171
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_155

    .line 142
    .local v2, "fis":Ljava/io/FileInputStream;
    :try_start_12
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 143
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 145
    const/4 v4, 0x0

    .line 146
    .local v4, "regionIsMatched":Z
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_14b

    .local v5, "type":I
    :goto_24
    if-eq v5, v1, :cond_147

    .line 149
    const-string v6, "region"

    packed-switch v5, :pswitch_data_1f0

    goto/16 :goto_140

    .line 223
    :pswitch_2d
    if-eqz v4, :cond_140

    :try_start_2f
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_140

    .line 224
    const/4 v4, 0x0

    goto/16 :goto_140

    .line 151
    :pswitch_3c
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    .line 153
    .local v7, "name":Ljava/lang/String;
    sget-boolean v8, Lcom/journey/system/JourneyDebugFeature;->DEBUG_CARRIER:Z

    if-eqz v8, :cond_5a

    .line 154
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "START_TAG = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    :cond_5a
    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v8

    const/4 v9, -0x1

    const/4 v10, 0x0

    sparse-switch v8, :sswitch_data_1f8

    :cond_63
    goto :goto_76

    :sswitch_64
    const-string v6, "path"

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_63

    move v6, v1

    goto :goto_77

    :sswitch_6e
    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_63

    move v6, v10

    goto :goto_77

    :goto_76
    move v6, v9

    :goto_77
    packed-switch v6, :pswitch_data_202

    goto/16 :goto_13f

    .line 164
    :pswitch_7c
    if-nez v4, :cond_80

    .line 165
    goto/16 :goto_13f

    .line 168
    :cond_80
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v6

    if-ge v6, v1, :cond_8f

    .line 169
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 170
    goto/16 :goto_13f

    .line 173
    :cond_8f
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    .line 174
    .local v6, "clude":Ljava/lang/String;
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v8

    .line 175
    .local v8, "cludeValue":Ljava/lang/String;
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v11

    .line 177
    .local v11, "packageName":Ljava/lang/String;
    sget-boolean v12, Lcom/journey/system/JourneyDebugFeature;->DEBUG_CARRIER:Z

    if-eqz v12, :cond_b9

    .line 178
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :cond_b9
    nop

    .line 182
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v12

    .line 181
    invoke-virtual {v8, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    .line 184
    .local v12, "isContains":Z
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v13

    sparse-switch v13, :sswitch_data_20a

    :cond_c9
    goto :goto_dd

    :sswitch_ca
    const-string v13, "include"

    invoke-virtual {v6, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c9

    move v9, v10

    goto :goto_dd

    :sswitch_d4
    const-string v10, "exclude"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c9

    move v9, v1

    :goto_dd
    packed-switch v9, :pswitch_data_214

    .line 213
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 207
    :pswitch_e4
    if-nez v12, :cond_125

    .line 208
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 187
    :pswitch_ea
    const-string v9, "Taboola"

    invoke-virtual {v9, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_fc

    .line 188
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->shouldInstallTaboolaForSub()Z

    move-result v9

    if-eqz v9, :cond_125

    .line 189
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 191
    :cond_fc
    const-string v9, "DigitalTurbine"

    invoke-virtual {v9, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10e

    .line 192
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->shouldInstallDigitalTurbineForSub()Z

    move-result v9

    if-eqz v9, :cond_125

    .line 193
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 195
    :cond_10e
    const-string v9, "BRApps2"

    invoke-virtual {v9, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_120

    .line 196
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->shouldInstallBrapp()Z

    move-result v9

    if-eqz v9, :cond_125

    .line 197
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 200
    :cond_120
    if-eqz v12, :cond_125

    .line 201
    invoke-interface {p0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_125
    :goto_125
    goto :goto_13f

    .line 159
    .end local v6    # "clude":Ljava/lang/String;
    .end local v8    # "cludeValue":Ljava/lang/String;
    .end local v11    # "packageName":Ljava/lang/String;
    .end local v12    # "isContains":Z
    :pswitch_126
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v6

    if-lez v6, :cond_13c

    .line 160
    invoke-static {}, Lcom/moto/feature/Carrier;->getRegion()Ljava/lang/String;

    move-result-object v6

    .line 161
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v8

    .line 160
    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_13c

    move v10, v1

    goto :goto_13d

    :cond_13c
    nop

    :goto_13d
    move v4, v10

    .line 162
    nop

    .line 221
    :goto_13f
    nop

    .line 147
    .end local v7    # "name":Ljava/lang/String;
    :cond_140
    :goto_140
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6
    :try_end_144
    .catchall {:try_start_2f .. :try_end_144} :catchall_14b

    move v5, v6

    goto/16 :goto_24

    .line 231
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "regionIsMatched":Z
    .end local v5    # "type":I
    :cond_147
    :try_start_147
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_14a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_147 .. :try_end_14a} :catch_171
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_14a} :catch_155

    goto :goto_18c

    .line 141
    :catchall_14b
    move-exception v3

    :try_start_14c
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_14f
    .catchall {:try_start_14c .. :try_end_14f} :catchall_150

    goto :goto_154

    :catchall_150
    move-exception v4

    :try_start_151
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p1    # "xmlFile":Ljava/io/File;
    :goto_154
    throw v3
    :try_end_155
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_151 .. :try_end_155} :catch_171
    .catch Ljava/io/IOException; {:try_start_151 .. :try_end_155} :catch_155

    .line 233
    .end local v2    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "xmlFile":Ljava/io/File;
    :catch_155
    move-exception v2

    .line 234
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18d

    .line 231
    .end local v2    # "e":Ljava/io/IOException;
    :catch_171
    move-exception v2

    .line 232
    .local v2, "e":Lorg/xmlpull/v1/XmlPullParserException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "XmlPullParserException "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    .end local v2    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_18c
    nop

    .line 237
    :goto_18d
    const-string v2, "ro.boot.mem"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 238
    .local v2, "str":Ljava/lang/String;
    const-string v3, "_"

    .line 239
    .local v3, "ch":Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v1

    .line 240
    .local v4, "beginIndex":I
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 242
    .local v1, "res":Ljava/lang/String;
    const-string v5, "8"

    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "MotoLiveWallpaper3"

    if-nez v5, :cond_1b4

    .line 243
    invoke-interface {p0, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 246
    :cond_1b4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ram = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",resultSet = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    sget-boolean v5, Lcom/journey/system/JourneyDebugFeature;->DEBUG_CARRIER:Z

    if-eqz v5, :cond_1ee

    .line 249
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "resultSet = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_1ee
    return-void

    .line 139
    .end local v1    # "res":Ljava/lang/String;
    .end local v2    # "str":Ljava/lang/String;
    .end local v3    # "ch":Ljava/lang/String;
    .end local v4    # "beginIndex":I
    :cond_1ef
    :goto_1ef
    return-void

    :pswitch_data_1f0
    .packed-switch 0x2
        :pswitch_3c
        :pswitch_2d
    .end packed-switch

    :sswitch_data_1f8
    .sparse-switch
        -0x37b7d90c -> :sswitch_6e
        0x346425 -> :sswitch_64
    .end sparse-switch

    :pswitch_data_202
    .packed-switch 0x0
        :pswitch_126
        :pswitch_7c
    .end packed-switch

    :sswitch_data_20a
    .sparse-switch
        -0x4ebf2226 -> :sswitch_d4
        0x73c954a8 -> :sswitch_ca
    .end sparse-switch

    :pswitch_data_214
    .packed-switch 0x0
        :pswitch_ea
        :pswitch_e4
    .end packed-switch
.end method

.method private onChannelIdUpdatedLocked(Ljava/lang/String;)V
    .registers 23
    .param p1, "channelId"    # Ljava/lang/String;

    .line 598
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChannelIdUpdatedLocked, channelId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnPackageManagerServiceEx"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v2

    .line 600
    .local v2, "curId":Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3d

    .line 601
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onChannelIdUpdatedLocked, Skip: Id is not final, curId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    return-void

    .line 606
    :cond_3d
    const-string v4, "none"

    const-string v5, "ro.carrier"

    invoke-static {v5, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 609
    .local v4, "default_carrier":Ljava/lang/String;
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 610
    .local v6, "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 611
    .local v7, "powerSaveWhitelistPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 613
    .local v8, "notificationAllowedPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 616
    .local v9, "scanFilePaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v10, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v11, "enterprise_edition"

    const/4 v12, 0x0

    invoke-static {v10, v11, v12}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v10

    .line 618
    .local v10, "busnessEditionFlag":I
    const/4 v11, 0x1

    if-ne v10, v11, :cond_70

    .line 619
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->getInstalledDisableAppsForBusinessEdition()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 622
    :cond_70
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->hashCode()I

    move-result v13

    sparse-switch v13, :sswitch_data_416

    :cond_77
    goto/16 :goto_1db

    :sswitch_79
    const-string v11, "womco"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x1b

    goto/16 :goto_1dc

    :sswitch_85
    const-string v11, "womcl"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x17

    goto/16 :goto_1dc

    :sswitch_91
    const-string v11, "timbr"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x2

    goto/16 :goto_1dc

    :sswitch_9c
    const-string v11, "tigco"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x1a

    goto/16 :goto_1dc

    :sswitch_a8
    const-string v11, "tigca"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x15

    goto/16 :goto_1dc

    :sswitch_b4
    const-string v11, "tefmx"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x1c

    goto/16 :goto_1dc

    :sswitch_c0
    const-string v11, "tefla"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x13

    goto/16 :goto_1dc

    :sswitch_cc
    const-string v11, "tefes"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xe

    goto/16 :goto_1dc

    :sswitch_d8
    const-string v11, "tefec"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x7

    goto/16 :goto_1dc

    :sswitch_e3
    const-string v11, "tefco"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x5

    goto/16 :goto_1dc

    :sswitch_ee
    const-string v11, "tefbr"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x3

    goto/16 :goto_1dc

    :sswitch_f9
    const-string v11, "tefar"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x10

    goto/16 :goto_1dc

    :sswitch_105
    const-string v11, "retnp"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xa

    goto/16 :goto_1dc

    :sswitch_111
    const-string v11, "perar"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xf

    goto/16 :goto_1dc

    :sswitch_11d
    const-string v11, "oraeu"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x1e

    goto/16 :goto_1dc

    :sswitch_129
    const-string v11, "niipe"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x19

    goto/16 :goto_1dc

    :sswitch_135
    const-string v11, "entcl"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x18

    goto/16 :goto_1dc

    :sswitch_141
    const-string v11, "antel"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x12

    goto/16 :goto_1dc

    :sswitch_14d
    const-string v11, "amxbr"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    goto/16 :goto_1dc

    :sswitch_157
    const-string v12, "amxar"

    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_77

    move v12, v11

    goto/16 :goto_1dc

    :sswitch_162
    const-string v11, "vfeu"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xc

    goto/16 :goto_1dc

    :sswitch_16e
    const-string v11, "teflatest"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x14

    goto/16 :goto_1dc

    :sswitch_17a
    const-string v11, "tefectest"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x8

    goto :goto_1dc

    :sswitch_185
    const-string v11, "tefcotest"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x6

    goto :goto_1dc

    :sswitch_18f
    const-string v11, "tefbrtest"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/4 v12, 0x4

    goto :goto_1dc

    :sswitch_199
    const-string v11, "tefartest"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x11

    goto :goto_1dc

    :sswitch_1a4
    const-string v11, "windit"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x1d

    goto :goto_1dc

    :sswitch_1af
    const-string v11, "retsrilanka"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x9

    goto :goto_1dc

    :sswitch_1ba
    const-string v11, "pluspl"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xd

    goto :goto_1dc

    :sswitch_1c5
    const-string v11, "playpl"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0xb

    goto :goto_1dc

    :sswitch_1d0
    const-string v11, "openmx"

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    const/16 v12, 0x16

    goto :goto_1dc

    :goto_1db
    const/4 v12, -0x1

    :goto_1dc
    const-string v11, "com.taboola.ody"

    const-string v13, "retbr"

    const-string v14, "system/operator-app/priv-app/StubMotorolaClaro"

    const-string v15, "avaco"

    move-object/from16 v16, v2

    .end local v2    # "curId":Ljava/lang/String;
    .local v16, "curId":Ljava/lang/String;
    const-string v2, "system/operator-app/priv-app/Taboola"

    move/from16 v17, v10

    .end local v10    # "busnessEditionFlag":I
    .local v17, "busnessEditionFlag":I
    const-string v10, "com.motorola.spaces"

    const-string v1, "reteu"

    move-object/from16 v18, v3

    const-string v3, "product/operator-app/priv-app/DigitalTurbine"

    const-string v0, "com.aura.oobe.motorola"

    move-object/from16 v19, v14

    const-string v14, "com.inmobi.weather"

    move-object/from16 v20, v13

    const-string v13, "com.dti.motorola"

    packed-switch v12, :pswitch_data_494

    goto/16 :goto_362

    .line 773
    :pswitch_201
    const-string v0, "product/overlay/MotoLauncherLayoutOraeu"

    invoke-interface {v9, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 774
    goto/16 :goto_362

    .line 765
    :pswitch_208
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_362

    .line 766
    const-string v1, "system/operator-app/priv-app/MDIP"

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 767
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 768
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 769
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 761
    :pswitch_21e
    invoke-interface {v6, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 762
    goto/16 :goto_362

    .line 756
    :pswitch_223
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 757
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 748
    :pswitch_22e
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 749
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 750
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 751
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 752
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 743
    :pswitch_242
    const-string v0, "openpe"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 744
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 738
    :pswitch_24f
    const-string v0, "opencl"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 739
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 729
    :pswitch_25c
    const-string v0, "null"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "altmx"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 731
    const-string v0, "system/operator-app/priv-app/IronSource"

    invoke-interface {v9, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 721
    :pswitch_271
    const-string v0, "openpub"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 722
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 723
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 724
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 710
    :pswitch_284
    const-string v0, "retar"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 711
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 712
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 713
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 714
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 701
    :pswitch_29a
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_362

    .line 702
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 703
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 704
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 694
    :pswitch_2ab
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_362

    .line 695
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 696
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 697
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 687
    :pswitch_2bc
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_362

    .line 688
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 689
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 690
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 675
    :pswitch_2cd
    const-string v2, "retapac"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d8

    .line 676
    invoke-interface {v6, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 679
    :cond_2d8
    :pswitch_2d8
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_362

    .line 680
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 681
    invoke-interface {v6, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 682
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 683
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_362

    .line 667
    :pswitch_2ec
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 668
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 669
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 670
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_362

    .line 656
    :pswitch_2fc
    move-object/from16 v1, v20

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_362

    .line 657
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 658
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 659
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 660
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_362

    .line 646
    :pswitch_311
    move-object/from16 v1, v20

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_328

    .line 647
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 648
    invoke-interface {v7, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 649
    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 650
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 651
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 653
    :cond_328
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadLauncherFolderAppTrayRRO()V

    .line 654
    goto :goto_362

    .line 622
    :pswitch_32c
    move-object/from16 v1, v19

    goto :goto_339

    .line 626
    :pswitch_32f
    const-string v1, "system/preloadapp/operator-app/app/instagram"

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 628
    move-object/from16 v1, v19

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 631
    :goto_339
    const-string v2, "system/operator-app/priv-app/ChromeHomePageProviderMoto"

    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 632
    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 633
    const-string v1, "product/operator-app/priv-app/DigitalTurbineAmx"

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 634
    const-string v1, "product/operator-app/priv-app/OneWeatherAmx"

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 635
    invoke-interface {v6, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 636
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 637
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 638
    const-string v0, "com.dti.amx"

    invoke-interface {v7, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 639
    invoke-interface {v8, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 640
    const-string v0, "com.claroColombia.contenedor"

    invoke-interface {v8, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 641
    nop

    .line 779
    :cond_362
    :goto_362
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/android/server/pm/TnPackageManagerServiceEx;->checkOraeuRRO(Ljava/util/Set;)V

    .line 781
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_389

    .line 782
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChannelIdUpdatedLocked, notificationAllowedPackages="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v18

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    invoke-direct {v0, v8}, Lcom/android/server/pm/TnPackageManagerServiceEx;->addNotificationAllowedPackages(Ljava/util/Set;)V

    goto :goto_38b

    .line 781
    :cond_389
    move-object/from16 v2, v18

    .line 787
    :goto_38b
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3aa

    .line 788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChannelIdUpdatedLocked, powerSaveWhitelistPackages="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-direct {v0, v7}, Lcom/android/server/pm/TnPackageManagerServiceEx;->addPowerSaveWhitelistPackages(Ljava/util/Set;)V

    .line 793
    :cond_3aa
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d0

    .line 794
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChannelIdUpdatedLocked, scanFilePaths="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, v9}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 799
    :cond_3d0
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3f6

    .line 800
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChannelIdUpdatedLocked, disabledPackages="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v6}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 803
    :cond_3f6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChannelIdUpdatedLocked - check MccMnc for channelId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->checkSimState(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 805
    return-void

    nop

    :sswitch_data_416
    .sparse-switch
        -0x3c3c368b -> :sswitch_1d0
        -0x3ac163d0 -> :sswitch_1c5
        -0x3ab862ea -> :sswitch_1ba
        -0x3032675a -> :sswitch_1af
        -0x2ef424cd -> :sswitch_1a4
        -0x15689368 -> :sswitch_199
        -0x13b3bac9 -> :sswitch_18f
        -0x122928ad -> :sswitch_185
        -0xf68917b -> :sswitch_17a
        -0x392d424 -> :sswitch_16e
        0x372f60 -> :sswitch_162
        0x58a42fd -> :sswitch_157
        0x58a431c -> :sswitch_14d
        0x58aa8ce -> :sswitch_141
        0x5c30694 -> :sswitch_135
        0x63f6c83 -> :sswitch_129
        0x6517c0e -> :sswitch_11d
        0x659ea0e -> :sswitch_111
        0x6762223 -> :sswitch_105
        0x6921b06 -> :sswitch_f9
        0x6921b25 -> :sswitch_ee
        0x6921b41 -> :sswitch_e3
        0x6921b73 -> :sswitch_d8
        0x6921b83 -> :sswitch_cc
        0x6921c4a -> :sswitch_c0
        0x6921c80 -> :sswitch_b4
        0x693f070 -> :sswitch_a8
        0x693f07e -> :sswitch_9c
        0x69406e8 -> :sswitch_91
        0x6c107be -> :sswitch_85
        0x6c107c1 -> :sswitch_79
    .end sparse-switch

    :pswitch_data_494
    .packed-switch 0x0
        :pswitch_32f
        :pswitch_32c
        :pswitch_311
        :pswitch_311
        :pswitch_2fc
        :pswitch_2ec
        :pswitch_2ec
        :pswitch_2ec
        :pswitch_2ec
        :pswitch_2cd
        :pswitch_2cd
        :pswitch_2d8
        :pswitch_2bc
        :pswitch_2ab
        :pswitch_29a
        :pswitch_284
        :pswitch_284
        :pswitch_284
        :pswitch_271
        :pswitch_271
        :pswitch_271
        :pswitch_271
        :pswitch_25c
        :pswitch_24f
        :pswitch_24f
        :pswitch_242
        :pswitch_22e
        :pswitch_223
        :pswitch_21e
        :pswitch_208
        :pswitch_201
    .end packed-switch
.end method

.method private onChannelIdUpdatedLockedSpecial()V
    .registers 8

    .line 823
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 824
    .local v0, "powerSaveWhitelistPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 826
    .local v1, "notificationAllowedPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelIdOrRoCarrier()Ljava/lang/String;

    move-result-object v2

    .line 829
    .local v2, "default_carrier":Ljava/lang/String;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 830
    .local v3, "scanFilePaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sget-object v4, Lcom/moto/feature/Carrier;->TABOOLA_SUB_KNOWN_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 831
    const-string v4, "system/operator-app/priv-app/Taboola"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 833
    :cond_20
    sget-object v4, Lcom/moto/feature/Carrier;->DT_SUB_KNOWN_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 834
    const-string v4, "product/operator-app/priv-app/DigitalTurbine"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 835
    const-string v4, "com.dti.motorola"

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 836
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 840
    :cond_35
    const-string v4, "persist.sys.sub_channel_id_unknown"

    const-string v5, "unknown"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 843
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    const-string v5, "TnPackageManagerServiceEx"

    if-nez v4, :cond_64

    .line 844
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onChannelIdUpdatedLockedSpecial, scanFilePaths="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-object v4, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    new-instance v6, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 848
    :cond_64
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_83

    .line 849
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onChannelIdUpdatedLocked, notificationAllowedPackages="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    invoke-direct {p0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->addNotificationAllowedPackages(Ljava/util/Set;)V

    .line 854
    :cond_83
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a2

    .line 855
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onChannelIdUpdatedLocked, powerSaveWhitelistPackages="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    invoke-direct {p0, v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->addPowerSaveWhitelistPackages(Ljava/util/Set;)V

    .line 860
    :cond_a2
    return-void
.end method

.method private onKeyguardUnlocked()V
    .registers 5

    .line 1014
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start scanAfterBoot now, count = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1015
    :goto_1e
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_50

    .line 1017
    :try_start_26
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRunnablesAfterUnlock:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_33
    .catch Ljava/lang/InterruptedException; {:try_start_26 .. :try_end_33} :catch_34

    goto :goto_4f

    .line 1018
    :catch_34
    move-exception v0

    .line 1019
    .local v0, "e":Ljava/lang/InterruptedException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InterruptedException e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1020
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_4f
    goto :goto_1e

    .line 1022
    :cond_50
    return-void
.end method

.method private preloadFramewrokRRO()V
    .registers 9

    .line 1569
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1570
    .local v0, "mOverlayManager":Landroid/content/om/IOverlayManager;
    const-string v1, "com.android.internal.display.cutout.lagos.ovelay"

    .line 1571
    .local v1, "lagosFWPackageName":Ljava/lang/String;
    const-string v2, "com.android.internal.display.cutout.lagoslite.ovelay"

    .line 1572
    .local v2, "lagosliteFWPackage":Ljava/lang/String;
    move-object v3, v1

    .line 1573
    .local v3, "packageName":Ljava/lang/String;
    const-string v4, "ro.sf.lcd_density"

    const-string v5, "400"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1574
    .local v4, "lcd_density":Ljava/lang/String;
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1f

    .line 1575
    move-object v3, v1

    goto :goto_20

    .line 1577
    :cond_1f
    move-object v3, v2

    .line 1579
    :goto_20
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "preloadFramewrokRRO,lcd_density ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", packageName = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TnPackageManagerServiceEx"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1580
    iget-object v5, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v5, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_57

    .line 1582
    const/4 v5, -0x2

    :try_start_4b
    invoke-interface {v0, v3, v5}, Landroid/content/om/IOverlayManager;->setEnabledExclusiveInCategory(Ljava/lang/String;I)Z
    :try_end_4e
    .catch Ljava/lang/SecurityException; {:try_start_4b .. :try_end_4e} :catch_4f
    .catch Ljava/lang/IllegalStateException; {:try_start_4b .. :try_end_4e} :catch_4f
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_4e} :catch_4f

    .line 1585
    goto :goto_57

    .line 1583
    :catch_4f
    move-exception v5

    .line 1584
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "preloadFramewrokRRO"

    const-string v7, "Error enabling overlay."

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1587
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_57
    :goto_57
    return-void
.end method

.method private preloadLauncherAppLinesRro()V
    .registers 8

    .line 1526
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1527
    .local v0, "mOverlayManager":Landroid/content/om/IOverlayManager;
    const-string v1, "com.motorola.android.launcher.overlay.applabeltwolines"

    .line 1529
    .local v1, "packageNameAppLabel":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v2

    .line 1530
    .local v2, "curId":Ljava/lang/String;
    invoke-direct {p0, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->supportLauncherLabelTwoLines(Ljava/lang/String;)Z

    move-result v3

    .line 1532
    .local v3, "enable":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "preloadLauncherAppLinesRro enable="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", curId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TnPackageManagerServiceEx"

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1534
    iget-object v4, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    const-string v5, "com.motorola.android.launcher.overlay.applabeltwolines"

    invoke-static {v4, v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 1536
    const/4 v4, -0x2

    :try_start_41
    invoke-interface {v0, v5, v3, v4}, Landroid/content/om/IOverlayManager;->setEnabled(Ljava/lang/String;ZI)Z
    :try_end_44
    .catch Ljava/lang/SecurityException; {:try_start_41 .. :try_end_44} :catch_45
    .catch Ljava/lang/IllegalStateException; {:try_start_41 .. :try_end_44} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_44} :catch_45

    .line 1539
    goto :goto_4d

    .line 1537
    :catch_45
    move-exception v4

    .line 1538
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "------lly"

    const-string v6, "Error enabling overlay."

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1541
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_4d
    :goto_4d
    return-void
.end method

.method private preloadLauncherConfigOraeuRRO()V
    .registers 3

    .line 1444
    const-string v0, "com.motorola.launcherconfig.layout.overlay.oraeu"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "oraeu"

    invoke-direct {p0, v1, v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->enablePackagesRRO(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1445
    return-void
.end method

.method private preloadLauncherFolderAppTrayRRO()V
    .registers 8

    .line 1404
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1405
    .local v0, "mOverlayManager":Landroid/content/om/IOverlayManager;
    const-string v1, "com.motorola.launcher3.overlay.vivo.apptray"

    .line 1407
    .local v1, "packageNameFolderAppTray":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v2

    .line 1408
    .local v2, "curId":Ljava/lang/String;
    const-string v3, "tefbr"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    .line 1410
    .local v3, "enable":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "LauncherFolderAppTrayRRO enable="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", curId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TnPackageManagerServiceEx"

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1412
    iget-object v4, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    const-string v5, "com.motorola.launcher3.overlay.vivo.apptray"

    invoke-static {v4, v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 1414
    const/4 v4, -0x2

    :try_start_43
    invoke-interface {v0, v5, v3, v4}, Landroid/content/om/IOverlayManager;->setEnabled(Ljava/lang/String;ZI)Z
    :try_end_46
    .catch Ljava/lang/SecurityException; {:try_start_43 .. :try_end_46} :catch_47
    .catch Ljava/lang/IllegalStateException; {:try_start_43 .. :try_end_46} :catch_47
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_46} :catch_47

    .line 1417
    goto :goto_4f

    .line 1415
    :catch_47
    move-exception v4

    .line 1416
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "------lly"

    const-string v6, "Error enabling overlay."

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1419
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_4f
    :goto_4f
    return-void
.end method

.method private preloadOOBERRO()V
    .registers 9

    .line 1383
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1384
    .local v0, "mOverlayManager":Landroid/content/om/IOverlayManager;
    const-string v1, "com.google.android.setupwizardstrings.overlay"

    .line 1385
    .local v1, "packageNameSingleSIM":Ljava/lang/String;
    const-string v2, "com.google.android.setupwizardstrings.overlay.DS"

    .line 1387
    .local v2, "packageNameDualSIM":Ljava/lang/String;
    move-object v3, v2

    .line 1388
    .local v3, "packageName":Ljava/lang/String;
    const-string v4, "persist.radio.multisim.config"

    const-string v5, "dsds"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ss"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    .line 1390
    .local v4, "isMultiSim":Z
    if-nez v4, :cond_22

    .line 1391
    move-object v3, v1

    .line 1393
    :cond_22
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "preloadOOBERRO,isMultiSim ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", packageName = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TnPackageManagerServiceEx"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1395
    iget-object v5, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v5, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_59

    .line 1397
    const/4 v5, -0x2

    :try_start_4d
    invoke-interface {v0, v3, v5}, Landroid/content/om/IOverlayManager;->setEnabledExclusiveInCategory(Ljava/lang/String;I)Z
    :try_end_50
    .catch Ljava/lang/SecurityException; {:try_start_4d .. :try_end_50} :catch_51
    .catch Ljava/lang/IllegalStateException; {:try_start_4d .. :try_end_50} :catch_51
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_50} :catch_51

    .line 1400
    goto :goto_59

    .line 1398
    :catch_51
    move-exception v5

    .line 1399
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "------lly"

    const-string v7, "Error enabling overlay."

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1402
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_59
    :goto_59
    return-void
.end method

.method private preloadwallpaperRRO()V
    .registers 10

    .line 1343
    const-string v0, "overlay"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object v0

    .line 1344
    .local v0, "mOverlayManager":Landroid/content/om/IOverlayManager;
    const-string v1, "com.motorola.launcher3config.lagosliteoverlay"

    .line 1345
    .local v1, "lagosLitePackageName":Ljava/lang/String;
    const-string v2, "com.motorola.launcher3config.lagospoweroverlay"

    .line 1347
    .local v2, "lagosPowerPackageName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1349
    .local v3, "packageName":Ljava/lang/String;
    const-string v4, "ro.product.device"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1350
    .local v4, "device":Ljava/lang/String;
    const-string v5, "ro.boot.chg_power"

    invoke-static {v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1352
    .local v5, "power":Ljava/lang/String;
    const-string v6, "preloadwallpaperRRO"

    if-eqz v4, :cond_8e

    if-nez v5, :cond_22

    goto :goto_8e

    .line 1357
    :cond_22
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "device ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", power = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    const-string v7, "lagos"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4c

    .line 1360
    move-object v3, v1

    goto :goto_5d

    .line 1361
    :cond_4c
    const-string v7, "lagos_old"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5d

    .line 1362
    const-string v7, "33"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5d

    .line 1363
    move-object v3, v2

    .line 1367
    :cond_5d
    :goto_5d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "packageName = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    if-eqz v3, :cond_8d

    .line 1370
    iget-object v7, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v7, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8d

    .line 1372
    const/4 v7, -0x2

    :try_start_7e
    invoke-interface {v0, v3, v7}, Landroid/content/om/IOverlayManager;->setEnabledExclusiveInCategory(Ljava/lang/String;I)Z
    :try_end_81
    .catch Ljava/lang/SecurityException; {:try_start_7e .. :try_end_81} :catch_82
    .catch Ljava/lang/IllegalStateException; {:try_start_7e .. :try_end_81} :catch_82
    .catch Landroid/os/RemoteException; {:try_start_7e .. :try_end_81} :catch_82

    .line 1376
    goto :goto_8d

    .line 1373
    :catch_82
    move-exception v7

    .line 1374
    .local v7, "e":Ljava/lang/Exception;
    const-string v8, "Error enabling overlay."

    invoke-static {v6, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1375
    const-string v6, "------lly"

    invoke-static {v6, v8, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1379
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_8d
    :goto_8d
    return-void

    .line 1353
    :cond_8e
    :goto_8e
    const-string v7, "getDevice error "

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    return-void
.end method

.method private registerBusinessEditionChange()V
    .registers 3

    .line 502
    new-instance v0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mMotoSettingObserver:Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;

    .line 503
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mMotoSettingObserver:Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->register(Landroid/content/ContentResolver;)V

    .line 504
    return-void
.end method

.method private scanFactoryAppDirLI(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 14
    .param p1, "defParseFlags"    # I
    .param p2, "scanFlags"    # I
    .param p3, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p4, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 562
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v0}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v0

    .line 563
    .local v0, "initAppsHelper":Lcom/android/server/pm/InitAppsHelper;
    new-instance v2, Ljava/io/File;

    .line 564
    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    const-string v3, "factory-app/priv-app"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    or-int/lit8 v3, p1, 0x10

    const/high16 v8, 0x10000

    or-int v1, p2, v8

    const/high16 v4, 0x20000

    or-int/2addr v4, v1

    .line 563
    const/4 v7, 0x0

    move-object v1, v0

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 568
    new-instance v2, Ljava/io/File;

    .line 569
    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    const-string v3, "factory-app/app"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    or-int/lit8 v3, p1, 0x10

    or-int v4, p2, v8

    .line 568
    move-object v1, v0

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 572
    return-void
.end method

.method private sendBroadcastToSettings(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "channelId"    # Ljava/lang/String;

    .line 587
    sget-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_4028:Z

    if-eqz v0, :cond_1f

    .line 588
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.settings.Actions.CHANNEL_ID_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 589
    .local v0, "broadcast":Landroid/content/Intent;
    const-string v1, "com.android.settings"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 590
    const-string v1, "curChannel"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 591
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 592
    const-string v1, "TnPackageManagerServiceEx"

    const-string v2, "sendBroadcast to Settings"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    .end local v0    # "broadcast":Landroid/content/Intent;
    :cond_1f
    return-void
.end method

.method private setDemoModePermission()V
    .registers 6

    .line 1677
    const-string v0, "USER_SETUP_COMPLETE begin"

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1678
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1679
    const-string v2, "user_setup_complete"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mFirstBootObserverUserSetupComplete:Landroid/database/ContentObserver;

    .line 1678
    const/4 v4, 0x1

    invoke-virtual {v0, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1684
    const-string v0, "USER_SETUP_COMPLETE end"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1685
    return-void
.end method

.method private static shouldInstallBrapp()Z
    .registers 5

    .line 308
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v0

    .line 309
    .local v0, "carrier":Ljava/lang/String;
    const-string v1, "retbr;timbr;tefbr;openmx"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    .line 310
    return v2

    .line 312
    :cond_e
    const-string v1, "persist.sys.channel_id_brapp"

    const-string v3, ""

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 313
    .local v1, "channelBrapp":Ljava/lang/String;
    const-string v4, "ro.carrier"

    invoke-static {v4, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "altmx"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 314
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 315
    return v2

    .line 318
    :cond_2b
    const/4 v2, 0x0

    return v2
.end method

.method private static shouldInstallDigitalTurbineForSub()Z
    .registers 5

    .line 287
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelIdOrRoCarrier()Ljava/lang/String;

    move-result-object v0

    .line 288
    .local v0, "channelIdOrRoCarrier":Ljava/lang/String;
    sget-object v1, Lcom/moto/feature/Carrier;->DT_DEFAULT_INSTALL_CARRIER:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    .line 289
    return v2

    .line 291
    :cond_e
    const-string v1, "persist.sys.sub_channel_id_unknown"

    const-string v3, ""

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 292
    .local v1, "sub_channel":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1e

    .line 293
    return v4

    .line 295
    :cond_1e
    const-string v3, "retbr"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    const-string v3, "unknown;timbr;tefbr;tefbrtest;dttest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7e

    .line 296
    :cond_2e
    const-string v3, "avaco"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    const-string v3, "unknown;tefco;tigco;tefcotest;tefec;tefectest;dttest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7e

    .line 297
    :cond_3e
    const-string v3, "retar"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    const-string v3, "unknown;perar;tefar;tefartest;dttest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7e

    .line 298
    :cond_4e
    const-string v3, "openpub"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e

    const-string v3, "unknown;antel;tefla;teflatest;tigca;dttest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7e

    .line 299
    :cond_5e
    const-string v3, "reteu"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6e

    const-string v3, "tefestest;o2detest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7e

    .line 300
    :cond_6e
    const-string v3, "retgb"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7f

    const-string v3, "o2gbtest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 301
    :cond_7e
    return v2

    .line 303
    :cond_7f
    return v4
.end method

.method private static shouldInstallTaboolaForSub()Z
    .registers 6

    .line 256
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelIdOrRoCarrier()Ljava/lang/String;

    move-result-object v0

    .line 257
    .local v0, "channelIdOrRoCarrier":Ljava/lang/String;
    sget-object v1, Lcom/moto/feature/Carrier;->TABOOLA_DEFAULT_INSTALL_CARRIER:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    .line 258
    return v2

    .line 261
    :cond_e
    const-string v1, "persist.sys.sub_channel_id_unknown"

    const-string v3, ""

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 262
    .local v1, "sub_channel":Ljava/lang/String;
    const-string v3, "retapac"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_32

    .line 263
    const-string v3, "retsrilanka"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 264
    const-string v3, "retnp"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_31

    .line 267
    :cond_30
    return v2

    .line 265
    :cond_31
    :goto_31
    return v4

    .line 270
    :cond_32
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 271
    return v4

    .line 273
    :cond_39
    const-string v3, "retar"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "unknown"

    if-eqz v3, :cond_49

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_95

    .line 274
    :cond_49
    const-string v3, "openla"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_95

    .line 275
    :cond_57
    const-string v3, "openpub"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_95

    .line 276
    :cond_65
    const-string v3, "opencl"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_75

    const-string v3, "unknown;womcl;entcl"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_95

    .line 277
    :cond_75
    const-string v3, "openpe"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_85

    const-string v3, "unknown;niipe"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_95

    .line 278
    :cond_85
    const-string v3, "avaco"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_96

    const-string v3, "unknown;tigco;womco"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_96

    .line 279
    :cond_95
    return v2

    .line 282
    :cond_96
    return v4
.end method

.method private startScanMcc()V
    .registers 5

    .line 1025
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/pm/TnPackageManagerServiceEx$5;

    invoke-direct {v1, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$5;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1033
    return-void
.end method

.method private startWaitChannelChange()V
    .registers 6

    .line 865
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/pm/TnPackageManagerServiceEx$1;

    invoke-direct {v1, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$1;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.motorola.cce.Actions.CCE_CHANNEL_ID_UPDATED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 918
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/pm/TnPackageManagerServiceEx$2;

    invoke-direct {v1, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$2;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v4, "com.motorola.cce.Actions.CCE_CHANNEL_ID_READY"

    invoke-direct {v2, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 947
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/pm/TnPackageManagerServiceEx$3;

    invoke-direct {v1, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$3;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v4, "com.motorola.cce.Actions.CCE_SUB_CHANNEL_ID_READY"

    invoke-direct {v2, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 976
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 977
    const-string v1, "sub_channel_id"

    invoke-static {v1}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Lcom/android/server/pm/TnPackageManagerServiceEx$4;

    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, p0, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx$4;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/os/Handler;)V

    .line 976
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1009
    return-void
.end method

.method private supportLauncherLabelTwoLines(Ljava/lang/String;)Z
    .registers 10
    .param p1, "carrierId"    # Ljava/lang/String;

    .line 1548
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 1549
    :cond_8
    const-string v0, "amx"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    const-string v3, "TnPackageManagerServiceEx"

    if-eqz v0, :cond_2a

    .line 1550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PAI Home - launcher 2 line label for start with amx, carrier: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1551
    return v2

    .line 1553
    :cond_2a
    invoke-static {}, Lcom/moto/feature/Carrier;->isLATAM_Region()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 1554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PAI Home - launcher 2 line label for isLATAM_Region, carrier: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    return v2

    .line 1557
    :cond_47
    sget-object v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->LAUNCHER_TWO_LINES_LABEL_CARRIERS:[Ljava/lang/String;

    array-length v4, v0

    move v5, v1

    :goto_4b
    if-ge v5, v4, :cond_6f

    aget-object v6, v0, v5

    .line 1558
    .local v6, "s":Ljava/lang/String;
    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6c

    .line 1559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PAI Home - launcher 2 line label for carrier : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1560
    return v2

    .line 1557
    .end local v6    # "s":Ljava/lang/String;
    :cond_6c
    add-int/lit8 v5, v5, 0x1

    goto :goto_4b

    .line 1563
    :cond_6f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PAI Home - launcher 1 line label for carrier : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1564
    return v1
.end method

.method private tryGetMccMncScan()V
    .registers 5

    .line 1085
    new-instance v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;

    invoke-direct {v0, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$6;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    .line 1209
    .local v0, "r":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1210
    return-void
.end method

.method private uninstallBrappForSomeChannel(Ljava/lang/String;)V
    .registers 6
    .param p1, "curChannel"    # Ljava/lang/String;

    .line 808
    const-string v0, "ro.carrier"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 809
    .local v0, "roCarrier":Ljava/lang/String;
    const-string v1, "altmx"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 810
    const-string v1, "openmx"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    .line 811
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 812
    .local v1, "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v2, "com.motorola.brapps"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 813
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4a

    .line 814
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "uninstallBrappForSomeChannel, disabledPackages="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnPackageManagerServiceEx"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 819
    .end local v1    # "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_4a
    return-void
.end method


# virtual methods
.method public getNotificationAllowedList()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1334
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mNotificationAllowedSet:Ljava/util/Set;

    return-object v0
.end method

.method public getPowerSaveWhitelist()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1339
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPowerSaveWhitelistSet:Ljava/util/Set;

    return-object v0
.end method

.method public initPreload()V
    .registers 3

    .line 331
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mIncludedSet:Ljava/util/Set;

    sget-object v1, Lcom/android/server/pm/TnPackageManagerServiceEx;->CONFIG_FILE_INCLUDED_DIR:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->loadSetFromXml(Ljava/util/Set;Ljava/io/File;)V

    .line 333
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRemovableSet:Ljava/util/Set;

    sget-object v1, Lcom/android/server/pm/TnPackageManagerServiceEx;->CONFIG_FILE_REMOVABLE_PKG:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->loadSetFromXml(Ljava/util/Set;Ljava/io/File;)V

    .line 335
    return-void
.end method

.method public isInclude(Ljava/io/File;)Z
    .registers 7
    .param p1, "file"    # Ljava/io/File;

    .line 362
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "operator-app"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_e

    return v1

    .line 363
    :cond_e
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".apk"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2c

    .line 364
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    .line 365
    :cond_2c
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_30
    nop

    .line 366
    .local v0, "fileName":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mIncludedSet:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8f

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mIncludedSet:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8f

    .line 367
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "PayJoyAccess"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v4, "TnPackageManagerServiceEx"

    if-eqz v2, :cond_72

    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isDynamicPayJoyAccessEnabled()Z

    move-result v2

    if-nez v2, :cond_72

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "@@@ PayJoyAccess###scan "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " which is NOT include since the dynamic/RPMB flag is 0!!!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    return v3

    .line 371
    :cond_72
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "scan "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " which is include"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    return v1

    .line 375
    :cond_8f
    return v3
.end method

.method public mergeRemovableSystemAppList(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 325
    .local p1, "list":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mRemovableSet:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 326
    return-void
.end method

.method public onPackagedChangedForXts(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 1610
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " ,packageName = "

    const-string v2, "GtsCtsTestFlagChangeNotificationController"

    const-string v3, "persist.sys.is_test_mode"

    if-eqz v0, :cond_47

    invoke-direct {p0, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isGtsCtsPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 1611
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mInstalledGtsCtsPackageNames:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1612
    const/4 v0, 0x0

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_8c

    .line 1613
    const-string v0, "true"

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1614
    invoke-static {}, Landroid/os/SystemProperties;->reportSyspropChanged()V

    .line 1615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPackageChanged, persist.sys.is_test_mode=true, action = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8c

    .line 1617
    :cond_47
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-direct {p0, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isGtsCtsPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 1618
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mInstalledGtsCtsPackageNames:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 1619
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mInstalledGtsCtsPackageNames:Ljava/util/HashSet;

    if-eqz v0, :cond_8c

    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mInstalledGtsCtsPackageNames:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-nez v0, :cond_8c

    .line 1620
    const-string v0, "false"

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1621
    invoke-static {}, Landroid/os/SystemProperties;->reportSyspropChanged()V

    .line 1622
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPackageChanged, persist.sys.is_test_mode=false, action = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1625
    :cond_8c
    :goto_8c
    return-void
.end method

.method public preloadRRO()V
    .registers 1

    .line 1325
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadOOBERRO()V

    .line 1326
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadFramewrokRRO()V

    .line 1327
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadLauncherFolderAppTrayRRO()V

    .line 1328
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadLauncherAppLinesRro()V

    .line 1329
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->preloadwallpaperRRO()V

    .line 1330
    return-void
.end method

.method public scanOemAppDirLI(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 53
    .param p1, "defParseFlags"    # I
    .param p2, "scanFlags"    # I
    .param p3, "packageParser"    # Lcom/android/internal/pm/parsing/PackageParser2;
    .param p4, "executorService"    # Ljava/util/concurrent/ExecutorService;

    .line 382
    move-object/from16 v0, p0

    new-instance v11, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    const-string v9, "operator-app/app"

    invoke-direct {v11, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 383
    .local v11, "carrierSystemAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v10

    or-int/lit8 v12, p1, 0x10

    const/high16 v17, 0x10000

    or-int v13, p2, v17

    const/16 v16, 0x0

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    invoke-virtual/range {v10 .. v16}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 390
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v2

    const-string v10, "operator-app/priv-app"

    invoke-direct {v1, v2, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v19, v1

    .line 391
    .local v19, "carrierSystemPrivAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v18

    or-int/lit8 v20, p1, 0x10

    or-int v1, p2, v17

    const/high16 v12, 0x20000

    or-int v21, v1, v12

    const/16 v24, 0x0

    move-object/from16 v22, p3

    move-object/from16 v23, p4

    invoke-virtual/range {v18 .. v24}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 400
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    const-string v3, "preloadapp/app"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 401
    .local v2, "carrierSystemPreloadAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v1

    or-int/lit8 v3, p1, 0x10

    const/4 v7, 0x0

    move/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 407
    new-instance v4, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v1

    const-string v3, "preloadapp/operator-app/app"

    invoke-direct {v4, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 408
    .local v4, "carrierSystemPreloadAppDir2":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v3

    or-int/lit8 v5, p1, 0x10

    const/4 v1, 0x0

    move/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object v13, v9

    move-object v9, v1

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 416
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getSystemExtDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v1, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v21, v1

    .line 417
    .local v21, "carrierSystemExtAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v20

    or-int/lit8 v22, p1, 0x10

    or-int v1, p2, v17

    const/high16 v3, 0x200000

    or-int v23, v1, v3

    const/16 v26, 0x0

    move-object/from16 v24, p3

    move-object/from16 v25, p4

    invoke-virtual/range {v20 .. v26}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 425
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getSystemExtDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v1, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v28, v1

    .line 426
    .local v28, "carrierSystemExtPrivAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v27

    or-int/lit8 v29, p1, 0x10

    or-int v1, p2, v17

    or-int/2addr v1, v3

    or-int v30, v1, v12

    const/16 v33, 0x0

    move-object/from16 v31, p3

    move-object/from16 v32, p4

    invoke-virtual/range {v27 .. v33}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 436
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getProductDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v1, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v35, v1

    .line 437
    .local v35, "carrierProductAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v34

    or-int/lit8 v36, p1, 0x10

    or-int v1, p2, v17

    const/high16 v3, 0x100000

    or-int v37, v1, v3

    const/16 v40, 0x0

    move-object/from16 v38, p3

    move-object/from16 v39, p4

    invoke-virtual/range {v34 .. v40}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 445
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getProductDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v1, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v42, v1

    .line 446
    .local v42, "carrierProductPrivAppDir":Ljava/io/File;
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v1}, Lcom/android/server/pm/ITnPackageManagerInner;->getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;

    move-result-object v41

    or-int/lit8 v43, p1, 0x10

    or-int v1, p2, v17

    or-int/2addr v1, v3

    or-int v44, v1, v12

    const/16 v47, 0x0

    move-object/from16 v45, p3

    move-object/from16 v46, p4

    invoke-virtual/range {v41 .. v47}, Lcom/android/server/pm/InitAppsHelper;->scanDirTracedLI(Ljava/io/File;IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Lcom/android/server/pm/ApexManager$ActiveApexInfo;)V

    .line 456
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->isInFactoryMode()Z

    move-result v1

    if-eqz v1, :cond_111

    .line 457
    invoke-direct/range {p0 .. p4}, Lcom/android/server/pm/TnPackageManagerServiceEx;->scanFactoryAppDirLI(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V

    .line 460
    :cond_111
    return-void
.end method

.method public systemReady()V
    .registers 4

    .line 466
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mPmsInner:Lcom/android/server/pm/ITnPackageManagerInner;

    invoke-interface {v0}, Lcom/android/server/pm/ITnPackageManagerInner;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    .line 468
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 469
    .local v0, "keyguardManager":Landroid/app/KeyguardManager;
    if-nez v0, :cond_1c

    .line 470
    const-string v1, "TnPackageManagerServiceEx"

    const-string v2, "mKeyguardManager is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    return-void

    .line 474
    :cond_1c
    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v2, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V

    .line 485
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->startWaitChannelChange()V

    .line 487
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->startScanMcc()V

    .line 490
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->registerBusinessEditionChange()V

    .line 494
    invoke-direct {p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->setDemoModePermission()V

    .line 497
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->checkOraeuRRO(Ljava/util/Set;)V

    .line 498
    return-void
.end method
