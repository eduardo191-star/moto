.class public Lcom/android/server/pm/PackageArchiver;
.super Ljava/lang/Object;
.source "PackageArchiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/PackageArchiver$UnarchiveIntentSender;,
        Lcom/android/server/pm/PackageArchiver$FixedSizeBitmapDrawable;
    }
.end annotation


# static fields
.field private static final ACTION_UNARCHIVE_DIALOG:Ljava/lang/String; = "com.android.intent.action.UNARCHIVE_DIALOG"

.field private static final ACTION_UNARCHIVE_ERROR_DIALOG:Ljava/lang/String; = "com.android.intent.action.UNARCHIVE_ERROR_DIALOG"

.field private static final ARCHIVE_ICONS_DIR:Ljava/lang/String; = "package_archiver"

.field private static final DEBUG:Z = true

.field private static final DEFAULT_UNARCHIVE_FOREGROUND_TIMEOUT_MS:I = 0x1d4c0

.field private static final EXTRA_INSTALLER_PACKAGE_NAME:Ljava/lang/String; = "com.android.content.pm.extra.UNARCHIVE_INSTALLER_PACKAGE_NAME"

.field private static final EXTRA_INSTALLER_TITLE:Ljava/lang/String; = "com.android.content.pm.extra.UNARCHIVE_INSTALLER_TITLE"

.field private static final EXTRA_REQUIRED_BYTES:Ljava/lang/String; = "com.android.content.pm.extra.UNARCHIVE_EXTRA_REQUIRED_BYTES"

.field public static final EXTRA_UNARCHIVE_INTENT_SENDER:Ljava/lang/String; = "android.content.pm.extra.UNARCHIVE_INTENT_SENDER"

.field private static final OPACITY_LAYER_FILTER:Landroid/graphics/PorterDuffColorFilter;

.field private static final TAG:Ljava/lang/String; = "PackageArchiverService"


# instance fields
.field private mAppOpsManager:Landroid/app/AppOpsManager;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mAppStateHelper:Lcom/android/server/pm/AppStateHelper;

.field private final mContext:Landroid/content/Context;

.field private mLauncherApps:Landroid/content/pm/LauncherApps;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mLauncherIntentSenders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/IntentSender;",
            ">;"
        }
    .end annotation
.end field

.field private final mPm:Lcom/android/server/pm/PackageManagerService;

.field private mUserManager:Landroid/os/UserManager;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0gd8Ah2iIVI3h6Png4EppIlTZZs(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageArchiver;->lambda$requestUnarchive$7(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$3EBsOLpXGHRhzT57YWxNN-wXFYI(Lcom/android/server/pm/PackageArchiver;Landroid/content/Intent;I)Landroid/content/pm/ParceledListSlice;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageArchiver;->lambda$verifySupportsUnarchival$4(Landroid/content/Intent;I)Landroid/content/pm/ParceledListSlice;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5uMs2wXHUXGQqHrA-mIbubyUCOg(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;I)Ljava/util/List;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageArchiver;->lambda$getLauncherActivityInfos$9(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BDHK3QGfnRL2IfqgYuBxdby_waE(Lcom/android/server/pm/PackageArchiver;ILjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageArchiver;->lambda$isAppOptedOutOfArchiving$5(ILjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FoWbR2aIaOaxFjW9YJVhZW9Jy40(Lcom/android/server/pm/PackageArchiver;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageArchiver;->lambda$createDraftSession$8(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IRziqMMKXRGs6Wvg4xbDipmfMIY(Lcom/android/server/pm/PackageArchiver;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/util/concurrent/CompletableFuture;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/pm/PackageArchiver;->lambda$createAndStoreArchiveState$3(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JRYpYKkDtSAC6PjGIMBe2YrbluI(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)Ljava/lang/Integer;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/PackageArchiver;->lambda$requestUnarchive$6(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UNSE9vbDrfErSJXbViY_4TSX_u4(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/content/IntentSender;Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageArchiver;->lambda$requestArchive$1(Ljava/lang/String;Landroid/content/IntentSender;Ljava/lang/Throwable;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iKI8DsLnVekLjZkXI25s-efrO7U(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/content/pm/PackageInstaller$SessionInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageArchiver;->lambda$requestUnarchiveOnActivityStart$2(Ljava/lang/String;Landroid/content/pm/PackageInstaller$SessionInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kYGgq6m69BMNar5oOISFeqK8gFo(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;IIILjava/lang/Void;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/pm/PackageArchiver;->lambda$requestArchive$0(Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;IIILjava/lang/Void;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAppStateHelper(Lcom/android/server/pm/PackageArchiver;)Lcom/android/server/pm/AppStateHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageArchiver;->mAppStateHelper:Lcom/android/server/pm/AppStateHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/pm/PackageArchiver;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCurrentLauncherPackageName(Lcom/android/server/pm/PackageArchiver;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageArchiver;->getCurrentLauncherPackageName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 155
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    .line 157
    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(FFFF)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/android/server/pm/PackageArchiver;->OPACITY_LAYER_FILTER:Landroid/graphics/PorterDuffColorFilter;

    .line 155
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mPm"    # Lcom/android/server/pm/PackageManagerService;

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 180
    iput-object p2, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 181
    new-instance v0, Lcom/android/server/pm/AppStateHelper;

    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/pm/AppStateHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mAppStateHelper:Lcom/android/server/pm/AppStateHelper;

    .line 182
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    .line 183
    return-void
.end method

.method private attachListenerToSession(Landroid/content/IntentSender;II)V
    .registers 15
    .param p1, "statusReceiver"    # Landroid/content/IntentSender;
    .param p2, "existingSessionId"    # I
    .param p3, "userId"    # I

    .line 909
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/PackageInstallerService;->getSession(I)Lcom/android/server/pm/PackageInstallerSession;

    move-result-object v0

    .line 910
    .local v0, "session":Lcom/android/server/pm/PackageInstallerSession;
    invoke-virtual {v0}, Lcom/android/server/pm/PackageInstallerSession;->getUnarchivalStatus()I

    move-result v1

    .line 914
    .local v1, "status":I
    if-nez v1, :cond_24

    .line 915
    invoke-virtual {v0}, Lcom/android/server/pm/PackageInstallerSession;->getInstallerPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v2, v0, Lcom/android/server/pm/PackageInstallerSession;->params:Landroid/content/pm/PackageInstaller$SessionParams;

    iget-object v5, v2, Landroid/content/pm/PackageInstaller$SessionParams;->appPackageName:Ljava/lang/String;

    .line 917
    invoke-static {p1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    .line 915
    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-object v2, p0

    move v10, p3

    invoke-virtual/range {v2 .. v10}, Lcom/android/server/pm/PackageArchiver;->notifyUnarchivalListener(ILjava/lang/String;Ljava/lang/String;JLandroid/app/PendingIntent;Ljava/util/Set;I)V

    .line 918
    return-void

    .line 919
    :cond_24
    const/4 v2, -0x1

    if-ne v1, v2, :cond_2b

    .line 924
    invoke-virtual {v0, p1}, Lcom/android/server/pm/PackageInstallerSession;->registerUnarchivalListener(Landroid/content/IntentSender;)V

    .line 925
    return-void

    .line 920
    :cond_2b
    new-instance v2, Ljava/lang/IllegalStateException;

    iget v3, v0, Lcom/android/server/pm/PackageInstallerSession;->sessionId:I

    .line 921
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 920
    const-string v4, "Session %s has unarchive status%s but is still active."

    invoke-static {v4, v3}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static bytesFromBitmapFile(Ljava/nio/file/Path;)[B
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1378
    if-nez p0, :cond_4

    .line 1379
    const/4 v0, 0x0

    return-object v0

    .line 1383
    :cond_4
    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Landroid/content/pm/ArchivedActivityInfo;->bytesFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    return-object v0
.end method

.method private createAndStoreArchiveState(Ljava/lang/String;I)Ljava/util/concurrent/CompletableFuture;
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 451
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    iget-object v0, v8, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 452
    .local v11, "snapshot":Lcom/android/server/pm/Computer;
    nop

    .line 453
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 452
    invoke-static {v9, v11, v0, v10}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v12

    .line 454
    .local v12, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageStateInternal;->getFlags()I

    move-result v0

    invoke-direct {v8, v0}, Lcom/android/server/pm/PackageArchiver;->verifyNotSystemApp(I)V

    .line 455
    invoke-direct {v8, v12, v10}, Lcom/android/server/pm/PackageArchiver;->verifyInstalled(Lcom/android/server/pm/pkg/PackageStateInternal;I)V

    .line 456
    invoke-static {v12}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v13

    .line 457
    .local v13, "responsibleInstallerPackage":Ljava/lang/String;
    invoke-direct {v8, v11, v13, v10}, Lcom/android/server/pm/PackageArchiver;->verifyInstaller(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v14

    .line 459
    .local v14, "installerInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 460
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v0

    invoke-static {v10, v0}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    invoke-static {v10, v0}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    .line 459
    invoke-direct {v8, v9, v0}, Lcom/android/server/pm/PackageArchiver;->verifyOptOutStatus(Ljava/lang/String;I)V

    .line 462
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0, v10}, Lcom/android/server/pm/PackageArchiver;->getLauncherActivityInfos(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v15

    .line 464
    .local v15, "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    move-object/from16 v16, v0

    .line 465
    .local v16, "archiveStateStored":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    iget-object v0, v8, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v6, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda2;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v13

    move/from16 v4, p2

    move-object/from16 v5, p1

    move-object v8, v6

    move-object v6, v15

    move-object v9, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/pm/PackageArchiver;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v9, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 477
    return-object v16
.end method

.method static createArchivedActivities(Lcom/android/server/pm/pkg/ArchiveState;)[Landroid/content/pm/ArchivedActivityParcel;
    .registers 8
    .param p0, "archiveState"    # Lcom/android/server/pm/pkg/ArchiveState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1405
    invoke-virtual {p0}, Lcom/android/server/pm/pkg/ArchiveState;->getActivityInfos()Ljava/util/List;

    move-result-object v0

    .line 1406
    .local v0, "infos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    if-eqz v0, :cond_6d

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6d

    .line 1410
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1411
    .local v1, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityParcel;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .local v3, "size":I
    :goto_1a
    if-ge v2, v3, :cond_51

    .line 1412
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;

    .line 1413
    .local v4, "info":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    if-nez v4, :cond_25

    .line 1414
    goto :goto_4e

    .line 1416
    :cond_25
    new-instance v5, Landroid/content/pm/ArchivedActivityParcel;

    invoke-direct {v5}, Landroid/content/pm/ArchivedActivityParcel;-><init>()V

    .line 1417
    .local v5, "archivedActivity":Landroid/content/pm/ArchivedActivityParcel;
    invoke-virtual {v4}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getTitle()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ArchivedActivityParcel;->title:Ljava/lang/String;

    .line 1418
    invoke-virtual {v4}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getOriginalComponentName()Landroid/content/ComponentName;

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ArchivedActivityParcel;->originalComponentName:Landroid/content/ComponentName;

    .line 1419
    invoke-virtual {v4}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getIconBitmap()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/pm/PackageArchiver;->bytesFromBitmapFile(Ljava/nio/file/Path;)[B

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ArchivedActivityParcel;->iconBitmap:[B

    .line 1420
    nop

    .line 1421
    invoke-virtual {v4}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getMonochromeIconBitmap()Ljava/nio/file/Path;

    move-result-object v6

    .line 1420
    invoke-static {v6}, Lcom/android/server/pm/PackageArchiver;->bytesFromBitmapFile(Ljava/nio/file/Path;)[B

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ArchivedActivityParcel;->monochromeIconBitmap:[B

    .line 1422
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1411
    .end local v4    # "info":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    .end local v5    # "archivedActivity":Landroid/content/pm/ArchivedActivityParcel;
    :goto_4e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_51
    nop

    .line 1425
    .end local v2    # "i":I
    .end local v3    # "size":I
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_65

    .line 1430
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Landroid/content/pm/ArchivedActivityParcel;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/content/pm/ArchivedActivityParcel;

    return-object v2

    .line 1426
    :cond_65
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Failed to extract title and icon of main activities"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1407
    .end local v1    # "activities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityParcel;>;"
    :cond_6d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No activities in archive state"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static createArchivedActivities(Ljava/util/List;I)[Landroid/content/pm/ArchivedActivityParcel;
    .registers 9
    .param p1, "iconSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;I)[",
            "Landroid/content/pm/ArchivedActivityParcel;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1438
    .local p0, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    if-eqz p0, :cond_76

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_76

    .line 1442
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1443
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityParcel;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    .local v2, "size":I
    :goto_16
    if-ge v1, v2, :cond_5a

    .line 1444
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    .line 1445
    .local v3, "info":Landroid/content/pm/LauncherActivityInfo;
    if-nez v3, :cond_21

    .line 1446
    goto :goto_57

    .line 1448
    :cond_21
    new-instance v4, Landroid/content/pm/ArchivedActivityParcel;

    invoke-direct {v4}, Landroid/content/pm/ArchivedActivityParcel;-><init>()V

    .line 1449
    .local v4, "archivedActivity":Landroid/content/pm/ArchivedActivityParcel;
    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/content/pm/ArchivedActivityParcel;->title:Ljava/lang/String;

    .line 1450
    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    iput-object v5, v4, Landroid/content/pm/ArchivedActivityParcel;->originalComponentName:Landroid/content/ComponentName;

    .line 1451
    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_43

    move-object v5, v6

    goto :goto_50

    .line 1452
    :cond_43
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/content/pm/LauncherActivityInfo;->getIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-static {v5, p1}, Landroid/content/pm/ArchivedActivityInfo;->drawableToBitmap(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v5}, Landroid/content/pm/ArchivedActivityInfo;->bytesFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v5

    :goto_50
    iput-object v5, v4, Landroid/content/pm/ArchivedActivityParcel;->iconBitmap:[B

    .line 1454
    iput-object v6, v4, Landroid/content/pm/ArchivedActivityParcel;->monochromeIconBitmap:[B

    .line 1455
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1443
    .end local v3    # "info":Landroid/content/pm/LauncherActivityInfo;
    .end local v4    # "archivedActivity":Landroid/content/pm/ArchivedActivityParcel;
    :goto_57
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_5a
    nop

    .line 1458
    .end local v1    # "i":I
    .end local v2    # "size":I
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6e

    .line 1463
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/content/pm/ArchivedActivityParcel;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/content/pm/ArchivedActivityParcel;

    return-object v1

    .line 1459
    :cond_6e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Failed to extract title and icon of main activities"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1439
    .end local v0    # "activities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityParcel;>;"
    :cond_76
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No launcher activities"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createDraftSession(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)I
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "installerPackage"    # Ljava/lang/String;
    .param p3, "callerPackageName"    # Ljava/lang/String;
    .param p4, "statusReceiver"    # Landroid/content/IntentSender;
    .param p5, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 873
    new-instance v0, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 875
    .local v0, "sessionParams":Landroid/content/pm/PackageInstaller$SessionParams;
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 876
    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 877
    const v2, 0x10409dd

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 876
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppLabel(Ljava/lang/CharSequence;)V

    .line 878
    nop

    .line 879
    invoke-static {p5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/android/server/pm/PackageArchiver;->getArchivedAppIcon(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 878
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppIcon(Landroid/graphics/Bitmap;)V

    .line 882
    const/high16 v1, 0x60000000

    iput v1, v0, Landroid/content/pm/PackageInstaller$SessionParams;->installFlags:I

    .line 884
    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-interface {v1, p2, v2, v3, p5}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v1

    .line 886
    .local v1, "installerUid":I
    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v2, v1, v0, p5}, Lcom/android/server/pm/PackageInstallerService;->getExistingDraftSessionId(ILandroid/content/pm/PackageInstaller$SessionParams;I)I

    move-result v8

    .line 889
    .local v8, "existingSessionId":I
    const/4 v2, -0x1

    if-eq v8, v2, :cond_40

    .line 890
    invoke-direct {p0, p4, v8, p5}, Lcom/android/server/pm/PackageArchiver;->attachListenerToSession(Landroid/content/IntentSender;II)V

    .line 891
    return v8

    .line 894
    :cond_40
    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    iget-object v3, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 896
    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    .line 894
    move-object v3, v0

    move-object v4, p2

    move v6, v1

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/PackageInstallerService;->createSessionInternal(Landroid/content/pm/PackageInstaller$SessionParams;Ljava/lang/String;Ljava/lang/String;II)I

    move-result v2

    .line 899
    .local v2, "sessionId":I
    invoke-direct {p0, p4, v2, p5}, Lcom/android/server/pm/PackageArchiver;->attachListenerToSession(Landroid/content/IntentSender;II)V

    .line 902
    iget-object v3, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, v2}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/pm/PackageArchiver;I)V

    .line 903
    invoke-static {}, Lcom/android/server/pm/PackageArchiver;->getUnarchiveForegroundTimeout()I

    move-result v5

    int-to-long v5, v5

    .line 902
    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 904
    return v2
.end method

.method private createErrorDialogIntent(ILjava/lang/String;Ljava/lang/String;JLandroid/app/PendingIntent;I)Landroid/content/Intent;
    .registers 11
    .param p1, "status"    # I
    .param p2, "installerPackageName"    # Ljava/lang/String;
    .param p3, "appPackageName"    # Ljava/lang/String;
    .param p4, "requiredStorageBytes"    # J
    .param p6, "userActionIntent"    # Landroid/app/PendingIntent;
    .param p7, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1214
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.intent.action.UNARCHIVE_ERROR_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1215
    .local v0, "dialogIntent":Landroid/content/Intent;
    const-string v1, "android.content.pm.extra.UNARCHIVE_STATUS"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1216
    const-string v1, "android.intent.extra.USER"

    invoke-static {p7}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1217
    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-lez v1, :cond_20

    .line 1218
    const-string v1, "com.android.content.pm.extra.UNARCHIVE_EXTRA_REQUIRED_BYTES"

    invoke-virtual {v0, v1, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1222
    :cond_20
    if-eqz p6, :cond_27

    .line 1223
    const-string v1, "android.intent.extra.INTENT"

    invoke-virtual {v0, v1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1225
    :cond_27
    const-string v1, "com.android.content.pm.extra.UNARCHIVE_INSTALLER_PACKAGE_NAME"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1228
    invoke-direct {p0, p3, p7}, Lcom/android/server/pm/PackageArchiver;->getInstallerTitle(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1229
    .local v1, "installerTitle":Ljava/lang/String;
    if-nez v1, :cond_34

    .line 1231
    const/4 v2, 0x0

    return-object v2

    .line 1233
    :cond_34
    const-string v2, "com.android.content.pm.extra.UNARCHIVE_INSTALLER_TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1234
    return-object v0
.end method

.method private static createIconsDir(Ljava/lang/String;I)Ljava/io/File;
    .registers 6
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1356
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageArchiver;->getIconsDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 1357
    .local v0, "iconsDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_48

    .line 1358
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1359
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1360
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 1364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Created icons directory at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PackageArchiverService"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_48

    .line 1361
    :cond_31
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to create directory "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1367
    :cond_48
    :goto_48
    invoke-static {v0}, Landroid/os/SELinux;->restorecon(Ljava/io/File;)Z

    .line 1368
    return-object v0
.end method

.method private createUnarchiveOptions()Landroid/os/Bundle;
    .registers 8
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.CHANGE_DEVICE_IDLE_TEMP_WHITELIST",
            "android.permission.START_ACTIVITIES_FROM_BACKGROUND",
            "android.permission.START_FOREGROUND_SERVICES_FROM_BACKGROUND"
        }
    .end annotation

    .line 1106
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v6

    .line 1107
    .local v6, "options":Landroid/app/BroadcastOptions;
    invoke-static {}, Lcom/android/server/pm/PackageArchiver;->getUnarchiveForegroundTimeout()I

    move-result v0

    int-to-long v1, v0

    const/16 v4, 0x148

    const-string v5, ""

    const/4 v3, 0x0

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 1110
    invoke-virtual {v6}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private getActiveUnarchivalSession(Ljava/lang/String;I)Landroid/content/pm/PackageInstaller$SessionInfo;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 831
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    .line 832
    invoke-virtual {v0, p2}, Lcom/android/server/pm/PackageInstallerService;->getAllSessions(I)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 833
    .local v0, "activeSessions":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;"
    const/4 v1, 0x0

    .local v1, "idx":I
    :goto_d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_33

    .line 834
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInstaller$SessionInfo;

    .line 835
    .local v2, "activeSession":Landroid/content/pm/PackageInstaller$SessionInfo;
    iget-object v3, v2, Landroid/content/pm/PackageInstaller$SessionInfo;->appPackageName:Ljava/lang/String;

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_30

    iget v3, v2, Landroid/content/pm/PackageInstaller$SessionInfo;->userId:I

    if-ne v3, p2, :cond_30

    iget-boolean v3, v2, Landroid/content/pm/PackageInstaller$SessionInfo;->active:Z

    if-eqz v3, :cond_30

    .line 837
    invoke-virtual {v2}, Landroid/content/pm/PackageInstaller$SessionInfo;->isUnarchival()Z

    move-result v3

    if-eqz v3, :cond_30

    .line 838
    return-object v2

    .line 833
    .end local v2    # "activeSession":Landroid/content/pm/PackageInstaller$SessionInfo;
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_33
    nop

    .line 841
    .end local v1    # "idx":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAnyArchiveState(Lcom/android/server/pm/pkg/PackageStateInternal;I)Lcom/android/server/pm/pkg/ArchiveState;
    .registers 6
    .param p1, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 983
    invoke-interface {p1, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    .line 984
    .local v0, "userState":Lcom/android/server/pm/pkg/PackageUserStateInternal;
    invoke-static {v0}, Lcom/android/server/pm/PackageArchiver;->isArchived(Lcom/android/server/pm/pkg/PackageUserState;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 985
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v1

    return-object v1

    .line 988
    :cond_f
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_10
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStates()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_33

    .line 989
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStates()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/android/server/pm/pkg/PackageUserStateInternal;

    .line 990
    invoke-static {v0}, Lcom/android/server/pm/PackageArchiver;->isArchived(Lcom/android/server/pm/pkg/PackageUserState;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 991
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v2

    return-object v2

    .line 988
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_33
    nop

    .line 995
    .end local v1    # "i":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAppOpsManager()Landroid/app/AppOpsManager;
    .registers 3

    .line 1279
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mAppOpsManager:Landroid/app/AppOpsManager;

    if-nez v0, :cond_10

    .line 1280
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 1282
    :cond_10
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-object v0
.end method

.method private getCurrentLauncherPackageName(I)Ljava/lang/String;
    .registers 4
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/server/pm/Computer;->getDefaultHomeActivity(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 417
    .local v0, "defaultLauncherComponent":Landroid/content/ComponentName;
    if-eqz v0, :cond_11

    .line 418
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 420
    :cond_11
    const/4 v1, 0x0

    return-object v1
.end method

.method private static getIconsDir(Ljava/lang/String;I)Ljava/io/File;
    .registers 6
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "userId"    # I

    .line 1372
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    .line 1373
    invoke-static {p1}, Landroid/os/Environment;->getDataSystemCeDirectory(I)Ljava/io/File;

    move-result-object v2

    const-string/jumbo v3, "package_archiver"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1372
    return-object v0
.end method

.method private getInstallerTitle(Ljava/lang/String;I)Ljava/lang/String;
    .registers 9
    .param p1, "appPackageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1240
    const-string v0, "PackageArchiverService"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 1241
    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    .line 1240
    const/16 v3, 0x3e8

    invoke-static {p1, v2, v3, p2}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_f} :catch_2e

    .line 1248
    .local v2, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .line 1249
    invoke-interface {v2, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v3

    .line 1250
    .local v3, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    if-nez v3, :cond_29

    .line 1251
    const-string/jumbo v4, "notifyUnarchivalListener: App not archived %s."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    return-object v1

    .line 1255
    :cond_29
    invoke-virtual {v3}, Lcom/android/server/pm/pkg/ArchiveState;->getInstallerTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1243
    .end local v2    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    :catch_2e
    move-exception v2

    .line 1244
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string/jumbo v3, "notifyUnarchivalListener: Couldn\'t fetch package state for %s."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1247
    return-object v1
.end method

.method private getLauncherApps()Landroid/content/pm/LauncherApps;
    .registers 3

    .line 1272
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherApps:Landroid/content/pm/LauncherApps;

    if-nez v0, :cond_10

    .line 1273
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v1, Landroid/content/pm/LauncherApps;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    iput-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherApps:Landroid/content/pm/LauncherApps;

    .line 1275
    :cond_10
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherApps:Landroid/content/pm/LauncherApps;

    return-object v0
.end method

.method private getOrCreateLauncherListener(ILjava/lang/String;)Landroid/content/IntentSender;
    .registers 9
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 435
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    .line 436
    .local v0, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    monitor-enter v1

    .line 437
    :try_start_b
    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/IntentSender;

    .line 438
    .local v2, "intentSender":Landroid/content/IntentSender;
    if-eqz v2, :cond_19

    .line 439
    monitor-exit v1

    return-object v2

    .line 445
    .end local v2    # "intentSender":Landroid/content/IntentSender;
    :catchall_17
    move-exception v2

    goto :goto_2b

    .line 441
    .restart local v2    # "intentSender":Landroid/content/IntentSender;
    :cond_19
    new-instance v3, Landroid/content/IntentSender;

    new-instance v4, Lcom/android/server/pm/PackageArchiver$UnarchiveIntentSender;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/android/server/pm/PackageArchiver$UnarchiveIntentSender;-><init>(Lcom/android/server/pm/PackageArchiver;Lcom/android/server/pm/PackageArchiver$UnarchiveIntentSender-IA;)V

    invoke-direct {v3, v4}, Landroid/content/IntentSender;-><init>(Landroid/content/IIntentSender;)V

    .line 443
    .local v3, "unarchiveIntentSender":Landroid/content/IntentSender;
    iget-object v4, p0, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    invoke-interface {v4, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    monitor-exit v1

    return-object v3

    .line 445
    .end local v2    # "intentSender":Landroid/content/IntentSender;
    .end local v3    # "unarchiveIntentSender":Landroid/content/IntentSender;
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_b .. :try_end_2c} :catchall_17

    throw v2
.end method

.method private static getPackageNameFromIntent(Landroid/content/Intent;)Ljava/lang/String;
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1388
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1389
    return-object v0

    .line 1391
    :cond_4
    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 1392
    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1394
    :cond_f
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 1395
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1397
    :cond_1e
    return-object v0
.end method

.method private getPackageSettingLocked(Ljava/lang/String;I)Lcom/android/server/pm/PackageSetting;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1306
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 1308
    .local v0, "ps":Lcom/android/server/pm/PackageSetting;
    if-eqz v0, :cond_15

    invoke-interface {v0, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 1312
    return-object v0

    .line 1309
    :cond_15
    new-instance v1, Landroid/content/pm/PackageManager$NameNotFoundException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    .line 1310
    const-string v3, "Package %s not found."

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;
    .registers 8
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1262
    invoke-interface {p1, p0, p2, p3}, Lcom/android/server/pm/Computer;->getPackageStateFiltered(Ljava/lang/String;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 1264
    .local v0, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v0, :cond_7

    .line 1268
    return-object v0

    .line 1265
    :cond_7
    new-instance v1, Landroid/content/pm/PackageManager$NameNotFoundException;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    .line 1266
    const-string v3, "Package %s not found."

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getParentUserId(I)I
    .registers 4
    .param p1, "userId"    # I

    .line 342
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getProfileParent(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 343
    .local v0, "profileParent":Landroid/content/pm/UserInfo;
    if-nez v0, :cond_c

    move v1, p1

    goto :goto_e

    :cond_c
    iget v1, v0, Landroid/content/pm/UserInfo;->id:I

    :goto_e
    return v1
.end method

.method private static getResponsibleInstallerPackage(Lcom/android/server/pm/InstallSource;)Ljava/lang/String;
    .registers 2
    .param p0, "installSource"    # Lcom/android/server/pm/InstallSource;

    .line 1118
    iget-object v0, p0, Lcom/android/server/pm/InstallSource;->mUpdateOwnerPackageName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1119
    iget-object v0, p0, Lcom/android/server/pm/InstallSource;->mInstallerPackageName:Ljava/lang/String;

    goto :goto_d

    .line 1120
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/InstallSource;->mUpdateOwnerPackageName:Ljava/lang/String;

    .line 1118
    :goto_d
    return-object v0
.end method

.method static getResponsibleInstallerPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;
    .registers 2
    .param p0, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 1132
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/InstallSource;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getResponsibleInstallerTitle(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Ljava/lang/String;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "responsibleInstallerPackage"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1126
    new-instance v0, Landroid/os/UserHandle;

    invoke-direct {v0, p3}, Landroid/os/UserHandle;-><init>(I)V

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1, v0}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    .line 1128
    .local v0, "userContext":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static getResponsibleInstallerTitles(Landroid/content/Context;Lcom/android/server/pm/Computer;Lcom/android/server/pm/InstallSource;I[I)Landroid/util/SparseArray;
    .registers 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "installSource"    # Lcom/android/server/pm/InstallSource;
    .param p3, "requestUserId"    # I
    .param p4, "allUserIds"    # [I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/pm/Computer;",
            "Lcom/android/server/pm/InstallSource;",
            "I[I)",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1138
    invoke-static {p2}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/InstallSource;)Ljava/lang/String;

    move-result-object v0

    .line 1139
    .local v0, "responsibleInstallerPackage":Ljava/lang/String;
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 1141
    .local v1, "responsibleInstallerTitles":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    const/4 v2, -0x1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    if-eq p3, v2, :cond_20

    .line 1142
    :try_start_f
    invoke-interface {p1, v0, v4, v5, p3}, Lcom/android/server/pm/Computer;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 1144
    .local v2, "responsibleInstallerInfo":Landroid/content/pm/ApplicationInfo;
    if-nez v2, :cond_16

    .line 1145
    return-object v3

    .line 1148
    :cond_16
    invoke-static {p0, v2, v0, p3}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerTitle(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 1150
    .local v4, "title":Ljava/lang/String;
    invoke-virtual {v1, p3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1151
    .end local v2    # "responsibleInstallerInfo":Landroid/content/pm/ApplicationInfo;
    .end local v4    # "title":Ljava/lang/String;
    goto :goto_37

    .line 1168
    :catch_1e
    move-exception v2

    goto :goto_39

    .line 1153
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    array-length v6, p4

    if-ge v2, v6, :cond_37

    .line 1154
    aget v6, p4, v2

    .line 1155
    .local v6, "userId":I
    invoke-interface {p1, v0, v4, v5, v6}, Lcom/android/server/pm/Computer;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    .line 1159
    .local v7, "responsibleInstallerInfo":Landroid/content/pm/ApplicationInfo;
    if-nez v7, :cond_2d

    .line 1160
    goto :goto_34

    .line 1163
    :cond_2d
    invoke-static {p0, v7, v0, v6}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerTitle(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 1165
    .local v8, "title":Ljava/lang/String;
    invoke-virtual {v1, v6, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_34
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_f .. :try_end_34} :catch_1e

    .line 1153
    .end local v6    # "userId":I
    .end local v7    # "responsibleInstallerInfo":Landroid/content/pm/ApplicationInfo;
    .end local v8    # "title":Ljava/lang/String;
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 1170
    .end local v2    # "i":I
    :cond_37
    :goto_37
    nop

    .line 1171
    return-object v1

    .line 1168
    :goto_39
    nop

    .line 1169
    .local v2, "ex":Landroid/content/pm/PackageManager$NameNotFoundException;
    return-object v3
.end method

.method private static getUnarchiveForegroundTimeout()I
    .registers 1

    .line 1114
    const v0, 0x1d4c0

    return v0
.end method

.method private getUserManager()Landroid/os/UserManager;
    .registers 3

    .line 1286
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mUserManager:Landroid/os/UserManager;

    if-nez v0, :cond_10

    .line 1287
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mUserManager:Landroid/os/UserManager;

    .line 1289
    :cond_10
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mUserManager:Landroid/os/UserManager;

    return-object v0
.end method

.method private isAppOptedOutOfArchiving(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 727
    new-instance v0, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/PackageArchiver;ILjava/lang/String;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static isArchived(Lcom/android/server/pm/pkg/PackageUserState;)Z
    .registers 2
    .param p0, "userState"    # Lcom/android/server/pm/pkg/PackageUserState;

    .line 187
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static isArchivingEnabled()Z
    .registers 1

    .line 191
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->archiving()Z

    move-result v0

    return v0
.end method

.method private isCallingPackageValid(Ljava/lang/String;II)Z
    .registers 7
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 425
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-interface {v0, p1, v1, v2, p3}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    .line 426
    .local v0, "packageUid":I
    if-eq v0, p2, :cond_24

    .line 427
    nop

    .line 428
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 427
    const-string v2, "Calling package: %s does not belong to uid: %d"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PackageArchiverService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    const/4 v1, 0x0

    return v1

    .line 431
    :cond_24
    const/4 v1, 0x1

    return v1
.end method

.method private synthetic lambda$createAndStoreArchiveState$3(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/util/concurrent/CompletableFuture;)V
    .registers 10
    .param p1, "installerInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "responsibleInstallerPackage"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .param p4, "packageName"    # Ljava/lang/String;
    .param p5, "mainActivities"    # Ljava/util/List;
    .param p6, "archiveStateStored"    # Ljava/util/concurrent/CompletableFuture;

    .line 467
    :try_start_0
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerTitle(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 469
    .local v0, "installerTitle":Ljava/lang/String;
    invoke-virtual {p0, p4, p3, p5, v0}, Lcom/android/server/pm/PackageArchiver;->createArchiveStateInternal(Ljava/lang/String;ILjava/util/List;Ljava/lang/String;)Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v1

    .line 471
    .local v1, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    invoke-direct {p0, p4, v1, p3}, Lcom/android/server/pm/PackageArchiver;->storeArchiveState(Ljava/lang/String;Lcom/android/server/pm/pkg/ArchiveState;I)V

    .line 472
    const/4 v2, 0x0

    invoke-virtual {p6, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_11} :catch_13

    .line 475
    nop

    .end local v0    # "installerTitle":Ljava/lang/String;
    .end local v1    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    goto :goto_17

    .line 473
    :catch_13
    move-exception v0

    .line 474
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p6, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 476
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_17
    return-void
.end method

.method private synthetic lambda$createDraftSession$8(I)V
    .registers 3
    .param p1, "sessionId"    # I

    .line 902
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/PackageInstallerService;->cleanupDraftIfUnclaimed(I)V

    return-void
.end method

.method private synthetic lambda$getLauncherActivityInfos$9(Ljava/lang/String;I)Ljava/util/List;
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1090
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getLauncherApps()Landroid/content/pm/LauncherApps;

    move-result-object v0

    new-instance v1, Landroid/os/UserHandle;

    invoke-direct {v1, p2}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isAppOptedOutOfArchiving$5(ILjava/lang/String;)Ljava/lang/Boolean;
    .registers 5
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 728
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v0

    const/16 v1, 0x61

    invoke-virtual {v0, v1, p1, p2}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$requestArchive$0(Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;IIILjava/lang/Void;)V
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "callerPackageName"    # Ljava/lang/String;
    .param p3, "deleteFlags"    # I
    .param p4, "intentSender"    # Landroid/content/IntentSender;
    .param p5, "binderUserId"    # I
    .param p6, "binderUid"    # I
    .param p7, "binderPid"    # I
    .param p8, "ignored"    # Ljava/lang/Void;

    .line 250
    move-object v0, p0

    iget-object v1, v0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v1, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    new-instance v3, Landroid/content/pm/VersionedPackage;

    const/4 v1, -0x1

    move-object v10, p1

    invoke-direct {v3, p1, v1}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/pm/PackageInstallerService;->uninstall(Landroid/content/pm/VersionedPackage;Ljava/lang/String;ILandroid/content/IntentSender;III)V

    return-void
.end method

.method private synthetic lambda$requestArchive$1(Ljava/lang/String;Landroid/content/IntentSender;Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "intentSender"    # Landroid/content/IntentSender;
    .param p3, "e"    # Ljava/lang/Throwable;

    .line 261
    nop

    .line 262
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 261
    const-string v1, "Failed to archive %s with message %s"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageArchiverService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, p1, v0}, Lcom/android/server/pm/PackageArchiver;->sendFailureStatus(Landroid/content/IntentSender;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const/4 v0, 0x0

    return-object v0
.end method

.method private synthetic lambda$requestUnarchive$6(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)Ljava/lang/Integer;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "installerPackage"    # Ljava/lang/String;
    .param p3, "callerPackageName"    # Ljava/lang/String;
    .param p4, "statusReceiver"    # Landroid/content/IntentSender;
    .param p5, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 811
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/PackageArchiver;->createDraftSession(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$requestUnarchive$7(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userHandle"    # Landroid/os/UserHandle;
    .param p3, "installerPackage"    # Ljava/lang/String;
    .param p4, "draftSessionId"    # I

    .line 822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Starting app unarchival for: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageArchiverService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageArchiver;->unarchiveInternal(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V

    .line 825
    return-void
.end method

.method private synthetic lambda$requestUnarchiveOnActivityStart$2(Ljava/lang/String;Landroid/content/pm/PackageInstaller$SessionInfo;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activeUnarchivalSession"    # Landroid/content/pm/PackageInstaller$SessionInfo;

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Opening app details page for ongoing unarchival of: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageArchiverService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getLauncherApps()Landroid/content/pm/LauncherApps;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, v1}, Landroid/content/pm/LauncherApps;->startPackageInstallerSessionDetailsActivity(Landroid/content/pm/PackageInstaller$SessionInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    .line 310
    return-void
.end method

.method private synthetic lambda$verifySupportsUnarchival$4(Landroid/content/Intent;I)Landroid/content/pm/ParceledListSlice;
    .registers 10
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 663
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v2, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->queryIntentReceivers(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    return-object v0
.end method

.method private requestUnarchive(Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;Z)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "statusReceiver"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userHandle"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "showUnarchivalConfirmation"    # Z

    .line 755
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 756
    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    invoke-static/range {p3 .. p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    invoke-static/range {p4 .. p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    iget-object v0, v8, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 761
    .local v11, "snapshot":Lcom/android/server/pm/Computer;
    invoke-virtual/range {p4 .. p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v12

    .line 762
    .local v12, "userId":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    .line 763
    .local v13, "binderUid":I
    invoke-static {v13}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRootOrShell(I)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 764
    const-wide/16 v0, 0x0

    invoke-interface {v11, v10, v0, v1, v12}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    invoke-static {v0, v13}, Lcom/android/server/pm/PackageArchiver;->verifyCaller(II)V

    .line 766
    :cond_2f
    const/4 v5, 0x1

    const-string/jumbo v6, "unarchiveApp"

    const/4 v4, 0x1

    move-object v1, v11

    move v2, v13

    move v3, v12

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 772
    :try_start_3a
    invoke-static {v9, v11, v13, v12}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    move-object v14, v0

    .line 773
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-static {v10, v11, v13, v12}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    move-object v15, v0

    .line 774
    .local v15, "callerPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-direct {v8, v14, v12}, Lcom/android/server/pm/PackageArchiver;->verifyArchived(Lcom/android/server/pm/pkg/PackageStateInternal;I)V
    :try_end_47
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3a .. :try_end_47} :catch_e5

    .line 777
    nop

    .line 778
    invoke-static {v14}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v16

    .line 779
    .local v16, "installerPackage":Ljava/lang/String;
    if-eqz v16, :cond_cc

    .line 786
    iget-object v0, v8, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INSTALL_PACKAGES"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_5a

    const/4 v0, 0x1

    goto :goto_5b

    :cond_5a
    const/4 v0, 0x0

    :goto_5b
    move/from16 v17, v0

    .line 791
    .local v17, "hasInstallPackages":Z
    invoke-interface {v15}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    .line 792
    const-string v1, "android.permission.REQUEST_INSTALL_PACKAGES"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v18

    .line 793
    .local v18, "hasRequestInstallPackages":Z
    if-nez v17, :cond_6f

    if-eqz v18, :cond_70

    :cond_6f
    goto :goto_78

    .line 794
    :cond_70
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You need the com.android.permission.INSTALL_PACKAGES or com.android.permission.REQUEST_INSTALL_PACKAGES permission to request an unarchival."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 799
    :goto_78
    if-eqz v17, :cond_7c

    if-eqz p5, :cond_7d

    :cond_7c
    goto :goto_c4

    .line 810
    :cond_7d
    :try_start_7d
    new-instance v0, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v16

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move v7, v12

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;I)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_98} :catch_af

    .line 819
    .local v6, "draftSessionId":I
    nop

    .line 821
    iget-object v0, v8, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda5;

    move-object v1, v7

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p4

    move-object/from16 v5, v16

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 826
    return-void

    .line 813
    .end local v6    # "draftSessionId":I
    :catch_af
    move-exception v0

    .line 814
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_c3

    .line 815
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    check-cast v1, Ljava/io/IOException;

    invoke-static {v1}, Landroid/util/ExceptionUtils;->wrap(Ljava/io/IOException;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 817
    :cond_c3
    throw v0

    .line 800
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_c4
    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-direct {v8, v9, v1, v2}, Lcom/android/server/pm/PackageArchiver;->requestUnarchiveConfirmation(Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;)V

    .line 801
    return-void

    .line 780
    .end local v17    # "hasInstallPackages":Z
    .end local v18    # "hasRequestInstallPackages":Z
    :cond_cc
    move-object/from16 v1, p3

    move-object/from16 v2, p4

    new-instance v0, Landroid/os/ParcelableException;

    new-instance v3, Landroid/content/pm/PackageManager$NameNotFoundException;

    filled-new-array/range {p1 .. p1}, [Ljava/lang/Object;

    move-result-object v4

    .line 782
    const-string v5, "No installer found to unarchive app %s."

    invoke-static {v5, v4}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3}, Landroid/os/ParcelableException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 775
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "callerPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v16    # "installerPackage":Ljava/lang/String;
    :catch_e5
    move-exception v0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    .line 776
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v3, Landroid/os/ParcelableException;

    invoke-direct {v3, v0}, Landroid/os/ParcelableException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method

.method private requestUnarchiveConfirmation(Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;)V
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "statusReceiver"    # Landroid/content/IntentSender;
    .param p3, "user"    # Landroid/os/UserHandle;

    .line 846
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.intent.action.UNARCHIVE_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 847
    .local v0, "dialogIntent":Landroid/content/Intent;
    const-string v1, "android.content.pm.extra.UNARCHIVE_INTENT_SENDER"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 848
    const-string v1, "android.content.pm.extra.PACKAGE_NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 850
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 851
    .local v2, "broadcastIntent":Landroid/content/Intent;
    invoke-virtual {v2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 852
    const-string v1, "android.content.pm.extra.UNARCHIVE_STATUS"

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 854
    const-string v1, "android.intent.extra.INTENT"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 855
    const-string v1, "android.intent.extra.USER"

    invoke-virtual {v2, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 856
    const-string v1, ""

    invoke-direct {p0, p2, p1, v1, v2}, Lcom/android/server/pm/PackageArchiver;->sendIntent(Landroid/content/IntentSender;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 857
    return-void
.end method

.method private sendFailureStatus(Landroid/content/IntentSender;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "statusReceiver"    # Landroid/content/IntentSender;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;

    .line 1317
    const-string v0, "Failed to archive %s with message %s"

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageArchiverService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1320
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.content.pm.extra.PACKAGE_NAME"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1321
    const-string v1, "android.content.pm.extra.STATUS"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1322
    const-string v1, "android.content.pm.extra.STATUS_MESSAGE"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1323
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/pm/PackageArchiver;->sendIntent(Landroid/content/IntentSender;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 1324
    return-void
.end method

.method private sendIntent(Landroid/content/IntentSender;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 15
    .param p1, "statusReceiver"    # Landroid/content/IntentSender;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;
    .param p4, "intent"    # Landroid/content/Intent;

    .line 1329
    :try_start_0
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v0

    .line 1330
    .local v0, "options":Landroid/app/BroadcastOptions;
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/app/BroadcastOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/BroadcastOptions;

    .line 1332
    iget-object v3, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 1333
    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    .line 1332
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    move-object v5, p4

    invoke-virtual/range {v2 .. v9}, Landroid/content/IntentSender;->sendIntent(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_17
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_17} :catch_18

    .line 1340
    .end local v0    # "options":Landroid/app/BroadcastOptions;
    goto :goto_28

    .line 1334
    :catch_18
    move-exception v0

    .line 1335
    .local v0, "e":Landroid/content/IntentSender$SendIntentException;
    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object v1

    .line 1337
    const-string v2, "Failed to send status for %s with message %s"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1335
    const-string v2, "PackageArchiverService"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1341
    .end local v0    # "e":Landroid/content/IntentSender$SendIntentException;
    :goto_28
    return-void
.end method

.method private static storeAdaptiveDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;
    .registers 15
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "iconDrawable"    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "index"    # I
    .param p4, "iconSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 613
    if-nez p1, :cond_4

    .line 614
    const/4 v0, 0x0

    return-object v0

    .line 618
    :cond_4
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_15

    .line 619
    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 620
    .local v0, "icon":Landroid/graphics/Bitmap;
    new-instance v1, Lcom/android/server/pm/PackageArchiver$FixedSizeBitmapDrawable;

    invoke-direct {v1, v0}, Lcom/android/server/pm/PackageArchiver$FixedSizeBitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    move-object p1, v1

    .line 623
    .end local v0    # "icon":Landroid/graphics/Bitmap;
    :cond_15
    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result v0

    .line 624
    .local v0, "inset":F
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    div-float/2addr v0, v1

    .line 625
    new-instance v7, Landroid/graphics/drawable/AdaptiveIconDrawable;

    new-instance v8, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v1, -0x1000000

    invoke-direct {v8, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    new-instance v9, Landroid/graphics/drawable/InsetDrawable;

    move-object v1, v9

    move-object v2, p1

    move v3, v0

    move v4, v0

    move v5, v0

    move v6, v0

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;FFFF)V

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/AdaptiveIconDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object v1, v7

    .line 628
    .local v1, "d":Landroid/graphics/drawable/Drawable;
    invoke-static {p0, v1, p2, p3, p4}, Lcom/android/server/pm/PackageArchiver;->storeDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;

    move-result-object v2

    return-object v2
.end method

.method private storeArchiveState(Ljava/lang/String;Lcom/android/server/pm/pkg/ArchiveState;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "archiveState"    # Lcom/android/server/pm/pkg/ArchiveState;
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1294
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1295
    :try_start_8
    invoke-direct {p0, p1, p3}, Lcom/android/server/pm/PackageArchiver;->getPackageSettingLocked(Ljava/lang/String;I)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    .line 1296
    .local v1, "packageSetting":Lcom/android/server/pm/PackageSetting;
    nop

    .line 1297
    invoke-virtual {v1, p3}, Lcom/android/server/pm/PackageSetting;->modifyUserState(I)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    move-result-object v2

    .line 1298
    invoke-virtual {v2, p2}, Lcom/android/server/pm/pkg/PackageUserStateImpl;->setArchiveState(Lcom/android/server/pm/pkg/ArchiveState;)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    .line 1299
    nop

    .end local v1    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_1a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1300
    return-void

    .line 1299
    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private static storeDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;
    .registers 12
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "iconDrawable"    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "index"    # I
    .param p4, "iconSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 563
    if-nez p1, :cond_4

    .line 564
    const/4 v0, 0x0

    return-object v0

    .line 566
    :cond_4
    invoke-static {p0, p2}, Lcom/android/server/pm/PackageArchiver;->createIconsDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 567
    .local v0, "iconsDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 568
    .local v1, "iconFile":Ljava/io/File;
    invoke-static {p1, p4}, Landroid/content/pm/ArchivedActivityInfo;->drawableToBitmap(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 569
    .local v2, "icon":Landroid/graphics/Bitmap;
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 571
    .local v3, "out":Ljava/io/FileOutputStream;
    :try_start_27
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v2, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 575
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_34
    .catchall {:try_start_27 .. :try_end_34} :catchall_5c

    .line 576
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 577
    .end local v3    # "out":Ljava/io/FileOutputStream;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_57

    .line 578
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stored icon at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageArchiverService"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :cond_57
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    return-object v3

    .line 569
    .restart local v3    # "out":Ljava/io/FileOutputStream;
    :catchall_5c
    move-exception v4

    goto :goto_72

    .line 572
    :cond_5e
    :try_start_5e
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Failure to store icon file %s"

    .line 573
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 572
    invoke-static {v5, v6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "iconsDir":Ljava/io/File;
    .end local v1    # "iconFile":Ljava/io/File;
    .end local v2    # "icon":Landroid/graphics/Bitmap;
    .end local v3    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "packageName":Ljava/lang/String;
    .end local p1    # "iconDrawable":Landroid/graphics/drawable/Drawable;
    .end local p2    # "userId":I
    .end local p3    # "index":I
    .end local p4    # "iconSize":I
    throw v4
    :try_end_72
    .catchall {:try_start_5e .. :try_end_72} :catchall_5c

    .line 569
    .restart local v0    # "iconsDir":Ljava/io/File;
    .restart local v1    # "iconFile":Ljava/io/File;
    .restart local v2    # "icon":Landroid/graphics/Bitmap;
    .restart local v3    # "out":Ljava/io/FileOutputStream;
    .restart local p0    # "packageName":Ljava/lang/String;
    .restart local p1    # "iconDrawable":Landroid/graphics/drawable/Drawable;
    .restart local p2    # "userId":I
    .restart local p3    # "index":I
    .restart local p4    # "iconSize":I
    :goto_72
    :try_start_72
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_7a

    :catchall_76
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7a
    throw v4
.end method

.method private unarchiveInternal(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;I)V
    .registers 22
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userHandle"    # Landroid/os/UserHandle;
    .param p3, "installerPackage"    # Ljava/lang/String;
    .param p4, "unarchiveId"    # I
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.INTERACT_ACROSS_USERS",
            "android.permission.CHANGE_DEVICE_IDLE_TEMP_WHITELIST",
            "android.permission.START_ACTIVITIES_FROM_BACKGROUND",
            "android.permission.START_FOREGROUND_SERVICES_FROM_BACKGROUND"
        }
        conditional = true
    .end annotation

    .line 1061
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 1062
    .local v1, "userId":I
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.UNARCHIVE_PACKAGE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1063
    .local v2, "unarchiveIntent":Landroid/content/Intent;
    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1064
    const-string v3, "android.content.pm.extra.UNARCHIVE_ID"

    move/from16 v15, p4

    invoke-virtual {v2, v3, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1065
    const-string v3, "android.content.pm.extra.UNARCHIVE_PACKAGE_NAME"

    move-object/from16 v14, p1

    invoke-virtual {v2, v3, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1066
    const/4 v3, -0x1

    if-ne v1, v3, :cond_25

    const/4 v4, 0x1

    goto :goto_26

    :cond_25
    const/4 v4, 0x0

    :goto_26
    const-string v5, "android.content.pm.extra.UNARCHIVE_ALL_USERS"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1068
    move-object/from16 v13, p3

    invoke-virtual {v2, v13}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1071
    if-ne v1, v3, :cond_40

    .line 1072
    iget-object v3, v0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    move-object v6, v3

    goto :goto_42

    .line 1073
    :cond_40
    move-object/from16 v6, p2

    :goto_42
    nop

    .line 1074
    .local v6, "userForUnarchival":Landroid/os/UserHandle;
    iget-object v4, v0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 1079
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageArchiver;->createUnarchiveOptions()Landroid/os/Bundle;

    move-result-object v9

    .line 1074
    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v3, 0x0

    const/16 v16, 0x0

    move-object v5, v2

    move-object v13, v3

    move-object/from16 v14, v16

    invoke-virtual/range {v4 .. v14}, Landroid/content/Context;->sendOrderedBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;ILandroid/os/Bundle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V

    .line 1085
    return-void
.end method

.method private verifyArchived(Lcom/android/server/pm/pkg/PackageStateInternal;I)V
    .registers 7
    .param p1, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1044
    invoke-interface {p1, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    .line 1045
    .local v0, "userState":Lcom/android/server/pm/pkg/PackageUserStateInternal;
    invoke-static {v0}, Lcom/android/server/pm/PackageArchiver;->isArchived(Lcom/android/server/pm/pkg/PackageUserState;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1050
    return-void

    .line 1046
    :cond_b
    new-instance v1, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 1048
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 1047
    const-string v3, "Package %s is not currently archived."

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static verifyCaller(II)V
    .registers 5
    .param p0, "providedUid"    # I
    .param p1, "binderUid"    # I

    .line 1344
    if-ne p0, p1, :cond_3

    .line 1352
    return-void

    .line 1345
    :cond_3
    new-instance v0, Ljava/lang/SecurityException;

    .line 1349
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1350
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 1346
    const-string v2, "The UID %s of callerPackageName set by the caller doesn\'t match the caller\'s actual UID %s."

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyInstalled(Lcom/android/server/pm/pkg/PackageStateInternal;I)V
    .registers 6
    .param p1, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 677
    invoke-interface {p1, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 681
    return-void

    .line 678
    :cond_b
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 679
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s is not installed."

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyInstaller(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    .registers 7
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "installerPackageName"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 634
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 638
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_1d

    .line 639
    invoke-virtual {p0, p2, p3}, Lcom/android/server/pm/PackageArchiver;->verifySupportsUnarchival(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1d

    .line 640
    :cond_15
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string v1, "Installer does not support unarchival"

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 642
    :cond_1d
    :goto_1d
    const-wide/16 v0, 0x0

    invoke-interface {p1, p2, v0, v1, p3}, Lcom/android/server/pm/Computer;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 644
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v0, :cond_26

    .line 647
    return-object v0

    .line 645
    :cond_26
    new-instance v1, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string v2, "Failed to obtain Installer info"

    invoke-direct {v1, v2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 635
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_2e
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string v1, "No installer found"

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyNotSystemApp(I)V
    .registers 4
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 669
    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_9

    and-int/lit16 v0, p1, 0x80

    if-nez v0, :cond_9

    .line 673
    return-void

    .line 671
    :cond_9
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string v1, "System apps cannot be archived."

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyOptOutStatus(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 735
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageArchiver;->isAppOptedOutOfArchiving(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_7

    .line 739
    return-void

    .line 736
    :cond_7
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    .line 737
    const-string v2, "The app %s is opted out of archiving."

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private verifyUninstallPermissions()V
    .registers 3

    .line 860
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DELETE_PACKAGES"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 861
    const-string v1, "android.permission.REQUEST_DELETE_PACKAGES"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_1e

    .line 864
    :cond_16
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You need the com.android.permission.DELETE_PACKAGES or com.android.permission.REQUEST_DELETE_PACKAGES permission to request an archival."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 868
    :cond_1e
    :goto_1e
    return-void
.end method


# virtual methods
.method clearArchiveState(Lcom/android/server/pm/PackageSetting;I)V
    .registers 7
    .param p1, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "userId"    # I

    .line 386
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 387
    if-eqz p1, :cond_14

    :try_start_a
    invoke-interface {p1, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v1

    if-nez v1, :cond_16

    :cond_14
    goto/16 :goto_9f

    .line 392
    :cond_16
    const-string v1, "PackageArchiverService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Clearing archive states for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2}, Lcom/android/server/pm/PackageSetting;->setArchiveState(Lcom/android/server/pm/pkg/ArchiveState;I)V

    .line 395
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_a .. :try_end_35} :catchall_9d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 396
    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/android/server/pm/PackageArchiver;->getIconsDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 397
    .local v0, "iconsDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_61

    .line 399
    const-string v1, "PackageArchiverService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Icons are already deleted at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    return-void

    .line 404
    :cond_61
    invoke-static {v0}, Landroid/os/FileUtils;->deleteContentsAndDir(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_82

    .line 405
    const-string v1, "PackageArchiverService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to clean up archive files for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9c

    .line 408
    :cond_82
    const-string v1, "PackageArchiverService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deleted icons at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :goto_9c
    return-void

    .line 395
    .end local v0    # "iconsDir":Ljava/io/File;
    :catchall_9d
    move-exception v1

    goto :goto_a4

    .line 389
    :goto_9f
    :try_start_9f
    monitor-exit v0
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 395
    :goto_a4
    :try_start_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_9d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method clearArchiveState(Ljava/lang/String;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 379
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 380
    :try_start_8
    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    .line 381
    .local v1, "ps":Lcom/android/server/pm/PackageSetting;
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 382
    invoke-virtual {p0, v1, p2}, Lcom/android/server/pm/PackageArchiver;->clearArchiveState(Lcom/android/server/pm/PackageSetting;I)V

    .line 383
    return-void

    .line 381
    .end local v1    # "ps":Lcom/android/server/pm/PackageSetting;
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method createArchiveState(Landroid/content/pm/ArchivedPackageParcel;ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/pkg/ArchiveState;
    .registers 23
    .param p1, "archivedPackage"    # Landroid/content/pm/ArchivedPackageParcel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "installerPackage"    # Ljava/lang/String;
    .param p4, "responsibleInstallerTitle"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 483
    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    iget-object v0, v1, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    const-wide/16 v5, 0x0

    invoke-interface {v0, v3, v5, v6, v2}, Lcom/android/server/pm/Computer;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    .line 485
    .local v5, "installerInfo":Landroid/content/pm/ApplicationInfo;
    const/4 v6, 0x0

    const-string v7, "PackageArchiverService"

    if-nez v5, :cond_2e

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Couldn\'t find installer "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    return-object v6

    .line 490
    :cond_2e
    if-nez v4, :cond_36

    .line 491
    const-string v0, "Couldn\'t get the title of the installer"

    invoke-static {v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    return-object v6

    .line 495
    :cond_36
    iget-object v0, v1, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v8, Landroid/app/ActivityManager;

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 496
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getLauncherLargeIconSize()I

    move-result v8

    .line 498
    .local v8, "iconSize":I
    new-instance v0, Landroid/content/pm/ArchivedPackageInfo;

    move-object/from16 v9, p1

    invoke-direct {v0, v9}, Landroid/content/pm/ArchivedPackageInfo;-><init>(Landroid/content/pm/ArchivedPackageParcel;)V

    move-object v10, v0

    .line 501
    .local v10, "info":Landroid/content/pm/ArchivedPackageInfo;
    :try_start_4c
    invoke-virtual {v10}, Landroid/content/pm/ArchivedPackageInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 502
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual {v10}, Landroid/content/pm/ArchivedPackageInfo;->getLauncherActivities()Ljava/util/List;

    move-result-object v11

    .line 503
    .local v11, "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;"
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 504
    .local v12, "archiveActivityInfos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    const/4 v13, 0x0

    .local v13, "i":I
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    .local v14, "size":I
    :goto_62
    if-ge v13, v14, :cond_aa

    .line 505
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/pm/ArchivedActivityInfo;

    .line 506
    .local v15, "mainActivity":Landroid/content/pm/ArchivedActivityInfo;
    nop

    .line 507
    invoke-virtual {v15}, Landroid/content/pm/ArchivedActivityInfo;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    mul-int/lit8 v16, v13, 0x2

    add-int/lit8 v1, v16, 0x0

    .line 506
    invoke-static {v0, v6, v2, v1, v8}, Lcom/android/server/pm/PackageArchiver;->storeAdaptiveDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;

    move-result-object v1

    .line 508
    .local v1, "iconPath":Ljava/nio/file/Path;
    nop

    .line 509
    invoke-virtual {v15}, Landroid/content/pm/ArchivedActivityInfo;->getMonochromeIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    mul-int/lit8 v16, v13, 0x2

    add-int/lit8 v3, v16, 0x1

    .line 508
    invoke-static {v0, v6, v2, v3, v8}, Lcom/android/server/pm/PackageArchiver;->storeAdaptiveDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;

    move-result-object v3

    .line 510
    .local v3, "monochromePath":Ljava/nio/file/Path;
    new-instance v6, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;

    .line 512
    invoke-virtual {v15}, Landroid/content/pm/ArchivedActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v16

    move-object/from16 v17, v0

    .end local v0    # "packageName":Ljava/lang/String;
    .local v17, "packageName":Ljava/lang/String;
    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 513
    invoke-virtual {v15}, Landroid/content/pm/ArchivedActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-direct {v6, v0, v2, v1, v3}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    move-object v0, v6

    .line 516
    .local v0, "activityInfo":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 504
    nop

    .end local v0    # "activityInfo":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    .end local v1    # "iconPath":Ljava/nio/file/Path;
    .end local v3    # "monochromePath":Ljava/nio/file/Path;
    .end local v15    # "mainActivity":Landroid/content/pm/ArchivedActivityInfo;
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v0, v17

    const/4 v6, 0x0

    goto :goto_62

    .line 520
    .end local v11    # "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;"
    .end local v12    # "archiveActivityInfos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    .end local v13    # "i":I
    .end local v14    # "size":I
    .end local v17    # "packageName":Ljava/lang/String;
    :catch_a8
    move-exception v0

    goto :goto_b2

    .line 504
    .local v0, "packageName":Ljava/lang/String;
    .restart local v11    # "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;"
    .restart local v12    # "archiveActivityInfos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    .restart local v13    # "i":I
    .restart local v14    # "size":I
    :cond_aa
    move-object/from16 v17, v0

    .line 519
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v13    # "i":I
    .end local v14    # "size":I
    .restart local v17    # "packageName":Ljava/lang/String;
    new-instance v0, Lcom/android/server/pm/pkg/ArchiveState;

    invoke-direct {v0, v12, v4}, Lcom/android/server/pm/pkg/ArchiveState;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_b1} :catch_a8

    return-object v0

    .line 520
    .end local v11    # "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;"
    .end local v12    # "archiveActivityInfos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    .end local v17    # "packageName":Ljava/lang/String;
    :goto_b2
    nop

    .line 521
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "Failed to create archive state"

    invoke-static {v7, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 522
    const/4 v1, 0x0

    return-object v1
.end method

.method createArchiveStateInternal(Ljava/lang/String;ILjava/util/List;Ljava/lang/String;)Lcom/android/server/pm/pkg/ArchiveState;
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p4, "installerTitle"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/server/pm/pkg/ArchiveState;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 529
    .local p3, "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 530
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getLauncherLargeIconSize()I

    move-result v0

    .line 532
    .local v0, "iconSize":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v7, v1

    .line 533
    .local v7, "archiveActivityInfos":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v8

    move v9, v1

    .end local v1    # "i":I
    .local v8, "size":I
    .local v9, "i":I
    :goto_1e
    if-ge v9, v8, :cond_4c

    .line 534
    invoke-interface {p3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/content/pm/LauncherActivityInfo;

    .line 535
    .local v10, "mainActivity":Landroid/content/pm/LauncherActivityInfo;
    mul-int/lit8 v1, v9, 0x2

    add-int/lit8 v5, v1, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, v10

    move v4, p2

    move v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/PackageArchiver;->storeIcon(Ljava/lang/String;Landroid/content/pm/LauncherActivityInfo;III)Ljava/nio/file/Path;

    move-result-object v1

    .line 537
    .local v1, "iconPath":Ljava/nio/file/Path;
    new-instance v2, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;

    .line 539
    invoke-virtual {v10}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 540
    invoke-virtual {v10}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v1, v5}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 543
    .local v2, "activityInfo":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    .end local v1    # "iconPath":Ljava/nio/file/Path;
    .end local v2    # "activityInfo":Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    .end local v10    # "mainActivity":Landroid/content/pm/LauncherActivityInfo;
    add-int/lit8 v9, v9, 0x1

    goto :goto_1e

    :cond_4c
    nop

    .line 546
    .end local v8    # "size":I
    .end local v9    # "i":I
    new-instance v1, Lcom/android/server/pm/pkg/ArchiveState;

    invoke-direct {v1, v7, p4}, Lcom/android/server/pm/pkg/ArchiveState;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object v1
.end method

.method decodeIcon(Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;)Landroid/graphics/Bitmap;
    .registers 7
    .param p1, "activityInfo"    # Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1001
    invoke-virtual {p1}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getIconBitmap()Ljava/nio/file/Path;

    move-result-object v0

    .line 1002
    .local v0, "iconBitmap":Ljava/nio/file/Path;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1003
    return-object v1

    .line 1005
    :cond_8
    invoke-interface {v0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1008
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    if-nez v2, :cond_2d

    .line 1009
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Archived icon cannot be decoded "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageArchiverService"

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    return-object v1

    .line 1012
    :cond_2d
    return-object v2
.end method

.method public getArchivedAppIcon(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "user"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "callingPackageName"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 936
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 939
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 940
    .local v0, "snapshot":Lcom/android/server/pm/Computer;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 941
    .local v1, "callingUid":I
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    .line 944
    .local v2, "userId":I
    const/4 v3, 0x0

    :try_start_15
    invoke-static {p1, v0, v1, v2}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v4
    :try_end_19
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_19} :catch_4e

    .line 948
    .local v4, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .line 950
    invoke-direct {p0, v4, v2}, Lcom/android/server/pm/PackageArchiver;->getAnyArchiveState(Lcom/android/server/pm/pkg/PackageStateInternal;I)Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v5

    .line 951
    .local v5, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    if-eqz v5, :cond_2a

    invoke-virtual {v5}, Lcom/android/server/pm/pkg/ArchiveState;->getActivityInfos()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_2b

    :cond_2a
    goto :goto_4d

    .line 958
    :cond_2b
    invoke-virtual {v5}, Lcom/android/server/pm/pkg/ArchiveState;->getActivityInfos()Ljava/util/List;

    move-result-object v3

    const/4 v6, 0x0

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;

    invoke-virtual {p0, v3}, Lcom/android/server/pm/PackageArchiver;->decodeIcon(Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 959
    .local v3, "icon":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_4c

    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v6

    const/16 v7, 0x91

    invoke-virtual {v6, v7, v1, p3}, Landroid/app/AppOpsManager;->checkOp(IILjava/lang/String;)I

    move-result v6

    if-nez v6, :cond_4c

    .line 962
    invoke-virtual {p0, v3}, Lcom/android/server/pm/PackageArchiver;->includeCloudOverlay(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 964
    :cond_4c
    return-object v3

    .line 952
    .end local v3    # "icon":Landroid/graphics/Bitmap;
    :goto_4d
    return-object v3

    .line 945
    .end local v4    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v5    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    :catch_4e
    move-exception v4

    .line 946
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v5, "Package %s couldn\'t be found."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageArchiverService"

    invoke-static {v6, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 947
    return-object v3
.end method

.method getLauncherActivityInfos(Ljava/lang/String;I)Ljava/util/List;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 1089
    new-instance v0, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;I)V

    .line 1090
    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1093
    .local v0, "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    .line 1099
    return-object v0

    .line 1094
    :cond_12
    new-instance v1, Landroid/content/pm/PackageManager$NameNotFoundException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    .line 1095
    const-string v3, "The app %s does not have a main activity."

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method includeCloudOverlay(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 7
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1017
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 1018
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 1019
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x108011c

    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1020
    .local v0, "cloudDrawable":Landroid/graphics/drawable/Drawable;
    if-nez v0, :cond_1d

    .line 1021
    const-string v1, "PackageArchiverService"

    const-string v2, "Unable to locate cloud overlay for archived app!"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    return-object p1

    .line 1024
    :cond_1d
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 1025
    .local v1, "appIconDrawable":Landroid/graphics/drawable/BitmapDrawable;
    sget-object v2, Lcom/android/server/pm/PackageArchiver;->OPACITY_LAYER_FILTER:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 1026
    nop

    .line 1029
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 1030
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    .line 1026
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 1031
    new-instance v2, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/graphics/drawable/Drawable;

    aput-object v1, v3, v4

    const/4 v4, 0x1

    aput-object v0, v3, v4

    invoke-direct {v2, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 1033
    .local v2, "layerDrawable":Landroid/graphics/drawable/LayerDrawable;
    iget-object v3, p0, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    const-class v4, Landroid/app/ActivityManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 1034
    invoke-virtual {v3}, Landroid/app/ActivityManager;->getLauncherLargeIconSize()I

    move-result v3

    .line 1035
    .local v3, "iconSize":I
    invoke-static {v2, v3}, Landroid/content/pm/ArchivedActivityInfo;->drawableToBitmap(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1036
    .local v4, "appIconWithCloudOverlay":Landroid/graphics/Bitmap;
    if-eqz p1, :cond_5e

    .line 1037
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1039
    :cond_5e
    return-object v4
.end method

.method public isAppArchivable(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "user"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 687
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v0, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 691
    .local v0, "snapshot":Lcom/android/server/pm/Computer;
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v7

    .line 692
    .local v7, "userId":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    .line 693
    .local v8, "binderUid":I
    const/4 v5, 0x1

    const-string/jumbo v6, "isAppArchivable"

    const/4 v4, 0x1

    move-object v1, v0

    move v2, v8

    move v3, v7

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 697
    :try_start_1f
    iget-object v1, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    .line 698
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 697
    invoke-static {p1, v1, v2, v7}, Lcom/android/server/pm/PackageArchiver;->getPackageState(Ljava/lang/String;Lcom/android/server/pm/Computer;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1
    :try_end_2d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1f .. :try_end_2d} :catch_5f

    .line 701
    .local v1, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .line 703
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageStateInternal;->getFlags()I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-nez v2, :cond_5e

    .line 704
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageStateInternal;->getFlags()I

    move-result v2

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_40

    goto :goto_5e

    .line 708
    :cond_40
    nop

    .line 709
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v2

    invoke-static {v7, v2}, Landroid/os/UserHandle;->getUid(II)I

    move-result v2

    .line 708
    invoke-direct {p0, p1, v2}, Lcom/android/server/pm/PackageArchiver;->isAppOptedOutOfArchiving(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 710
    return v4

    .line 714
    :cond_50
    :try_start_50
    invoke-static {v1}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2, v7}, Lcom/android/server/pm/PackageArchiver;->verifyInstaller(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 715
    invoke-virtual {p0, p1, v7}, Lcom/android/server/pm/PackageArchiver;->getLauncherActivityInfos(Ljava/lang/String;I)Ljava/util/List;
    :try_end_5a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_50 .. :try_end_5a} :catch_5c

    .line 718
    nop

    .line 720
    return v3

    .line 716
    :catch_5c
    move-exception v2

    .line 717
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v4

    .line 705
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_5e
    :goto_5e
    return v4

    .line 699
    .end local v1    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catch_5f
    move-exception v1

    .line 700
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v2, Landroid/os/ParcelableException;

    invoke-direct {v2, v1}, Landroid/os/ParcelableException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public isIntentResolvedToArchivedApp(Landroid/content/Intent;I)Z
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "userId"    # I

    .line 351
    invoke-static {p1}, Lcom/android/server/pm/PackageArchiver;->getPackageNameFromIntent(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    .line 352
    .local v0, "packageName":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-nez v2, :cond_e

    :cond_d
    goto :goto_60

    .line 355
    :cond_e
    iget-object v2, p0, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    .line 356
    .local v2, "packageState":Lcom/android/server/pm/pkg/PackageState;
    if-nez v2, :cond_1b

    .line 357
    return v1

    .line 359
    :cond_1b
    invoke-interface {v2, p2}, Lcom/android/server/pm/pkg/PackageState;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object v3

    .line 360
    .local v3, "userState":Lcom/android/server/pm/pkg/PackageUserState;
    invoke-static {v3}, Lcom/android/server/pm/PackageArchiver;->isArchived(Lcom/android/server/pm/pkg/PackageUserState;)Z

    move-result v4

    if-nez v4, :cond_26

    .line 361
    return v1

    .line 363
    :cond_26
    nop

    .line 364
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/pm/pkg/ArchiveState;->getActivityInfos()Ljava/util/List;

    move-result-object v4

    .line 365
    .local v4, "archiveActivityInfoList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_30
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4f

    .line 366
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;

    .line 367
    invoke-virtual {v6}, Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;->getOriginalComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4c

    .line 368
    const/4 v1, 0x1

    return v1

    .line 365
    :cond_4c
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    :cond_4f
    nop

    .line 371
    .end local v5    # "i":I
    const-string v5, "Package: %s is archived but component to start main activity cannot be found!"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageArchiverService"

    invoke-static {v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    return v1

    .line 353
    .end local v2    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v3    # "userState":Lcom/android/server/pm/pkg/PackageUserState;
    .end local v4    # "archiveActivityInfoList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/ArchiveState$ArchiveActivityInfo;>;"
    :goto_60
    return v1
.end method

.method notifyUnarchivalListener(ILjava/lang/String;Ljava/lang/String;JLandroid/app/PendingIntent;Ljava/util/Set;I)V
    .registers 25
    .param p1, "status"    # I
    .param p2, "installerPackageName"    # Ljava/lang/String;
    .param p3, "appPackageName"    # Ljava/lang/String;
    .param p4, "requiredStorageBytes"    # J
    .param p6, "userActionIntent"    # Landroid/app/PendingIntent;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Landroid/app/PendingIntent;",
            "Ljava/util/Set<",
            "Landroid/content/IntentSender;",
            ">;I)V"
        }
    .end annotation

    .line 1177
    .local p7, "unarchiveIntentSenders":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/IntentSender;>;"
    move-object/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    move-object v12, v0

    .line 1178
    .local v12, "broadcastIntent":Landroid/content/Intent;
    const-string v0, "android.content.pm.extra.PACKAGE_NAME"

    invoke-virtual {v12, v0, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1179
    const-string v0, "android.content.pm.extra.UNARCHIVE_STATUS"

    invoke-virtual {v12, v0, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1181
    if-eqz v10, :cond_3b

    .line 1182
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/PackageArchiver;->createErrorDialogIntent(ILjava/lang/String;Ljava/lang/String;JLandroid/app/PendingIntent;I)Landroid/content/Intent;

    move-result-object v0

    .line 1185
    .local v0, "dialogIntent":Landroid/content/Intent;
    if-nez v0, :cond_2d

    .line 1187
    return-void

    .line 1189
    :cond_2d
    const-string v1, "android.intent.extra.INTENT"

    invoke-virtual {v12, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1190
    const-string v1, "android.intent.extra.USER"

    invoke-static/range {p8 .. p8}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1193
    .end local v0    # "dialogIntent":Landroid/content/Intent;
    :cond_3b
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v13

    .line 1194
    .local v13, "options":Landroid/app/BroadcastOptions;
    const/4 v0, 0x2

    invoke-virtual {v13, v0}, Landroid/app/BroadcastOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/BroadcastOptions;

    .line 1196
    invoke-interface/range {p7 .. p7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_47
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/content/IntentSender;

    .line 1198
    .local v15, "intentSender":Landroid/content/IntentSender;
    :try_start_54
    iget-object v2, v9, Lcom/android/server/pm/PackageArchiver;->mContext:Landroid/content/Context;

    .line 1199
    invoke-virtual {v13}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v8

    .line 1198
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v15

    move-object v4, v12

    invoke-virtual/range {v1 .. v8}, Landroid/content/IntentSender;->sendIntent(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_63
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_54 .. :try_end_63} :catch_7a
    .catchall {:try_start_54 .. :try_end_63} :catchall_78

    .line 1203
    iget-object v1, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    monitor-enter v1

    .line 1204
    :try_start_66
    iget-object v0, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v11}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1205
    monitor-exit v1

    .line 1206
    :goto_74
    goto :goto_9d

    .line 1205
    :catchall_75
    move-exception v0

    monitor-exit v1
    :try_end_77
    .catchall {:try_start_66 .. :try_end_77} :catchall_75

    throw v0

    .line 1203
    :catchall_78
    move-exception v0

    goto :goto_a1

    .line 1200
    :catch_7a
    move-exception v0

    nop

    .line 1201
    .local v0, "e":Landroid/content/IntentSender$SendIntentException;
    :try_start_7c
    const-string v1, "PackageArchiverService"

    const-string v2, "Failed to send unarchive intent"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8a
    .catchall {:try_start_7c .. :try_end_8a} :catchall_78

    .line 1203
    nop

    .end local v0    # "e":Landroid/content/IntentSender$SendIntentException;
    iget-object v1, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    monitor-enter v1

    .line 1204
    :try_start_8e
    iget-object v0, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v11}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1205
    monitor-exit v1

    goto :goto_74

    .line 1207
    .end local v15    # "intentSender":Landroid/content/IntentSender;
    :goto_9d
    goto :goto_47

    .line 1205
    .restart local v15    # "intentSender":Landroid/content/IntentSender;
    :catchall_9e
    move-exception v0

    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_8e .. :try_end_a0} :catchall_9e

    throw v0

    .line 1203
    :goto_a1
    iget-object v1, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    monitor-enter v1

    .line 1204
    :try_start_a4
    iget-object v2, v9, Lcom/android/server/pm/PackageArchiver;->mLauncherIntentSenders:Ljava/util/Map;

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v11}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1205
    monitor-exit v1
    :try_end_b2
    .catchall {:try_start_a4 .. :try_end_b2} :catchall_b3

    .line 1206
    throw v0

    .line 1205
    :catchall_b3
    move-exception v0

    :try_start_b4
    monitor-exit v1
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b3

    throw v0

    .line 1208
    .end local v15    # "intentSender":Landroid/content/IntentSender;
    :cond_b6
    return-void
.end method

.method requestArchive(Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;Landroid/os/UserHandle;)V
    .registers 27
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "intentSender"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "userHandle"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 209
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    invoke-static/range {p4 .. p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    invoke-static/range {p5 .. p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    nop

    .line 216
    invoke-virtual/range {p5 .. p5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v11, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 215
    const-string v1, "Requested archival of package %s for user %s."

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 214
    const-string v1, "PackageArchiverService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v0, v10, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v12

    .line 218
    .local v12, "snapshot":Lcom/android/server/pm/Computer;
    invoke-virtual/range {p5 .. p5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v13

    .line 219
    .local v13, "binderUserId":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v14

    .line 220
    .local v14, "binderUid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v15

    .line 221
    .local v15, "binderPid":I
    invoke-static {v14}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRootOrShell(I)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 222
    const-wide/16 v2, 0x0

    move-object/from16 v9, p2

    invoke-interface {v12, v9, v2, v3, v13}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    invoke-static {v0, v14}, Lcom/android/server/pm/PackageArchiver;->verifyCaller(II)V

    goto :goto_4e

    .line 221
    :cond_4c
    move-object/from16 v9, p2

    .line 225
    :goto_4e
    and-int/lit8 v0, p3, 0x2

    const/4 v8, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_56

    move v0, v2

    goto :goto_57

    :cond_56
    move v0, v8

    :goto_57
    move/from16 v16, v0

    .line 226
    .local v16, "deleteAllUsers":Z
    if-eqz v16, :cond_68

    iget-object v0, v10, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    goto :goto_6c

    .line 227
    :cond_68
    new-array v0, v2, [I

    aput v13, v0, v8

    :goto_6c
    move-object v7, v0

    .line 228
    .local v7, "users":[I
    array-length v0, v7

    move v6, v8

    :goto_6f
    if-ge v6, v0, :cond_8e

    aget v17, v7, v6

    .line 229
    .local v17, "userId":I
    const/16 v18, 0x1

    const-string v19, "archiveApp"

    const/4 v5, 0x1

    move-object v2, v12

    move v3, v14

    move/from16 v4, v17

    move/from16 v20, v6

    move/from16 v6, v18

    move-object/from16 v18, v12

    move-object v12, v7

    .end local v7    # "users":[I
    .local v12, "users":[I
    .local v18, "snapshot":Lcom/android/server/pm/Computer;
    move-object/from16 v7, v19

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 228
    .end local v17    # "userId":I
    add-int/lit8 v6, v20, 0x1

    move-object v7, v12

    move-object/from16 v12, v18

    goto :goto_6f

    .line 233
    .end local v18    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v7    # "users":[I
    .local v12, "snapshot":Lcom/android/server/pm/Computer;
    :cond_8e
    move-object/from16 v18, v12

    move-object v12, v7

    .end local v7    # "users":[I
    .local v12, "users":[I
    .restart local v18    # "snapshot":Lcom/android/server/pm/Computer;
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageArchiver;->verifyUninstallPermissions()V

    .line 235
    array-length v0, v12

    new-array v7, v0, [Ljava/util/concurrent/CompletableFuture;

    .line 237
    .local v7, "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :try_start_98
    array-length v2, v12
    :try_end_99
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_98 .. :try_end_99} :catch_e3

    .local v2, "size":I
    :goto_99
    if-ge v0, v2, :cond_ae

    .line 238
    :try_start_9b
    aget v3, v12, v0

    invoke-direct {v10, v11, v3}, Lcom/android/server/pm/PackageArchiver;->createAndStoreArchiveState(Ljava/lang/String;I)Ljava/util/concurrent/CompletableFuture;

    move-result-object v3

    aput-object v3, v7, v0
    :try_end_a3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9b .. :try_end_a3} :catch_a6

    .line 237
    add-int/lit8 v0, v0, 0x1

    goto :goto_99

    .line 240
    .end local v0    # "i":I
    .end local v2    # "size":I
    :catch_a6
    move-exception v0

    move-object/from16 v2, p4

    move-object/from16 v19, v7

    move-object/from16 v20, v12

    goto :goto_ea

    .line 237
    .restart local v0    # "i":I
    .restart local v2    # "size":I
    :cond_ae
    nop

    .line 244
    .end local v0    # "i":I
    .end local v2    # "size":I
    nop

    .line 246
    nop

    .line 247
    if-eqz v16, :cond_b4

    const/4 v8, 0x2

    :cond_b4
    or-int/lit8 v0, v8, 0x11

    .line 249
    .local v0, "deleteFlags":I
    invoke-static {v7}, Ljava/util/concurrent/CompletableFuture;->allOf([Ljava/util/concurrent/CompletableFuture;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v8

    new-instance v6, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda6;

    move-object v1, v6

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move v5, v0

    move/from16 v17, v0

    move-object v0, v6

    .end local v0    # "deleteFlags":I
    .local v17, "deleteFlags":I
    move-object/from16 v6, p4

    move-object/from16 v19, v7

    .end local v7    # "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    .local v19, "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    move v7, v13

    move-object/from16 v20, v12

    move-object v12, v8

    .end local v12    # "users":[I
    .local v20, "users":[I
    move v8, v14

    move v9, v15

    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;III)V

    invoke-virtual {v12, v0}, Ljava/util/concurrent/CompletableFuture;->thenAccept(Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    new-instance v1, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda7;

    move-object/from16 v2, p4

    invoke-direct {v1, v10, v11, v2}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/content/IntentSender;)V

    .line 259
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 267
    return-void

    .line 240
    .end local v17    # "deleteFlags":I
    .end local v19    # "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    .end local v20    # "users":[I
    .restart local v7    # "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    .restart local v12    # "users":[I
    :catch_e3
    move-exception v0

    move-object/from16 v2, p4

    move-object/from16 v19, v7

    move-object/from16 v20, v12

    .end local v7    # "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    .end local v12    # "users":[I
    .restart local v19    # "archiveStateStored":[Ljava/util/concurrent/CompletableFuture;, "[Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    .restart local v20    # "users":[I
    :goto_ea
    nop

    .line 241
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    nop

    .line 242
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v11, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 241
    const-string v4, "Failed to archive %s with message %s"

    invoke-static {v4, v3}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    new-instance v1, Landroid/os/ParcelableException;

    invoke-direct {v1, v0}, Landroid/os/ParcelableException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method requestArchive(Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;)V
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "intentSender"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userHandle"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 200
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/PackageArchiver;->requestArchive(Ljava/lang/String;Ljava/lang/String;ILandroid/content/IntentSender;Landroid/os/UserHandle;)V

    .line 201
    return-void
.end method

.method requestUnarchive(Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;)V
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "statusReceiver"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userHandle"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 746
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageArchiver;->requestUnarchive(Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;Z)V

    .line 748
    return-void
.end method

.method public requestUnarchiveOnActivityStart(Landroid/content/Intent;Ljava/lang/String;II)I
    .registers 20
    .param p1, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "callerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .param p4, "callingUid"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 277
    move-object v7, p0

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-static/range {p1 .. p1}, Lcom/android/server/pm/PackageArchiver;->getPackageNameFromIntent(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v11

    .line 278
    .local v11, "packageName":Ljava/lang/String;
    const/16 v0, -0x5c

    const-string v12, "PackageArchiverService"

    if-nez v11, :cond_18

    .line 279
    const-string/jumbo v1, "packageName cannot be null for unarchival!"

    invoke-static {v12, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return v0

    .line 282
    :cond_18
    if-nez v8, :cond_20

    .line 283
    const-string v1, "callerPackageName cannot be null for unarchival!"

    invoke-static {v12, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    return v0

    .line 287
    :cond_20
    invoke-direct {p0, v9}, Lcom/android/server/pm/PackageArchiver;->getParentUserId(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/pm/PackageArchiver;->getCurrentLauncherPackageName(I)Ljava/lang/String;

    move-result-object v13

    .line 288
    .local v13, "currentLauncherPackageName":Ljava/lang/String;
    if-eqz v13, :cond_30

    invoke-static {v8, v13}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_44

    :cond_30
    const/16 v0, 0x7d0

    if-eq v10, v0, :cond_44

    .line 291
    const-string v0, "callerPackageName: %s does not qualify for unarchival of package: %s!"

    filled-new-array {v8, v11}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    const/16 v0, -0x5e

    return v0

    .line 298
    :cond_44
    const/16 v14, 0x66

    :try_start_46
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v0

    const/16 v1, 0x92

    invoke-virtual {v0, v1, v10, v8}, Landroid/app/AppOpsManager;->checkOp(IILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_56

    move v0, v3

    goto :goto_57

    :cond_56
    move v0, v2

    .line 301
    .local v0, "openAppDetailsIfOngoingUnarchival":Z
    :goto_57
    if-eqz v0, :cond_6e

    .line 302
    invoke-direct {p0, v11, v9}, Lcom/android/server/pm/PackageArchiver;->getActiveUnarchivalSession(Ljava/lang/String;I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v4

    .line 304
    .local v4, "activeUnarchivalSession":Landroid/content/pm/PackageInstaller$SessionInfo;
    if-eqz v4, :cond_6e

    .line 305
    iget-object v1, v7, Lcom/android/server/pm/PackageArchiver;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v11, v4}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/pm/PackageArchiver;Ljava/lang/String;Landroid/content/pm/PackageInstaller$SessionInfo;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 311
    return v14

    .line 323
    .end local v0    # "openAppDetailsIfOngoingUnarchival":Z
    .end local v4    # "activeUnarchivalSession":Landroid/content/pm/PackageInstaller$SessionInfo;
    :catchall_6c
    move-exception v0

    goto :goto_99

    .line 315
    .restart local v0    # "openAppDetailsIfOngoingUnarchival":Z
    :cond_6e
    const-string v4, "Unarchival is starting for: %s"

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    nop

    .line 318
    invoke-direct {p0, v9, v11}, Lcom/android/server/pm/PackageArchiver;->getOrCreateLauncherListener(ILjava/lang/String;)Landroid/content/IntentSender;

    move-result-object v4

    .line 319
    invoke-static/range {p3 .. p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 320
    invoke-direct {p0}, Lcom/android/server/pm/PackageArchiver;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v6

    invoke-virtual {v6, v1, v10, v8}, Landroid/app/AppOpsManager;->checkOp(IILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_90

    move v6, v3

    goto :goto_91

    :cond_90
    move v6, v2

    .line 317
    :goto_91
    move-object v1, p0

    move-object v2, v11

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/PackageArchiver;->requestUnarchive(Ljava/lang/String;Ljava/lang/String;Landroid/content/IntentSender;Landroid/os/UserHandle;Z)V
    :try_end_98
    .catchall {:try_start_46 .. :try_end_98} :catchall_6c

    .line 327
    .end local v0    # "openAppDetailsIfOngoingUnarchival":Z
    goto :goto_ac

    .line 323
    :goto_99
    nop

    .line 324
    .local v0, "t":Ljava/lang/Throwable;
    nop

    .line 326
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v11, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 324
    const-string v2, "Unexpected error occurred while unarchiving package %s: %s."

    invoke-static {v2, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_ac
    return v14
.end method

.method storeIcon(Ljava/lang/String;Landroid/content/pm/LauncherActivityInfo;III)Ljava/nio/file/Path;
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "mainActivity"    # Landroid/content/pm/LauncherActivityInfo;
    .param p3, "userId"    # I
    .param p4, "index"    # I
    .param p5, "iconSize"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 552
    invoke-virtual {p2}, Landroid/content/pm/LauncherActivityInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    move-result v0

    .line 553
    .local v0, "iconResourceId":I
    if-nez v0, :cond_c

    .line 555
    const/4 v1, 0x0

    return-object v1

    .line 557
    :cond_c
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/content/pm/LauncherActivityInfo;->getIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {p1, v1, p3, p4, p5}, Lcom/android/server/pm/PackageArchiver;->storeDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)Ljava/nio/file/Path;

    move-result-object v1

    return-object v1
.end method

.method public verifySupportsUnarchival(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "installerPackage"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 655
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 656
    return v1

    .line 659
    :cond_8
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.UNARCHIVE_PACKAGE"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 661
    .local v0, "intent":Landroid/content/Intent;
    new-instance v2, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p2}, Lcom/android/server/pm/PackageArchiver$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/PackageArchiver;Landroid/content/Intent;I)V

    .line 662
    invoke-static {v2}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ParceledListSlice;

    .line 665
    .local v2, "intentReceivers":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2b

    const/4 v1, 0x1

    :cond_2b
    return v1
.end method
