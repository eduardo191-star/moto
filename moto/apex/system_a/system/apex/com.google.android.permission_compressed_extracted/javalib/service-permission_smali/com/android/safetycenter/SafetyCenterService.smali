.class public final Lcom/android/safetycenter/SafetyCenterService;
.super Lcom/android/server/SystemService;
.source "SafetyCenterService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/SafetyCenterService$Stub;,
        Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;,
        Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;,
        Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;,
        Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;,
        Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SafetyCenterService"


# instance fields
.field private final mApiLock:Lcom/android/safetycenter/ApiLock;

.field private volatile mConfigAvailable:Z

.field private final mDeviceSupportsSafetyCenter:Z

.field private final mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

.field private final mNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

.field private final mSafetyCenterBroadcastDispatcher:Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

.field private final mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

.field private final mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

.field private final mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

.field private final mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

.field private final mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

.field private final mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

.field private final mSafetySourceDataFix:Lcom/android/safetycenter/data/SafetySourceDataFix;


# direct methods
.method static bridge synthetic -$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceSupportsSafetyCenter(Lcom/android/safetycenter/SafetyCenterService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mDeviceSupportsSafetyCenter:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationChannels(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationSender(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterBroadcastDispatcher(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterBroadcastDispatcher:Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterConfigReader(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterConfigReader;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterDataFactory(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterRefreshTracker(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterRefreshTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterResourcesApk(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetyCenterTimeouts(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterTimeouts;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafetySourceDataFix(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetySourceDataFix;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetySourceDataFix:Lcom/android/safetycenter/data/SafetySourceDataFix;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcanUseSafetyCenter(Lcom/android/safetycenter/SafetyCenterService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService;->canUseSafetyCenter()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearDataLocked(Lcom/android/safetycenter/SafetyCenterService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService;->clearDataLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchPendingIntent(Lcom/android/safetycenter/SafetyCenterService;Landroid/app/PendingIntent;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService;->dispatchPendingIntent(Landroid/app/PendingIntent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdumpLocked(Lcom/android/safetycenter/SafetyCenterService;Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService;->dumpLocked(Ljava/io/PrintWriter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexecuteIssueActionInternal(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;Ljava/lang/Integer;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterService;->executeIssueActionInternal(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;Ljava/lang/Integer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUser(Lcom/android/safetycenter/SafetyCenterService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService;->removeUser(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUserAndData(Lcom/android/safetycenter/SafetyCenterService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService;->removeUserAndData(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterService;->startRefreshingSafetySourcesLocked(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;IILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterService;->startRefreshingSafetySourcesLocked(IILjava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisProfileAddedOrAvailable(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->isProfileAddedOrAvailable(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisProfileUnavailable(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->isProfileUnavailable(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisUserIdValidForAction(Ljava/lang/String;ILandroid/content/Context;)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterService;->isUserIdValidForAction(Ljava/lang/String;ILandroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisUserOrProfileRemoved(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->isUserOrProfileRemoved(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 11

    .line 154
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 111
    new-instance v0, Lcom/android/safetycenter/ApiLock;

    invoke-direct {v0}, Lcom/android/safetycenter/ApiLock;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    .line 113
    new-instance v1, Lcom/android/safetycenter/SafetyCenterTimeouts;

    invoke-direct {v1}, Lcom/android/safetycenter/SafetyCenterTimeouts;-><init>()V

    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

    const/4 v1, 0x0

    .line 151
    iput-boolean v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mConfigAvailable:Z

    .line 155
    new-instance v4, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-direct {v4, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 156
    new-instance v5, Lcom/android/safetycenter/SafetyCenterConfigReader;

    invoke-direct {v5, v4}, Lcom/android/safetycenter/SafetyCenterConfigReader;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    iput-object v5, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 157
    new-instance v6, Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-direct {v6, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    .line 158
    new-instance v7, Lcom/android/safetycenter/PendingIntentFactory;

    invoke-direct {v7, p1, v4}, Lcom/android/safetycenter/PendingIntentFactory;-><init>(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    .line 160
    new-instance v1, Lcom/android/safetycenter/data/SafetySourceDataFix;

    invoke-direct {v1, p1, v7, v5}, Lcom/android/safetycenter/data/SafetySourceDataFix;-><init>(Landroid/content/Context;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/SafetyCenterConfigReader;)V

    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetySourceDataFix:Lcom/android/safetycenter/data/SafetySourceDataFix;

    .line 162
    new-instance v8, Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-direct {v8, p1, v5, v6, v0}, Lcom/android/safetycenter/data/SafetyCenterDataManager;-><init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/ApiLock;)V

    iput-object v8, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 165
    new-instance v2, Lcom/android/safetycenter/SafetyCenterDataFactory;

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/android/safetycenter/SafetyCenterDataFactory;-><init>(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V

    iput-object v2, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    .line 173
    new-instance p1, Lcom/android/safetycenter/SafetyCenterListeners;

    invoke-direct {p1, v2}, Lcom/android/safetycenter/SafetyCenterListeners;-><init>(Lcom/android/safetycenter/SafetyCenterDataFactory;)V

    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    .line 174
    new-instance v0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    invoke-direct {v0, v4}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    .line 176
    invoke-static {v3, v4, v0, v8}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->newInstance(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;Lcom/android/safetycenter/data/SafetyCenterDataManager;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    move-result-object v0

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    .line 181
    new-instance v1, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    invoke-direct {v1, v3, v5, v6, v8}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;-><init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V

    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterBroadcastDispatcher:Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    .line 187
    new-instance v1, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    invoke-direct {v1, v0, p1}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;-><init>(Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;Lcom/android/safetycenter/SafetyCenterListeners;)V

    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    .line 190
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 192
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "bool"

    const-string v2, "android"

    .line 193
    const-string v3, "config_enableSafetyCenter"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 191
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/safetycenter/SafetyCenterService;->mDeviceSupportsSafetyCenter:Z

    return-void
.end method

.method private canUseSafetyCenter()Z
    .registers 2

    .line 1060
    iget-boolean v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mDeviceSupportsSafetyCenter:Z

    if-eqz v0, :cond_a

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mConfigAvailable:Z

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private clearDataLocked()V
    .registers 2

    .line 1375
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v0}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->clear()V

    .line 1376
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterTimeouts;->clear()V

    .line 1377
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefresh()V

    .line 1378
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    invoke-virtual {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->cancelAllNotifications()V

    return-void
.end method

.method private dispatchPendingIntent(Landroid/app/PendingIntent;)Z
    .registers 3

    const/4 v0, 0x0

    .line 1360
    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/SafetyCenterService;->dispatchPendingIntent(Landroid/app/PendingIntent;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method private dispatchPendingIntent(Landroid/app/PendingIntent;Ljava/lang/Integer;)Z
    .registers 4

    if-eqz p2, :cond_f

    .line 1366
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "android.permission.START_TASKS_FROM_RECENTS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_f

    const/4 p2, 0x0

    .line 1370
    :cond_f
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;->trySend(Landroid/app/PendingIntent;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method private dumpLocked(Ljava/io/PrintWriter;)V
    .registers 4

    .line 1384
    const-string v0, "SERVICE"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1385
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\tSafetyCenterService{mDeviceSupportsSafetyCenter="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mDeviceSupportsSafetyCenter:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mConfigAvailable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mConfigAvailable:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1392
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method private executeIssueActionInternal(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;Ljava/lang/Integer;)V
    .registers 9

    .line 1313
    const-string v0, "Starting resolving action for: "

    const-string v1, "Error dispatching action: "

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v2

    .line 1314
    :try_start_7
    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 1315
    invoke-virtual {v3, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object v3

    if-nez v3, :cond_1a

    .line 1318
    const-string p0, "SafetyCenterService"

    const-string p1, "Attempt to execute an issue action that is not provided by the source, that was dismissed, or is already in flight"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1324
    monitor-exit v2

    return-void

    :catchall_18
    move-exception p0

    goto :goto_8f

    .line 1326
    :cond_1a
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue$Action;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v4

    .line 1327
    invoke-direct {p0, v4, p3}, Lcom/android/safetycenter/SafetyCenterService;->dispatchPendingIntent(Landroid/app/PendingIntent;Ljava/lang/Integer;)Z

    move-result p3

    if-nez p3, :cond_5a

    .line 1328
    const-string p3, "SafetyCenterService"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1331
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1328
    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1333
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue$Action;->willResolve()Z

    move-result p1
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_18

    .line 1337
    iget-object p3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    if-eqz p1, :cond_48

    .line 1334
    :try_start_41
    const-string p1, "resolving_action_error"

    .line 1335
    invoke-virtual {p3, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4e

    .line 1337
    :cond_48
    const-string p1, "redirecting_error"

    invoke-virtual {p3, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1339
    :goto_4e
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    new-instance p3, Landroid/safetycenter/SafetyCenterErrorDetails;

    invoke-direct {p3, p1}, Landroid/safetycenter/SafetyCenterErrorDetails;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p2, p3}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverErrorForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;Landroid/safetycenter/SafetyCenterErrorDetails;)V

    .line 1341
    monitor-exit v2

    return-void

    .line 1343
    :cond_5a
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue$Action;->willResolve()Z

    move-result p3

    if-eqz p3, :cond_8d

    .line 1344
    const-string p3, "SafetyCenterService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1347
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1344
    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1348
    iget-object p3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p3, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->markSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V

    .line 1350
    new-instance p3, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;

    invoke-direct {p3, p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;)V

    .line 1352
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

    .line 1353
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResolvingActionTimeout()Ljava/time/Duration;

    move-result-object v0

    .line 1352
    invoke-virtual {p1, p3, v0}, Lcom/android/safetycenter/SafetyCenterTimeouts;->add(Ljava/lang/Runnable;Ljava/time/Duration;)V

    .line 1354
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V

    .line 1356
    :cond_8d
    monitor-exit v2

    return-void

    :goto_8f
    monitor-exit v2
    :try_end_90
    .catchall {:try_start_41 .. :try_end_90} :catchall_18

    throw p0
.end method

.method private static isProfileAddedOrAvailable(Ljava/lang/String;)Z
    .registers 4

    .line 1224
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    .line 1225
    const-string v0, "android.intent.action.PROFILE_AVAILABLE"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "android.intent.action.PROFILE_ADDED"

    .line 1226
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    return v2

    :cond_1a
    :goto_1a
    return v1

    .line 1228
    :cond_1b
    const-string v0, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    .line 1229
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_2d

    :cond_2c
    return v2

    :cond_2d
    :goto_2d
    return v1
.end method

.method private static isProfileUnavailable(Ljava/lang/String;)Z
    .registers 2

    .line 1217
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1218
    const-string v0, "android.intent.action.PROFILE_UNAVAILABLE"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1220
    :cond_d
    const-string v0, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isUserIdValidForAction(Ljava/lang/String;ILandroid/content/Context;)Z
    .registers 7

    .line 1184
    invoke-static {p1, p2}, Lcom/android/safetycenter/UserProfileGroup;->isSupported(ILandroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Received broadcast for user id: "

    const-string v3, "SafetyCenterService"

    if-nez v0, :cond_20

    .line 1185
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", which is an unsupported user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1190
    :cond_20
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 1191
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    if-eq p1, v0, :cond_43

    .line 1192
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", which is not the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1199
    :cond_43
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->isProfileAddedOrAvailable(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_64

    invoke-static {p1, p2}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_64

    .line 1200
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", which does not exist"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_64
    const/4 p0, 0x1

    return p0
.end method

.method private static isUserOrProfileRemoved(Ljava/lang/String;)Z
    .registers 2

    .line 1207
    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 1210
    :cond_a
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1211
    const-string v0, "android.intent.action.PROFILE_REMOVED"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1213
    :cond_17
    const-string v0, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private newSafetyCenterPullAtomCallbackLocked()Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;
    .registers 7

    .line 273
    new-instance v0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;

    .line 274
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;-><init>(Landroid/content/Context;Lcom/android/safetycenter/ApiLock;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterDataFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V

    return-object v0
.end method

.method private registerSafetyCenterEnabledListenerLocked()V
    .registers 4

    .line 248
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 251
    :cond_7
    new-instance v0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V

    .line 252
    const-string v1, "privacy"

    .line 254
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 252
    invoke-static {v1, v2, v0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 259
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService;->setInitialStateLocked(Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;)V

    return-void
.end method

.method private registerSafetyCenterPullAtomCallback(Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;)V
    .registers 5

    .line 284
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/app/StatsManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/StatsManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/app/StatsManager;

    const/4 v0, 0x0

    .line 288
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    const/16 v2, 0x27ac

    .line 285
    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    return-void
.end method

.method private removeUser(I)V
    .registers 3

    const/4 v0, 0x0

    .line 1237
    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/SafetyCenterService;->removeUser(IZ)V

    return-void
.end method

.method private removeUser(IZ)V
    .registers 6

    .line 1241
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v0

    .line 1242
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v1

    .line 1243
    :try_start_b
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    invoke-virtual {v2, p1}, Lcom/android/safetycenter/SafetyCenterListeners;->clearForUser(I)V

    .line 1244
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {v2, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefreshForUser(I)V

    if-eqz p2, :cond_24

    .line 1247
    iget-object p2, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p2, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->clearForUser(I)V

    .line 1248
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    invoke-virtual {p0, v0, p1}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V

    goto :goto_29

    :catchall_22
    move-exception p0

    goto :goto_2b

    .line 1250
    :cond_24
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverDataForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;)V

    .line 1252
    :goto_29
    monitor-exit v1

    return-void

    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_b .. :try_end_2c} :catchall_22

    throw p0
.end method

.method private removeUserAndData(I)V
    .registers 3

    const/4 v0, 0x1

    .line 1233
    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/SafetyCenterService;->removeUser(IZ)V

    return-void
.end method

.method private setInitialStateLocked(Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;)V
    .registers 2

    .line 268
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->-$$Nest$msetInitialStateLocked(Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;)V

    return-void
.end method

.method private startRefreshingSafetySourcesLocked(II)V
    .registers 4

    .line 1260
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object p2

    const/4 v0, 0x0

    .line 1258
    invoke-direct {p0, p1, p2, v0}, Lcom/android/safetycenter/SafetyCenterService;->startRefreshingSafetySourcesLocked(ILcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)V

    return-void
.end method

.method private startRefreshingSafetySourcesLocked(IILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1271
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object p2

    .line 1269
    invoke-direct {p0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterService;->startRefreshingSafetySourcesLocked(ILcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)V

    return-void
.end method

.method private startRefreshingSafetySourcesLocked(ILcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/safetycenter/UserProfileGroup;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1280
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterBroadcastDispatcher:Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    .line 1281
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendRefreshSafetySources(ILcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_9

    return-void

    .line 1287
    :cond_9
    new-instance v0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;-><init>(Lcom/android/safetycenter/SafetyCenterService;Ljava/lang/String;ILcom/android/safetycenter/UserProfileGroup;)V

    .line 1289
    iget-object p3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterTimeouts:Lcom/android/safetycenter/SafetyCenterTimeouts;

    .line 1290
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getRefreshSourcesTimeout(I)Ljava/time/Duration;

    move-result-object p1

    .line 1289
    invoke-virtual {p3, v0, p1}, Lcom/android/safetycenter/SafetyCenterTimeouts;->add(Ljava/lang/Runnable;Ljava/time/Duration;)V

    .line 1292
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V

    return-void
.end method


# virtual methods
.method public executeIssueActionInternal(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V
    .registers 4

    .line 1303
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 1305
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    invoke-static {v1, v0}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v0

    const/4 v1, 0x0

    .line 1306
    invoke-direct {p0, p1, v0, v1}, Lcom/android/safetycenter/SafetyCenterService;->executeIssueActionInternal(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;Ljava/lang/Integer;)V

    return-void
.end method

.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_1d

    .line 234
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService;->canUseSafetyCenter()Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_1d

    .line 239
    :cond_b
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter p1

    .line 240
    :try_start_e
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService;->registerSafetyCenterEnabledListenerLocked()V

    .line 241
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService;->newSafetyCenterPullAtomCallbackLocked()Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;

    move-result-object v0

    .line 242
    monitor-exit p1
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_1a

    .line 243
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService;->registerSafetyCenterPullAtomCallback(Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;)V

    return-void

    :catchall_1a
    move-exception p0

    .line 242
    :try_start_1b
    monitor-exit p1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0

    :cond_1d
    :goto_1d
    return-void
.end method

.method public onStart()V
    .registers 7

    .line 199
    const-string v0, "safety_center"

    new-instance v1, Lcom/android/safetycenter/SafetyCenterService$Stub;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/safetycenter/SafetyCenterService$Stub;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 200
    iget-boolean v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mDeviceSupportsSafetyCenter:Z

    if-nez v0, :cond_17

    .line 201
    const-string p0, "SafetyCenterService"

    const-string v0, "Device does not support Safety Center, it will be disabled"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 205
    :cond_17
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v0

    .line 206
    :try_start_1a
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->init()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 208
    const-string p0, "SafetyCenterService"

    const-string v1, "Cannot init Safety Center resources, Safety Center will be disabled"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p0

    goto :goto_77

    .line 212
    :cond_2d
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterFlags;->init(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    .line 214
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    invoke-virtual {v1}, Lcom/android/safetycenter/SafetyCenterConfigReader;->loadConfig()Z

    move-result v1

    if-nez v1, :cond_43

    .line 215
    const-string p0, "SafetyCenterService"

    const-string v1, "Cannot init Safety Center config, Safety Center will be disabled"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    monitor-exit v0

    return-void

    :cond_43
    const/4 v1, 0x1

    .line 219
    iput-boolean v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mConfigAvailable:Z

    .line 220
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->loadPersistableDataStateFromFile()V

    .line 221
    new-instance v1, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;

    invoke-direct {v1, p0, v2}, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->register(Landroid/content/Context;)V

    .line 222
    new-instance v1, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterService;->mApiLock:Lcom/android/safetycenter/ApiLock;

    invoke-direct {v1, p0, v3, v4, v5}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/data/SafetyCenterDataManager;Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;Lcom/android/safetycenter/ApiLock;)V

    .line 227
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->register(Landroid/content/Context;)V

    .line 228
    new-instance v1, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;

    invoke-direct {v1, p0, v2}, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;-><init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->register(Landroid/content/Context;)V

    .line 229
    monitor-exit v0

    return-void

    :goto_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_1a .. :try_end_78} :catchall_2b

    throw p0
.end method
