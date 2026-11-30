.class public Lcom/android/server/notification/PreferencesHelper;
.super Ljava/lang/Object;
.source "PreferencesHelper.java"

# interfaces
.implements Lcom/android/server/notification/RankingConfig;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/PreferencesHelper$PackagePreferences;,
        Lcom/android/server/notification/PreferencesHelper$Delegate;,
        Lcom/android/server/notification/PreferencesHelper$LockableAppFields;
    }
.end annotation


# static fields
.field private static final ATT_ALLOW_BUBBLE:Ljava/lang/String; = "allow_bubble"

.field private static final ATT_APP_USER_LOCKED_FIELDS:Ljava/lang/String; = "app_user_locked_fields"

.field private static final ATT_CREATION_TIME:Ljava/lang/String; = "creation_time"

.field private static final ATT_ENABLED:Ljava/lang/String; = "enabled"

.field private static final ATT_HIDE_SILENT:Ljava/lang/String; = "hide_gentle"

.field private static final ATT_ID:Ljava/lang/String; = "id"

.field private static final ATT_IMPORTANCE:Ljava/lang/String; = "importance"

.field private static final ATT_NAME:Ljava/lang/String; = "name"

.field private static final ATT_PRIORITY:Ljava/lang/String; = "priority"

.field private static final ATT_SENT_INVALID_MESSAGE:Ljava/lang/String; = "sent_invalid_msg"

.field private static final ATT_SENT_VALID_BUBBLE:Ljava/lang/String; = "sent_valid_bubble"

.field private static final ATT_SENT_VALID_MESSAGE:Ljava/lang/String; = "sent_valid_msg"

.field private static final ATT_SHOW_BADGE:Ljava/lang/String; = "show_badge"

.field private static final ATT_UID:Ljava/lang/String; = "uid"

.field private static final ATT_USERID:Ljava/lang/String; = "userid"

.field private static final ATT_USER_DEMOTED_INVALID_MSG_APP:Ljava/lang/String; = "user_demote_msg_app"

.field private static final ATT_VERSION:Ljava/lang/String; = "version"

.field private static final ATT_VISIBILITY:Ljava/lang/String; = "visibility"

.field private static final DEFAULT_APP_LOCKED_IMPORTANCE:Z = false

.field static final DEFAULT_BUBBLES_ENABLED:Z = true

.field static final DEFAULT_BUBBLE_PREFERENCE:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final DEFAULT_HIDE_SILENT_STATUS_BAR_ICONS:Z = false
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final DEFAULT_IMPORTANCE:I = -0x3e8

.field private static final DEFAULT_LOCKED_APP_FIELDS:I = 0x0

.field private static final DEFAULT_PRIORITY:I = 0x0

.field private static final DEFAULT_SHOW_BADGE:Z = true

.field private static final DEFAULT_VISIBILITY:I = -0x3e8

.field static final NOTIFICATION_CHANNEL_COUNT_LIMIT:I = 0x1388
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final NOTIFICATION_CHANNEL_DELETION_RETENTION_DAYS:I = 0x1e

.field static final NOTIFICATION_CHANNEL_GROUP_COUNT_LIMIT:I = 0x1770
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final NOTIFICATION_CHANNEL_GROUP_PULL_LIMIT:I = 0x3e8

.field private static final NOTIFICATION_CHANNEL_PULL_LIMIT:I = 0x7d0

.field private static final NOTIFICATION_PREFERENCES_PULL_LIMIT:I = 0x3e8

.field private static final NOTIFICATION_UPDATE_LOG_SUBTYPE_FROM_APP:I = 0x0

.field private static final NOTIFICATION_UPDATE_LOG_SUBTYPE_FROM_USER:I = 0x1

.field private static final PREF_GRACE_PERIOD_MS:J

.field private static final TAG:Ljava/lang/String; = "NotificationPrefHelper"

.field private static final TAG_CHANNEL:Ljava/lang/String; = "channel"

.field private static final TAG_DELEGATE:Ljava/lang/String; = "delegate"

.field private static final TAG_GROUP:Ljava/lang/String; = "channelGroup"

.field private static final TAG_PACKAGE:Ljava/lang/String; = "package"

.field static final TAG_RANKING:Ljava/lang/String; = "ranking"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final TAG_STATUS_ICONS:Ljava/lang/String; = "silent_status_icons"

.field private static final XML_VERSION_BUBBLES_UPGRADE:I = 0x1

.field private static final XML_VERSION_NOTIF_PERMISSION:I = 0x3

.field private static final XML_VERSION_REVIEW_PERMISSIONS_NOTIFICATION:I = 0x4


# instance fields
.field private final XML_VERSION:I

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private mBadgingEnabled:Landroid/util/SparseBooleanArray;

.field private mBubblesEnabled:Landroid/util/SparseBooleanArray;

.field mClock:Ljava/time/Clock;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserHasChannelsBypassingDnd:Z

.field private mHideSilentStatusBarIcons:Z

.field private mIsMediaNotificationFilteringEnabled:Z

.field private final mLock:Ljava/lang/Object;

.field private mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

.field private mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

.field private final mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

.field private final mPackagePreferences:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/PreferencesHelper$PackagePreferences;",
            ">;"
        }
    .end annotation
.end field

.field private final mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mPm:Landroid/content/pm/PackageManager;

.field private final mRankingHandler:Lcom/android/server/notification/RankingHandler;

.field private final mRestoredWithoutUids:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/PreferencesHelper$PackagePreferences;",
            ">;"
        }
    .end annotation
.end field

.field private final mShowReviewPermissionsNotification:Z

.field private final mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

.field private final mUserProfiles:Lcom/android/server/notification/ManagedServices$UserProfiles;

.field private final mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 120
    const-wide/16 v0, 0x2

    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/notification/PreferencesHelper;->PREF_GRACE_PERIOD_MS:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/pm/PackageManager;Lcom/android/server/notification/RankingHandler;Lcom/android/server/notification/ZenModeHelper;Lcom/android/server/notification/PermissionHelper;Landroid/permission/PermissionManager;Lcom/android/server/notification/NotificationChannelLogger;Landroid/app/AppOpsManager;Lcom/android/server/notification/ManagedServices$UserProfiles;Lcom/android/server/uri/UriGrantsManagerInternal;ZLjava/time/Clock;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pm"    # Landroid/content/pm/PackageManager;
    .param p3, "rankingHandler"    # Lcom/android/server/notification/RankingHandler;
    .param p4, "zenHelper"    # Lcom/android/server/notification/ZenModeHelper;
    .param p5, "permHelper"    # Lcom/android/server/notification/PermissionHelper;
    .param p6, "permManager"    # Landroid/permission/PermissionManager;
    .param p7, "notificationChannelLogger"    # Lcom/android/server/notification/NotificationChannelLogger;
    .param p8, "appOpsManager"    # Landroid/app/AppOpsManager;
    .param p9, "userProfiles"    # Lcom/android/server/notification/ManagedServices$UserProfiles;
    .param p10, "ugmInternal"    # Lcom/android/server/uri/UriGrantsManagerInternal;
    .param p11, "showReviewPermissionsNotification"    # Z
    .param p12, "clock"    # Ljava/time/Clock;

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    .line 194
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    .line 197
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    .line 221
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z

    .line 232
    iput-object p1, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 233
    iput-object p4, p0, Lcom/android/server/notification/PreferencesHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    .line 234
    iput-object p3, p0, Lcom/android/server/notification/PreferencesHelper;->mRankingHandler:Lcom/android/server/notification/RankingHandler;

    .line 235
    iput-object p5, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    .line 236
    iput-object p6, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 237
    iput-object p2, p0, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 238
    iput-object p7, p0, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    .line 239
    iput-object p8, p0, Lcom/android/server/notification/PreferencesHelper;->mAppOps:Landroid/app/AppOpsManager;

    .line 240
    iput-object p9, p0, Lcom/android/server/notification/PreferencesHelper;->mUserProfiles:Lcom/android/server/notification/ManagedServices$UserProfiles;

    .line 241
    iput-object p10, p0, Lcom/android/server/notification/PreferencesHelper;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    .line 242
    iput-boolean p11, p0, Lcom/android/server/notification/PreferencesHelper;->mShowReviewPermissionsNotification:Z

    .line 243
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 244
    const v1, 0x1110202

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mIsMediaNotificationFilteringEnabled:Z

    .line 245
    iput-object p12, p0, Lcom/android/server/notification/PreferencesHelper;->mClock:Ljava/time/Clock;

    .line 246
    const/4 v0, 0x4

    iput v0, p0, Lcom/android/server/notification/PreferencesHelper;->XML_VERSION:I

    .line 248
    invoke-virtual {p0}, Lcom/android/server/notification/PreferencesHelper;->updateBadgingEnabled()V

    .line 249
    invoke-virtual {p0}, Lcom/android/server/notification/PreferencesHelper;->updateBubblesEnabled()V

    .line 250
    invoke-virtual {p0}, Lcom/android/server/notification/PreferencesHelper;->updateMediaNotificationFilteringEnabled()V

    .line 251
    return-void
.end method

.method private channelIsLiveLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Landroid/app/NotificationChannel;)Z
    .registers 6
    .param p1, "pkgPref"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .param p2, "channel"    # Landroid/app/NotificationChannel;

    .line 1937
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/notification/PreferencesHelper;->isGroupBlocked(Ljava/lang/String;ILjava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 1938
    return v1

    .line 1942
    :cond_10
    invoke-virtual {p2}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    if-nez v0, :cond_1d

    :cond_1c
    goto :goto_1f

    .line 1946
    :cond_1d
    const/4 v0, 0x1

    return v0

    .line 1943
    :goto_1f
    return v1
.end method

.method private createDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    .registers 7
    .param p1, "r"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 605
    iget v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_7

    .line 606
    return v2

    .line 609
    :cond_7
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    const-string/jumbo v1, "miscellaneous"

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const v3, 0x1040330

    if-eqz v0, :cond_27

    .line 610
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationChannel;

    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    .line 612
    return v2

    .line 615
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/notification/PreferencesHelper;->shouldHaveDefaultChannel(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 617
    return v2

    .line 622
    :cond_2e
    new-instance v0, Landroid/app/NotificationChannel;

    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 624
    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    invoke-direct {v0, v1, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 626
    .local v0, "channel":Landroid/app/NotificationChannel;
    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v1, v3, :cond_42

    move v2, v4

    :cond_42
    invoke-virtual {v0, v2}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    .line 627
    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 628
    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    const/16 v2, -0x3e8

    if-eq v1, v2, :cond_54

    .line 629
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 631
    :cond_54
    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    if-eqz v1, :cond_5b

    .line 632
    invoke-virtual {v0, v4}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 634
    :cond_5b
    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    if-eq v1, v2, :cond_62

    .line 635
    invoke-virtual {v0, v3}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 637
    :cond_62
    iget-object v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    return v4
.end method

.method private deleteDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    .registers 5
    .param p1, "r"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 587
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    const-string/jumbo v1, "miscellaneous"

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_d

    .line 589
    return v2

    .line 592
    :cond_d
    invoke-direct {p0, p1}, Lcom/android/server/notification/PreferencesHelper;->shouldHaveDefaultChannel(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 594
    return v2

    .line 598
    :cond_14
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 600
    const/4 v0, 0x1

    return v0
.end method

.method private deleteNotificationChannelLocked(Landroid/app/NotificationChannel;Ljava/lang/String;I)Z
    .registers 7
    .param p1, "channel"    # Landroid/app/NotificationChannel;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "uid"    # I

    .line 1415
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v0

    if-nez v0, :cond_22

    .line 1416
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->setDeleted(Z)V

    .line 1417
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/app/NotificationChannel;->setDeletedTimeMs(J)V

    .line 1418
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v1

    .line 1419
    .local v1, "lm":Landroid/metrics/LogMaker;
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    .line 1420
    invoke-static {v1}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1421
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    invoke-interface {v2, p1, p3, p2}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelDeleted(Landroid/app/NotificationChannel;ILjava/lang/String;)V

    .line 1422
    return v0

    .line 1424
    .end local v1    # "lm":Landroid/metrics/LogMaker;
    :cond_22
    const/4 v0, 0x0

    return v0
.end method

.method private dumpPackagePreferencesLocked(Landroid/util/proto/ProtoOutputStream;JLcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V
    .registers 24
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J
    .param p4, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/proto/ProtoOutputStream;",
            "J",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/PreferencesHelper$PackagePreferences;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)V"
        }
    .end annotation

    .line 2190
    .local p5, "packagePreferences":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/notification/PreferencesHelper$PackagePreferences;>;"
    .local p6, "packagePermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p4

    move-object/from16 v2, p6

    const/4 v3, 0x0

    .line 2191
    .local v3, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    if-eqz v2, :cond_d

    .line 2192
    invoke-virtual/range {p6 .. p6}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 2195
    :cond_d
    invoke-virtual/range {p5 .. p5}, Landroid/util/ArrayMap;->size()I

    move-result v4

    .line 2197
    .local v4, "N":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_12
    const-wide v10, 0x10500000002L

    const-wide v12, 0x10900000001L

    if-ge v5, v4, :cond_d3

    .line 2198
    move-object/from16 v14, p5

    invoke-virtual {v14, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2199
    .local v15, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_cf

    .line 2200
    invoke-virtual/range {p1 .. p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v7

    .line 2202
    .local v7, "fToken":J
    iget-object v9, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v12, v13, v9}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2203
    iget v9, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {v0, v10, v11, v9}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2204
    new-instance v9, Landroid/util/Pair;

    iget v10, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2205
    .local v9, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz v2, :cond_70

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_70

    .line 2206
    nop

    .line 2207
    invoke-virtual {v2, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/Pair;

    iget-object v10, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_64

    .line 2208
    const/4 v6, 0x3

    goto :goto_65

    :cond_64
    const/4 v6, 0x0

    .line 2206
    :goto_65
    const-wide v10, 0x11100000003L

    invoke-virtual {v0, v10, v11, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2209
    invoke-interface {v3, v9}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2211
    :cond_70
    const-wide v10, 0x10500000004L

    iget v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    invoke-virtual {v0, v10, v11, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2212
    const-wide v10, 0x11100000005L

    iget v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    invoke-virtual {v0, v10, v11, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2213
    const-wide v10, 0x10800000006L

    iget-boolean v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    invoke-virtual {v0, v10, v11, v6}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2215
    iget-object v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_98
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_ad

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/NotificationChannel;

    .line 2216
    .local v10, "channel":Landroid/app/NotificationChannel;
    const-wide v11, 0x20b00000007L

    invoke-virtual {v10, v0, v11, v12}, Landroid/app/NotificationChannel;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2217
    .end local v10    # "channel":Landroid/app/NotificationChannel;
    goto :goto_98

    .line 2218
    :cond_ad
    iget-object v6, v15, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_b7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_cc

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/NotificationChannelGroup;

    .line 2219
    .local v10, "group":Landroid/app/NotificationChannelGroup;
    const-wide v11, 0x20b00000008L

    invoke-virtual {v10, v0, v11, v12}, Landroid/app/NotificationChannelGroup;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2220
    .end local v10    # "group":Landroid/app/NotificationChannelGroup;
    goto :goto_b7

    .line 2222
    :cond_cc
    invoke-virtual {v0, v7, v8}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2197
    .end local v7    # "fToken":J
    .end local v9    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v15    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_cf
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_12

    :cond_d3
    move-object/from16 v14, p5

    .line 2226
    .end local v5    # "i":I
    if-eqz v3, :cond_132

    .line 2227
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_db
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_132

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    .line 2228
    .local v7, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v8, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v1, v8}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_12a

    .line 2229
    invoke-virtual/range {p1 .. p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 2230
    .local v8, "fToken":J
    iget-object v15, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v0, v12, v13, v15}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2231
    iget-object v15, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-virtual {v0, v10, v11, v15}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2232
    nop

    .line 2233
    invoke-virtual {v2, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/util/Pair;

    iget-object v15, v15, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eqz v15, :cond_11b

    .line 2234
    const/4 v15, 0x3

    goto :goto_11c

    :cond_11b
    const/4 v15, 0x0

    .line 2232
    :goto_11c
    move-object/from16 v16, v7

    const-wide v6, 0x11100000003L

    .end local v7    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .local v16, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-virtual {v0, v6, v7, v15}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2235
    invoke-virtual {v0, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    goto :goto_131

    .line 2228
    .end local v8    # "fToken":J
    .end local v16    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .restart local v7    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_12a
    move-object/from16 v16, v7

    const-wide v6, 0x11100000003L

    .line 2237
    .end local v7    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :goto_131
    goto :goto_db

    .line 2239
    :cond_132
    return-void
.end method

.method private dumpPackagePreferencesLocked(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V
    .registers 23
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/PreferencesHelper$PackagePreferences;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)V"
        }
    .end annotation

    .line 2106
    .local p4, "packagePreferences":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/notification/PreferencesHelper$PackagePreferences;>;"
    .local p5, "packagePermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    const/4 v3, 0x0

    .line 2107
    .local v3, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    if-eqz v2, :cond_d

    .line 2108
    invoke-virtual/range {p5 .. p5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 2110
    :cond_d
    invoke-virtual/range {p4 .. p4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    .line 2111
    .local v4, "N":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_12
    const-string v6, " userSet="

    const-string v9, " importance="

    const/16 v10, 0x29

    const-string v11, "INVALID_UID"

    const/4 v12, -0x1

    const-string v13, " ("

    const-string v14, "  AppSettings: "

    if-ge v5, v4, :cond_137

    .line 2112
    move-object/from16 v15, p4

    invoke-virtual {v15, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2113
    .local v7, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v8, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v8}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_133

    .line 2114
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2115
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2116
    iget-object v8, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2117
    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2118
    iget v8, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    if-ne v8, v12, :cond_46

    goto :goto_4c

    :cond_46
    iget v8, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    :goto_4c
    invoke-virtual {v0, v11}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2119
    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->print(C)V

    .line 2120
    new-instance v8, Landroid/util/Pair;

    iget v10, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v11, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-direct {v8, v10, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2121
    .local v8, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz v2, :cond_98

    invoke-interface {v3, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_98

    .line 2122
    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2123
    nop

    .line 2124
    invoke-virtual {v2, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/Pair;

    iget-object v9, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_7e

    .line 2125
    const/16 v16, 0x3

    goto :goto_80

    :cond_7e
    const/16 v16, 0x0

    .line 2123
    :goto_80
    invoke-static/range {v16 .. v16}, Landroid/service/notification/NotificationListenerService$Ranking;->importanceToString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2126
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2127
    invoke-virtual {v2, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 2128
    invoke-interface {v3, v8}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2130
    :cond_98
    iget v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    if-eqz v6, :cond_aa

    .line 2131
    const-string v6, " priority="

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2132
    iget v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    invoke-static {v6}, Landroid/app/Notification;->priorityToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2134
    :cond_aa
    iget v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    const/16 v9, -0x3e8

    if-eq v6, v9, :cond_be

    .line 2135
    const-string v6, " visibility="

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2136
    iget v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    invoke-static {v6}, Landroid/app/Notification;->visibilityToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2138
    :cond_be
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    const/4 v9, 0x1

    if-eq v6, v9, :cond_cd

    .line 2139
    const-string v6, " showBadge="

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2140
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 2142
    :cond_cd
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    if-eqz v6, :cond_db

    .line 2143
    const-string v6, " defaultAppLocked="

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2144
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 2146
    :cond_db
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    if-eqz v6, :cond_e9

    .line 2147
    const-string v6, " fixedImportance="

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2148
    iget-boolean v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 2150
    :cond_e9
    invoke-virtual/range {p1 .. p1}, Ljava/io/PrintWriter;->println()V

    .line 2151
    iget-object v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_10d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/NotificationChannel;

    .line 2152
    .local v9, "channel":Landroid/app/NotificationChannel;
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2153
    const-string v10, "    "

    iget-boolean v11, v1, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->redact:Z

    invoke-virtual {v9, v0, v10, v11}, Landroid/app/NotificationChannel;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    .line 2154
    .end local v9    # "channel":Landroid/app/NotificationChannel;
    goto :goto_f6

    .line 2155
    :cond_10d
    iget-object v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_117
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    nop

    if-eqz v9, :cond_133

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/NotificationChannelGroup;

    .line 2156
    .local v9, "group":Landroid/app/NotificationChannelGroup;
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2157
    const-string v10, "  "

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2158
    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2159
    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2160
    .end local v9    # "group":Landroid/app/NotificationChannelGroup;
    goto :goto_117

    .line 2111
    .end local v7    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v8    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_133
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_12

    :cond_137
    move-object/from16 v15, p4

    .line 2164
    .end local v5    # "i":I
    if-eqz v3, :cond_1b4

    .line 2165
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_13f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_1b4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    .line 2167
    .local v7, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v8, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v1, v8}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1b3

    .line 2168
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2169
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2170
    iget-object v8, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2171
    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2172
    iget-object v8, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v12, :cond_172

    move-object v8, v11

    goto :goto_17e

    :cond_172
    iget-object v8, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    :goto_17e
    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2173
    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->print(C)V

    .line 2174
    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2175
    nop

    .line 2176
    invoke-virtual {v2, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Pair;

    iget-object v8, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_19a

    .line 2177
    const/4 v8, 0x3

    goto :goto_19b

    :cond_19a
    const/4 v8, 0x0

    .line 2175
    :goto_19b
    invoke-static {v8}, Landroid/service/notification/NotificationListenerService$Ranking;->importanceToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2178
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2179
    invoke-virtual {v2, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Pair;

    iget-object v8, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 2180
    invoke-virtual/range {p1 .. p1}, Ljava/io/PrintWriter;->println()V

    .line 2182
    .end local v7    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_1b3
    goto :goto_13f

    .line 2184
    :cond_1b4
    return-void
.end method

.method private findConversationChannel(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/NotificationChannel;
    .registers 8
    .param p1, "p"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .param p2, "parentId"    # Ljava/lang/String;
    .param p3, "conversationId"    # Ljava/lang/String;
    .param p4, "includeDeleted"    # Z

    .line 1381
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationChannel;

    .line 1382
    .local v1, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1383
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    nop

    if-eqz v2, :cond_34

    if-nez p4, :cond_33

    .line 1384
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v2

    if-nez v2, :cond_34

    .line 1385
    :cond_33
    return-object v1

    .line 1387
    .end local v1    # "nc":Landroid/app/NotificationChannel;
    :cond_34
    goto :goto_a

    .line 1388
    :cond_35
    const/4 v0, 0x0

    return-object v0
.end method

.method private getChannelGroupLog(Ljava/lang/String;Ljava/lang/String;)Landroid/metrics/LogMaker;
    .registers 5
    .param p1, "groupId"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 2772
    new-instance v0, Landroid/metrics/LogMaker;

    const/16 v1, 0x35b

    invoke-direct {v0, v1}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 2775
    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2776
    const/16 v1, 0x35c

    invoke-virtual {v0, v1, p1}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2780
    invoke-virtual {v0, p2}, Landroid/metrics/LogMaker;->setPackageName(Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2772
    return-object v0
.end method

.method private getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;
    .registers 6
    .param p1, "channel"    # Landroid/app/NotificationChannel;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 2756
    new-instance v0, Landroid/metrics/LogMaker;

    const/16 v1, 0x358

    invoke-direct {v0, v1}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 2759
    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2760
    invoke-virtual {v0, p2}, Landroid/metrics/LogMaker;->setPackageName(Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2764
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v1

    .line 2761
    const/16 v2, 0x359

    invoke-virtual {v0, v2, v1}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2768
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2765
    const/16 v2, 0x35a

    invoke-virtual {v0, v2, v1}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    move-result-object v0

    .line 2756
    return-object v0
.end method

.method private getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .registers 15
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 502
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    const/4 v0, -0x1

    if-eq p2, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    const-string v1, "Valid uid required to get settings of %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 507
    nop

    .line 508
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mClock:Ljava/time/Clock;

    .line 509
    invoke-virtual {v1}, Ljava/time/Clock;->millis()J

    move-result-wide v10

    .line 507
    const/16 v5, -0x3e8

    const/4 v6, 0x0

    const/16 v7, -0x3e8

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v1 .. v11}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesSupportingInvalidUidLocked(Ljava/lang/String;IIIIIZIJ)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    return-object v1
.end method

.method private getOrCreatePackagePreferencesSupportingInvalidUidLocked(Ljava/lang/String;IIIIIZIJ)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .registers 28
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "uid"    # I
    .param p4, "importance"    # I
    .param p5, "priority"    # I
    .param p6, "visibility"    # I
    .param p7, "showBadge"    # Z
    .param p8, "bubblePreference"    # I
    .param p9, "creationTime"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 527
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    invoke-static {v2, v3}, Lcom/android/server/notification/PreferencesHelper;->packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 529
    .local v4, "key":Ljava/lang/String;
    const/4 v5, -0x1

    if-ne v3, v5, :cond_1a

    .line 530
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-static/range {p1 .. p2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    goto :goto_22

    .line 531
    :cond_1a
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    :goto_22
    nop

    .line 532
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v0, :cond_8c

    .line 533
    new-instance v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;-><init>(Lcom/android/server/notification/PreferencesHelper$PackagePreferences-IA;)V

    .line 534
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .local v6, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iput-object v2, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    .line 535
    iput v3, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 536
    move/from16 v7, p4

    iput v7, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    .line 537
    move/from16 v8, p5

    iput v8, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    .line 538
    move/from16 v9, p6

    iput v9, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    .line 539
    move/from16 v10, p7

    iput-boolean v10, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    .line 540
    move/from16 v11, p8

    iput v11, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    .line 541
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    .line 542
    iget v0, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    if-ne v0, v5, :cond_4f

    .line 543
    move-wide/from16 v12, p9

    iput-wide v12, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->creationTime:J

    goto :goto_51

    .line 542
    :cond_4f
    move-wide/from16 v12, p9

    .line 548
    :goto_51
    :try_start_51
    invoke-direct {v1, v6}, Lcom/android/server/notification/PreferencesHelper;->createDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    :try_end_54
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_51 .. :try_end_54} :catch_55

    .line 551
    goto :goto_6e

    .line 549
    :catch_55
    move-exception v0

    move-object v14, v0

    move-object v0, v14

    .line 550
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "createDefaultChannelIfNeededLocked - Exception: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "NotificationPrefHelper"

    invoke-static {v15, v14}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_6e
    iget v0, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    if-ne v0, v5, :cond_83

    .line 554
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    .line 555
    move/from16 v14, p2

    iput v14, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userId:I

    .line 557
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-static/range {p1 .. p2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8a

    .line 559
    :cond_83
    move/from16 v14, p2

    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    :goto_8a
    move-object v0, v6

    goto :goto_9a

    .line 532
    .end local v6    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_8c
    move/from16 v14, p2

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move-wide/from16 v12, p9

    .line 562
    :goto_9a
    iget v6, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    if-ne v6, v5, :cond_b9

    .line 563
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    sget-wide v5, Lcom/android/server/notification/PreferencesHelper;->PREF_GRACE_PERIOD_MS:J

    iget-object v15, v1, Lcom/android/server/notification/PreferencesHelper;->mClock:Ljava/time/Clock;

    .line 564
    invoke-virtual {v15}, Ljava/time/Clock;->millis()J

    move-result-wide v15

    iget-wide v2, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->creationTime:J

    sub-long/2addr v15, v2

    cmp-long v2, v5, v15

    if-gez v2, :cond_b9

    .line 565
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-static/range {p1 .. p2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    :cond_b9
    return-object v0
.end method

.method private getPackageChannels()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2606
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 2607
    .local v0, "packageChannels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2608
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    :try_start_9
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_46

    .line 2609
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2610
    .local v3, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v4, 0x0

    .line 2611
    .local v4, "channelCount":I
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_1b
    iget-object v6, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->size()I

    move-result v6

    if-ge v5, v6, :cond_38

    .line 2612
    iget-object v6, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationChannel;

    invoke-virtual {v6}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-nez v6, :cond_33

    .line 2613
    add-int/lit8 v4, v4, 0x1

    .line 2611
    :cond_33
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 2618
    .end local v2    # "i":I
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channelCount":I
    .end local v5    # "j":I
    :catchall_36
    move-exception v2

    goto :goto_49

    .line 2611
    .restart local v2    # "i":I
    .restart local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v4    # "channelCount":I
    .restart local v5    # "j":I
    :cond_38
    nop

    .line 2616
    .end local v5    # "j":I
    iget-object v5, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2608
    nop

    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channelCount":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_46
    nop

    .line 2618
    .end local v2    # "i":I
    monitor-exit v1

    .line 2619
    return-object v0

    .line 2618
    :goto_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_9 .. :try_end_4a} :catchall_36

    throw v2
.end method

.method private getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .registers 5
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 488
    invoke-static {p1, p2}, Lcom/android/server/notification/PreferencesHelper;->packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 489
    .local v0, "key":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    return-object v1
.end method

.method private hasUserConfiguredSettings(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    .registers 6
    .param p1, "p"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagePreferences"
        }
    .end annotation

    .line 451
    const/4 v0, 0x0

    .line 452
    .local v0, "hasChangedChannel":Z
    iget-object v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationChannel;

    .line 453
    .local v2, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v3

    if-eqz v3, :cond_20

    .line 454
    const/4 v0, 0x1

    .line 455
    goto :goto_22

    .line 453
    :cond_20
    nop

    .line 457
    .end local v2    # "channel":Landroid/app/NotificationChannel;
    goto :goto_b

    .line 458
    :cond_22
    :goto_22
    if-nez v0, :cond_28

    iget v1, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    if-nez v1, :cond_29

    :cond_28
    goto :goto_2b

    :cond_29
    const/4 v1, 0x0

    goto :goto_2c

    :goto_2b
    const/4 v1, 0x1

    :goto_2c
    return v1
.end method

.method private isDeletionOk(Landroid/app/NotificationChannel;)Z
    .registers 8
    .param p1, "nc"    # Landroid/app/NotificationChannel;

    .line 470
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 471
    return v1

    .line 473
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide v4, 0x9a7ec800L

    sub-long/2addr v2, v4

    .line 475
    .local v2, "boundary":J
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getDeletedTimeMs()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-gtz v0, :cond_1c

    .line 476
    const/4 v0, 0x0

    return v0

    .line 478
    :cond_1c
    return v1
.end method

.method private isShortcutOk(Landroid/app/NotificationChannel;)Z
    .registers 6
    .param p1, "channel"    # Landroid/app/NotificationChannel;

    .line 462
    nop

    .line 463
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_17

    .line 464
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v0

    const-string v3, ":placeholder_id"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    move v0, v2

    goto :goto_18

    :cond_17
    move v0, v1

    :goto_18
    nop

    .line 466
    .local v0, "isInvalidShortcutChannel":Z
    if-nez v0, :cond_1c

    move v1, v2

    :cond_1c
    return v1
.end method

.method private lockFieldsForUpdateLocked(Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V
    .registers 5
    .param p1, "original"    # Landroid/app/NotificationChannel;
    .param p2, "update"    # Landroid/app/NotificationChannel;

    .line 2044
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v1

    if-eq v0, v1, :cond_e

    .line 2045
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2047
    :cond_e
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v1

    if-eq v0, v1, :cond_1c

    .line 2048
    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2050
    :cond_1c
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    if-eq v0, v1, :cond_2a

    .line 2051
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2053
    :cond_2a
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->shouldShowLights()Z

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->shouldShowLights()Z

    move-result v1

    if-ne v0, v1, :cond_3e

    .line 2054
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getLightColor()I

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getLightColor()I

    move-result v1

    if-eq v0, v1, :cond_43

    .line 2055
    :cond_3e
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2057
    :cond_43
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    .line 2058
    const/16 v0, 0x20

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2060
    :cond_56
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getVibrationPattern()[J

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getVibrationPattern()[J

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 2061
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getVibrationEffect()Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getVibrationEffect()Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 2062
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->shouldVibrate()Z

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->shouldVibrate()Z

    move-result v1

    if-eq v0, v1, :cond_81

    .line 2063
    :cond_7c
    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2065
    :cond_81
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v1

    if-eq v0, v1, :cond_90

    .line 2066
    const/16 v0, 0x80

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2068
    :cond_90
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v0

    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v1

    if-eq v0, v1, :cond_9f

    .line 2069
    const/16 v0, 0x100

    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 2071
    :cond_9f
    return-void
.end method

.method private maybeUpdateChildConversationChannel(Ljava/lang/String;ILandroid/app/NotificationChannel;Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V
    .registers 14
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "conversation"    # Landroid/app/NotificationChannel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "oldParent"    # Landroid/app/NotificationChannel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "updatedParent"    # Landroid/app/NotificationChannel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagePreferences"
        }
    .end annotation

    .line 1279
    const/4 v0, 0x0

    .line 1280
    .local v0, "changed":Z
    invoke-static {p3}, Lcom/android/server/notification/NotificationChannelLogger;->getLoggingImportance(Landroid/app/NotificationChannel;)I

    move-result v7

    .line 1282
    .local v7, "oldLoggingImportance":I
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_1f

    .line 1283
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v3

    if-eq v1, v3, :cond_1f

    .line 1284
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    .line 1285
    const/4 v0, 0x1

    .line 1287
    :cond_1f
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_39

    .line 1288
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v1

    .line 1289
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v3

    if-eq v1, v3, :cond_39

    .line 1290
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 1291
    const/4 v0, 0x1

    .line 1293
    :cond_39
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_53

    .line 1294
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    if-eq v1, v3, :cond_53

    .line 1295
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setImportance(I)V

    .line 1296
    const/4 v0, 0x1

    .line 1298
    :cond_53
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_7e

    .line 1299
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->shouldShowLights()Z

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->shouldShowLights()Z

    move-result v3

    if-ne v1, v3, :cond_6f

    .line 1300
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getLightColor()I

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getLightColor()I

    move-result v3

    if-eq v1, v3, :cond_7e

    .line 1301
    :cond_6f
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->shouldShowLights()Z

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->enableLights(Z)V

    .line 1302
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getLightColor()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setLightColor(I)V

    .line 1303
    const/4 v0, 0x1

    .line 1305
    :cond_7e
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit8 v1, v1, 0x20

    if-nez v1, :cond_a0

    .line 1306
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a0

    .line 1307
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v3

    invoke-virtual {p3, v1, v3}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 1308
    const/4 v0, 0x1

    .line 1310
    :cond_a0
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_dd

    .line 1311
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getVibrationPattern()[J

    move-result-object v1

    .line 1312
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getVibrationPattern()[J

    move-result-object v3

    .line 1311
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_ce

    .line 1314
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getVibrationEffect()Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getVibrationEffect()Landroid/os/VibrationEffect;

    move-result-object v3

    .line 1313
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ce

    .line 1315
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->shouldVibrate()Z

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->shouldVibrate()Z

    move-result v3

    if-eq v1, v3, :cond_dd

    .line 1317
    :cond_ce
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getVibrationPattern()[J

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    .line 1318
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->shouldVibrate()Z

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 1319
    const/4 v0, 0x1

    .line 1321
    :cond_dd
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_f7

    .line 1322
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v3

    if-eq v1, v3, :cond_f7

    .line 1323
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 1324
    const/4 v0, 0x1

    .line 1326
    :cond_f7
    invoke-virtual {p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v1

    and-int/lit16 v1, v1, 0x100

    if-nez v1, :cond_111

    .line 1327
    invoke-virtual {p4}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v1

    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v3

    if-eq v1, v3, :cond_111

    .line 1328
    invoke-virtual {p5}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setAllowBubbles(I)V

    .line 1329
    const/4 v0, 0x1

    .line 1332
    :cond_111
    if-eqz v0, :cond_128

    .line 1333
    invoke-direct {p0, p3, p1}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/metrics/LogMaker;->setSubtype(I)Landroid/metrics/LogMaker;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1335
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    const/4 v6, 0x1

    move-object v2, p3

    move v3, p2

    move-object v4, p1

    move v5, v7

    invoke-interface/range {v1 .. v6}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelModified(Landroid/app/NotificationChannel;ILjava/lang/String;IZ)V

    .line 1338
    :cond_128
    return-void
.end method

.method private static packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "uid"    # I

    .line 2967
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private restoreChannel(Lcom/android/modules/utils/TypedXmlPullParser;ZLcom/android/server/notification/PreferencesHelper$PackagePreferences;)V
    .registers 12
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p2, "forRestore"    # Z
    .param p3, "r"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagePreferences"
        }
    .end annotation

    .line 424
    :try_start_0
    const-string/jumbo v0, "id"

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    .local v0, "id":Ljava/lang/String;
    const-string/jumbo v2, "name"

    invoke-interface {p1, v1, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 426
    .local v2, "channelName":Ljava/lang/String;
    const-string/jumbo v3, "importance"

    const/16 v4, -0x3e8

    invoke-interface {p1, v1, v3, v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 428
    .local v1, "channelImportance":I
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5d

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5d

    .line 429
    new-instance v3, Landroid/app/NotificationChannel;

    invoke-direct {v3, v0, v2, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 431
    .local v3, "channel":Landroid/app/NotificationChannel;
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p2, :cond_3d

    .line 432
    iget v6, p3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_34

    move v6, v5

    goto :goto_35

    :cond_34
    move v6, v4

    .line 433
    .local v6, "pkgInstalled":Z
    :goto_35
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3, p1, v6, v7}, Landroid/app/NotificationChannel;->populateFromXmlForRestore(Lorg/xmlpull/v1/XmlPullParser;ZLandroid/content/Context;)V

    .line 434
    .end local v6    # "pkgInstalled":Z
    goto :goto_40

    .line 444
    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "channelImportance":I
    .end local v2    # "channelName":Ljava/lang/String;
    .end local v3    # "channel":Landroid/app/NotificationChannel;
    :catch_3b
    move-exception v0

    goto :goto_5e

    .line 435
    .restart local v0    # "id":Ljava/lang/String;
    .restart local v1    # "channelImportance":I
    .restart local v2    # "channelName":Ljava/lang/String;
    .restart local v3    # "channel":Landroid/app/NotificationChannel;
    :cond_3d
    invoke-virtual {v3, p1}, Landroid/app/NotificationChannel;->populateFromXml(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 437
    :goto_40
    iget-boolean v6, p3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    if-nez v6, :cond_48

    iget-boolean v6, p3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    if-eqz v6, :cond_49

    :cond_48
    move v4, v5

    :cond_49
    invoke-virtual {v3, v4}, Landroid/app/NotificationChannel;->setImportanceLockedByCriticalDeviceFunction(Z)V

    .line 440
    invoke-direct {p0, v3}, Lcom/android/server/notification/PreferencesHelper;->isShortcutOk(Landroid/app/NotificationChannel;)Z

    move-result v4

    if-eqz v4, :cond_5d

    invoke-direct {p0, v3}, Lcom/android/server/notification/PreferencesHelper;->isDeletionOk(Landroid/app/NotificationChannel;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 441
    iget-object v4, p3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4, v0, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5d} :catch_3b

    .line 446
    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "channelImportance":I
    .end local v2    # "channelName":Ljava/lang/String;
    .end local v3    # "channel":Landroid/app/NotificationChannel;
    :cond_5d
    goto :goto_77

    .line 444
    :goto_5e
    nop

    .line 445
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "could not restore channel for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NotificationPrefHelper"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 447
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_77
    return-void
.end method

.method private restorePackage(Lcom/android/modules/utils/TypedXmlPullParser;ZILjava/lang/String;ZZ)V
    .registers 39
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p2, "forRestore"    # Z
    .param p3, "userId"    # I
    .param p4, "name"    # Ljava/lang/String;
    .param p5, "upgradeForBubbles"    # Z
    .param p6, "migrateToPermission"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagePreferences"
        }
    .end annotation

    .line 302
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move/from16 v14, p2

    const-string/jumbo v15, "show_badge"

    const-string/jumbo v10, "visibility"

    const-string/jumbo v11, "priority"

    const-string/jumbo v9, "uid"

    const-string v8, "NotificationPrefHelper"

    const/4 v7, -0x1

    const/4 v6, 0x0

    :try_start_16
    invoke-interface {v13, v6, v9, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_1a} :catch_2a

    move v1, v0

    .line 303
    .local v1, "uid":I
    if-eqz v14, :cond_3d

    .line 305
    :try_start_1d
    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;
    :try_end_1f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d .. :try_end_1f} :catch_37
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1f} :catch_31

    move/from16 v5, p3

    move-object/from16 v4, p4

    :try_start_23
    invoke-virtual {v0, v4, v5}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v0
    :try_end_27
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_23 .. :try_end_27} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_27} :catch_2a

    move v1, v0

    .line 308
    move v3, v1

    goto :goto_42

    .line 415
    .end local v1    # "uid":I
    :catch_2a
    move-exception v0

    :goto_2b
    move-object v5, v12

    move v6, v14

    goto/16 :goto_289

    .line 306
    .restart local v1    # "uid":I
    :catch_2f
    move-exception v0

    goto :goto_41

    .line 415
    .end local v1    # "uid":I
    :catch_31
    move-exception v0

    move/from16 v5, p3

    move-object/from16 v4, p4

    goto :goto_2b

    .line 306
    .restart local v1    # "uid":I
    :catch_37
    move-exception v0

    move/from16 v5, p3

    move-object/from16 v4, p4

    goto :goto_41

    .line 303
    :cond_3d
    move/from16 v5, p3

    move-object/from16 v4, p4

    .line 310
    :goto_41
    move v3, v1

    .end local v1    # "uid":I
    .local v3, "uid":I
    :goto_42
    const/4 v0, 0x0

    .line 311
    .local v0, "skipWarningLogged":Z
    const/16 v22, 0x0

    .line 312
    .local v22, "skipGroupWarningLogged":Z
    const/4 v1, 0x0

    .line 313
    .local v1, "hasSAWPermission":Z
    const/4 v2, 0x0

    if-eqz p5, :cond_66

    if-eq v3, v7, :cond_66

    .line 314
    :try_start_4b
    iget-object v7, v12, Lcom/android/server/notification/PreferencesHelper;->mAppOps:Landroid/app/AppOpsManager;

    const-string v21, "check-notif-bubble"

    const/16 v17, 0x18

    const/16 v20, 0x0

    move-object/from16 v16, v7

    move/from16 v18, v3

    move-object/from16 v19, p4

    invoke-virtual/range {v16 .. v21}, Landroid/app/AppOpsManager;->noteOpNoThrow(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_61

    const/4 v7, 0x1

    goto :goto_62

    :cond_61
    move v7, v2

    :goto_62
    move v1, v7

    move/from16 v16, v1

    goto :goto_68

    .line 318
    :cond_66
    move/from16 v16, v1

    .end local v1    # "hasSAWPermission":Z
    .local v16, "hasSAWPermission":Z
    :goto_68
    if-eqz v16, :cond_6c

    .line 319
    const/4 v1, 0x1

    goto :goto_72

    .line 320
    :cond_6c
    const-string v1, "allow_bubble"

    invoke-interface {v13, v6, v1, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    :goto_72
    move v7, v1

    .line 321
    .local v7, "bubblePref":I
    const-string/jumbo v1, "importance"

    const/16 v2, -0x3e8

    invoke-interface {v13, v6, v1, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 325
    .local v1, "appImportance":I
    move/from16 v18, p3

    .line 326
    .local v18, "fixedUserId":I
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    .line 327
    if-nez v14, :cond_93

    const/4 v2, -0x1

    if-ne v3, v2, :cond_93

    .line 328
    const-string/jumbo v2, "userid"

    move/from16 v20, v0

    const/4 v0, 0x0

    .end local v0    # "skipWarningLogged":Z
    .local v20, "skipWarningLogged":Z
    invoke-interface {v13, v6, v2, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    move/from16 v18, v2

    goto :goto_95

    .line 327
    .end local v20    # "skipWarningLogged":Z
    .restart local v0    # "skipWarningLogged":Z
    :cond_93
    move/from16 v20, v0

    .line 331
    .end local v0    # "skipWarningLogged":Z
    .restart local v20    # "skipWarningLogged":Z
    :goto_95
    nop

    .line 334
    const/4 v0, 0x0

    invoke-interface {v13, v6, v11, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v17

    .line 335
    const/16 v2, -0x3e8

    invoke-interface {v13, v6, v10, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v19

    .line 336
    const/4 v2, 0x1

    invoke-interface {v13, v6, v15, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v23

    const-string v0, "creation_time"

    iget-object v2, v12, Lcom/android/server/notification/PreferencesHelper;->mClock:Ljava/time/Clock;

    .line 337
    move/from16 v25, v7

    .end local v7    # "bubblePref":I
    .local v25, "bubblePref":I
    invoke-virtual {v2}, Ljava/time/Clock;->millis()J

    move-result-wide v6

    const/4 v2, 0x0

    invoke-interface {v13, v2, v0, v6, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v26
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_b5} :catch_2a

    .line 331
    move v7, v1

    .end local v1    # "appImportance":I
    .local v7, "appImportance":I
    move-object/from16 v1, p0

    move-object v6, v2

    const/4 v0, 0x0

    const/16 v12, -0x3e8

    const/16 v21, -0x1

    move-object/from16 v2, p4

    move/from16 v24, v3

    .end local v3    # "uid":I
    .local v24, "uid":I
    move/from16 v3, v18

    move/from16 v4, v24

    move v5, v7

    move-object v12, v6

    move/from16 v6, v17

    move/from16 v28, v7

    .end local v7    # "appImportance":I
    .local v28, "appImportance":I
    move/from16 v7, v19

    move-object/from16 v29, v8

    move/from16 v8, v23

    move-object/from16 v30, v9

    move/from16 v9, v25

    move-object/from16 v31, v10

    move-object v14, v11

    move-wide/from16 v10, v26

    :try_start_db
    invoke-direct/range {v1 .. v11}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesSupportingInvalidUidLocked(Ljava/lang/String;IIIIIZIJ)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 338
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    move/from16 v2, v25

    .end local v25    # "bubblePref":I
    .local v2, "bubblePref":I
    iput v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    .line 339
    invoke-interface {v13, v12, v14, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    .line 340
    move-object/from16 v3, v31

    const/16 v4, -0x3e8

    invoke-interface {v13, v12, v3, v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    .line 341
    const/4 v3, 0x1

    invoke-interface {v13, v12, v15, v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    .line 342
    const-string v3, "app_user_locked_fields"

    invoke-interface {v13, v12, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    .line 344
    const-string/jumbo v3, "sent_invalid_msg"

    invoke-interface {v13, v12, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    .line 346
    const-string/jumbo v3, "sent_valid_msg"

    invoke-interface {v13, v12, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    .line 347
    const-string/jumbo v3, "user_demote_msg_app"

    invoke-interface {v13, v12, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userDemotedMsgApp:Z

    .line 349
    const-string/jumbo v3, "sent_valid_bubble"

    invoke-interface {v13, v12, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidBubble:Z

    .line 351
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v0

    move v3, v0

    .line 353
    .local v3, "innerDepth":I
    :goto_12b
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    move v4, v0

    const/4 v5, 0x1

    .local v4, "type":I
    if-eq v0, v5, :cond_25b

    const/4 v0, 0x3

    if-ne v4, v0, :cond_14f

    .line 355
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v6

    if-le v6, v3, :cond_13d

    goto :goto_14f

    :cond_13d
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v8, v29

    move-object/from16 v5, p0

    goto/16 :goto_262

    .line 415
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "bubblePref":I
    .end local v3    # "innerDepth":I
    .end local v4    # "type":I
    .end local v16    # "hasSAWPermission":Z
    .end local v18    # "fixedUserId":I
    .end local v20    # "skipWarningLogged":Z
    .end local v22    # "skipGroupWarningLogged":Z
    .end local v24    # "uid":I
    .end local v28    # "appImportance":I
    :catch_146
    move-exception v0

    move-object/from16 v5, p0

    move/from16 v6, p2

    move-object/from16 v8, v29

    goto/16 :goto_289

    .line 356
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "bubblePref":I
    .restart local v3    # "innerDepth":I
    .restart local v4    # "type":I
    .restart local v16    # "hasSAWPermission":Z
    .restart local v18    # "fixedUserId":I
    .restart local v20    # "skipWarningLogged":Z
    .restart local v22    # "skipGroupWarningLogged":Z
    .restart local v24    # "uid":I
    .restart local v28    # "appImportance":I
    :cond_14f
    :goto_14f
    if-eq v4, v0, :cond_24c

    const/4 v0, 0x4

    if-ne v4, v0, :cond_15f

    .line 357
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v5, p0

    goto/16 :goto_255

    .line 360
    :cond_15f
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 362
    .local v0, "tagName":Ljava/lang/String;
    const-string v6, "channelGroup"

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_169
    .catch Ljava/lang/Exception; {:try_start_db .. :try_end_169} :catch_146

    const-string/jumbo v7, "name"

    if-eqz v6, :cond_1ce

    .line 363
    :try_start_16e
    iget-object v6, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v6

    const/16 v8, 0x1770

    if-lt v6, v8, :cond_1ad

    .line 364
    if-nez v22, :cond_1a2

    .line 365
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping further groups for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_18d
    .catch Ljava/lang/Exception; {:try_start_16e .. :try_end_18d} :catch_19e

    move-object/from16 v8, v29

    :try_start_18f
    invoke-static {v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    const/16 v22, 0x1

    move-object/from16 v29, v8

    goto :goto_12b

    .line 415
    .end local v0    # "tagName":Ljava/lang/String;
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "bubblePref":I
    .end local v3    # "innerDepth":I
    .end local v4    # "type":I
    .end local v16    # "hasSAWPermission":Z
    .end local v18    # "fixedUserId":I
    .end local v20    # "skipWarningLogged":Z
    .end local v22    # "skipGroupWarningLogged":Z
    .end local v24    # "uid":I
    .end local v28    # "appImportance":I
    :catch_197
    move-exception v0

    :goto_198
    move-object/from16 v5, p0

    move/from16 v6, p2

    goto/16 :goto_289

    :catch_19e
    move-exception v0

    move-object/from16 v8, v29

    goto :goto_198

    .line 364
    .restart local v0    # "tagName":Ljava/lang/String;
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "bubblePref":I
    .restart local v3    # "innerDepth":I
    .restart local v4    # "type":I
    .restart local v16    # "hasSAWPermission":Z
    .restart local v18    # "fixedUserId":I
    .restart local v20    # "skipWarningLogged":Z
    .restart local v22    # "skipGroupWarningLogged":Z
    .restart local v24    # "uid":I
    .restart local v28    # "appImportance":I
    :cond_1a2
    move-object/from16 v8, v29

    move/from16 v6, p2

    move v9, v5

    move-object/from16 v10, v30

    move-object/from16 v5, p0

    goto/16 :goto_255

    .line 370
    :cond_1ad
    move-object/from16 v8, v29

    const-string/jumbo v6, "id"

    invoke-interface {v13, v12, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 371
    .local v6, "id":Ljava/lang/String;
    invoke-interface {v13, v12, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 372
    .local v9, "groupName":Ljava/lang/CharSequence;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1d0

    .line 373
    new-instance v10, Landroid/app/NotificationChannelGroup;

    invoke-direct {v10, v6, v9}, Landroid/app/NotificationChannelGroup;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 375
    .local v10, "group":Landroid/app/NotificationChannelGroup;
    invoke-virtual {v10, v13}, Landroid/app/NotificationChannelGroup;->populateFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)V

    .line 376
    iget-object v11, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v11, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d0

    .line 362
    .end local v6    # "id":Ljava/lang/String;
    .end local v9    # "groupName":Ljava/lang/CharSequence;
    .end local v10    # "group":Landroid/app/NotificationChannelGroup;
    :cond_1ce
    move-object/from16 v8, v29

    .line 380
    :cond_1d0
    :goto_1d0
    const-string v6, "channel"

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_214

    .line 381
    iget-object v6, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->size()I

    move-result v6

    const/16 v9, 0x1388

    if-lt v6, v9, :cond_208

    .line 382
    if-nez v20, :cond_200

    .line 383
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping further channels for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1fa
    .catch Ljava/lang/Exception; {:try_start_18f .. :try_end_1fa} :catch_197

    .line 384
    const/16 v20, 0x1

    move-object/from16 v29, v8

    goto/16 :goto_12b

    .line 382
    :cond_200
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v10, v30

    move-object/from16 v5, p0

    goto :goto_255

    .line 388
    :cond_208
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v5, p0

    :try_start_20d
    invoke-direct {v5, v13, v6, v1}, Lcom/android/server/notification/PreferencesHelper;->restoreChannel(Lcom/android/modules/utils/TypedXmlPullParser;ZLcom/android/server/notification/PreferencesHelper$PackagePreferences;)V

    goto :goto_219

    .line 415
    .end local v0    # "tagName":Ljava/lang/String;
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "bubblePref":I
    .end local v3    # "innerDepth":I
    .end local v4    # "type":I
    .end local v16    # "hasSAWPermission":Z
    .end local v18    # "fixedUserId":I
    .end local v20    # "skipWarningLogged":Z
    .end local v22    # "skipGroupWarningLogged":Z
    .end local v24    # "uid":I
    .end local v28    # "appImportance":I
    :catch_211
    move-exception v0

    goto/16 :goto_289

    .line 380
    .restart local v0    # "tagName":Ljava/lang/String;
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "bubblePref":I
    .restart local v3    # "innerDepth":I
    .restart local v4    # "type":I
    .restart local v16    # "hasSAWPermission":Z
    .restart local v18    # "fixedUserId":I
    .restart local v20    # "skipWarningLogged":Z
    .restart local v22    # "skipGroupWarningLogged":Z
    .restart local v24    # "uid":I
    .restart local v28    # "appImportance":I
    :cond_214
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v5, p0

    .line 392
    :goto_219
    const-string v10, "delegate"

    invoke-virtual {v10, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_249

    .line 393
    move-object/from16 v10, v30

    const/4 v11, -0x1

    invoke-interface {v13, v12, v10, v11}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v14

    .line 394
    .local v14, "delegateId":I
    invoke-static {v13, v7}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 395
    .local v7, "delegateName":Ljava/lang/String;
    const-string v15, "enabled"

    invoke-interface {v13, v12, v15, v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    .line 397
    .local v15, "delegateEnabled":Z
    const/16 v17, 0x0

    .line 398
    .local v17, "d":Lcom/android/server/notification/PreferencesHelper$Delegate;
    if-eq v14, v11, :cond_244

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_244

    .line 399
    new-instance v11, Lcom/android/server/notification/PreferencesHelper$Delegate;

    invoke-direct {v11, v7, v14, v15}, Lcom/android/server/notification/PreferencesHelper$Delegate;-><init>(Ljava/lang/String;IZ)V

    move-object/from16 v17, v11

    goto :goto_246

    .line 401
    :cond_244
    move-object/from16 v11, v17

    .end local v17    # "d":Lcom/android/server/notification/PreferencesHelper$Delegate;
    .local v11, "d":Lcom/android/server/notification/PreferencesHelper$Delegate;
    :goto_246
    iput-object v11, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;
    :try_end_248
    .catch Ljava/lang/Exception; {:try_start_20d .. :try_end_248} :catch_211

    goto :goto_24b

    .line 392
    .end local v7    # "delegateName":Ljava/lang/String;
    .end local v11    # "d":Lcom/android/server/notification/PreferencesHelper$Delegate;
    .end local v14    # "delegateId":I
    .end local v15    # "delegateEnabled":Z
    :cond_249
    move-object/from16 v10, v30

    .line 403
    .end local v0    # "tagName":Ljava/lang/String;
    :goto_24b
    goto :goto_255

    .line 356
    :cond_24c
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v5, p0

    .line 353
    .end local v4    # "type":I
    :goto_255
    move-object/from16 v29, v8

    move-object/from16 v30, v10

    goto/16 :goto_12b

    .restart local v4    # "type":I
    :cond_25b
    move/from16 v6, p2

    move v9, v5

    move-object/from16 v8, v29

    move-object/from16 v5, p0

    .line 406
    :goto_262
    :try_start_262
    invoke-direct {v5, v1}, Lcom/android/server/notification/PreferencesHelper;->deleteDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    :try_end_265
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_262 .. :try_end_265} :catch_266
    .catch Ljava/lang/Exception; {:try_start_262 .. :try_end_265} :catch_211

    .line 409
    goto :goto_27d

    .line 407
    :catch_266
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 408
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :try_start_269
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "deleteDefaultChannelIfNeededLocked - Exception: "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_27d
    if-eqz p6, :cond_286

    .line 412
    move/from16 v7, v28

    .end local v28    # "appImportance":I
    .local v7, "appImportance":I
    iput v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    .line 413
    iput-boolean v9, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->migrateToPm:Z
    :try_end_285
    .catch Ljava/lang/Exception; {:try_start_269 .. :try_end_285} :catch_211

    goto :goto_288

    .line 411
    .end local v7    # "appImportance":I
    .restart local v28    # "appImportance":I
    :cond_286
    move/from16 v7, v28

    .line 417
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "bubblePref":I
    .end local v3    # "innerDepth":I
    .end local v4    # "type":I
    .end local v16    # "hasSAWPermission":Z
    .end local v18    # "fixedUserId":I
    .end local v20    # "skipWarningLogged":Z
    .end local v22    # "skipGroupWarningLogged":Z
    .end local v24    # "uid":I
    .end local v28    # "appImportance":I
    :goto_288
    goto :goto_28f

    .line 415
    :goto_289
    nop

    .line 416
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "Failed to restore pkg"

    invoke-static {v8, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 418
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_28f
    return-void
.end method

.method private shouldHaveDefaultChannel(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z
    .registers 7
    .param p1, "r"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 573
    iget v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 574
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    .line 575
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 576
    .local v1, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v4, 0x1a

    if-lt v2, v4, :cond_16

    .line 578
    return v3

    .line 582
    :cond_16
    const/4 v2, 0x1

    return v2
.end method

.method private static unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "userId"    # I

    .line 2971
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private updateChildrenConversationChannels(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V
    .registers 12
    .param p1, "packagePreferences"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "oldParent"    # Landroid/app/NotificationChannel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "updatedParent"    # Landroid/app/NotificationChannel;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagePreferences"
        }
    .end annotation

    .line 1250
    invoke-virtual {p2, p3}, Landroid/app/NotificationChannel;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1251
    return-void

    .line 1253
    :cond_7
    invoke-virtual {p2}, Landroid/app/NotificationChannel;->isConversation()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1254
    return-void

    .line 1256
    :cond_e
    iget-object v0, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationChannel;

    .line 1259
    .local v1, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->isConversation()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 1260
    invoke-virtual {p2}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 1261
    iget-object v3, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    move-object v2, p0

    move-object v5, v1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/PreferencesHelper;->maybeUpdateChildConversationChannel(Ljava/lang/String;ILandroid/app/NotificationChannel;Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V

    .line 1264
    .end local v1    # "channel":Landroid/app/NotificationChannel;
    :cond_43
    goto :goto_18

    .line 1265
    :cond_44
    return-void
.end method

.method private updateConfig()V
    .registers 2

    .line 2963
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mRankingHandler:Lcom/android/server/notification/RankingHandler;

    invoke-interface {v0}, Lcom/android/server/notification/RankingHandler;->requestSort()V

    .line 2964
    return-void
.end method

.method private updateCurrentUserHasChannelsBypassingDnd(IZ)V
    .registers 13
    .param p1, "callingUid"    # I
    .param p2, "fromSystemOrSystemUi"    # Z

    .line 1903
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 1905
    .local v0, "candidatePkgs":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mUserProfiles:Lcom/android/server/notification/ManagedServices$UserProfiles;

    invoke-virtual {v1}, Lcom/android/server/notification/ManagedServices$UserProfiles;->getCurrentProfileIds()Landroid/util/IntArray;

    move-result-object v1

    .line 1906
    .local v1, "currentUserIds":Landroid/util/IntArray;
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1907
    :try_start_e
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1908
    .local v3, "numPackagePreferences":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_15
    if-ge v4, v3, :cond_65

    .line 1909
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 1910
    .local v5, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v6, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/util/IntArray;->contains(I)Z

    move-result v6

    if-nez v6, :cond_2c

    .line 1911
    goto :goto_62

    .line 1914
    :cond_2c
    iget-object v6, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_36
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_62

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/NotificationChannel;

    .line 1915
    .local v7, "channel":Landroid/app/NotificationChannel;
    invoke-direct {p0, v5, v7}, Lcom/android/server/notification/PreferencesHelper;->channelIsLiveLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Landroid/app/NotificationChannel;)Z

    move-result v8

    if-eqz v8, :cond_61

    invoke-virtual {v7}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v8

    if-eqz v8, :cond_61

    .line 1916
    new-instance v6, Landroid/util/Pair;

    iget-object v8, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v9, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1917
    goto :goto_62

    .line 1921
    .end local v3    # "numPackagePreferences":I
    .end local v4    # "i":I
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v7    # "channel":Landroid/app/NotificationChannel;
    :catchall_5f
    move-exception v3

    goto :goto_a1

    .line 1919
    .restart local v3    # "numPackagePreferences":I
    .restart local v4    # "i":I
    .restart local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_61
    goto :goto_36

    .line 1908
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_62
    :goto_62
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_65
    nop

    .line 1921
    .end local v3    # "numPackagePreferences":I
    .end local v4    # "i":I
    monitor-exit v2
    :try_end_67
    .catchall {:try_start_e .. :try_end_67} :catchall_5f

    .line 1922
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_6d
    if-ltz v2, :cond_8b

    .line 1923
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 1924
    .local v4, "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    iget-object v6, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/android/server/notification/PermissionHelper;->hasPermission(I)Z

    move-result v5

    if-nez v5, :cond_88

    .line 1925
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    .line 1922
    .end local v4    # "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    :cond_88
    add-int/lit8 v2, v2, -0x1

    goto :goto_6d

    :cond_8b
    nop

    .line 1928
    .end local v2    # "i":I
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-lez v2, :cond_93

    goto :goto_94

    :cond_93
    const/4 v3, 0x0

    :goto_94
    move v2, v3

    .line 1929
    .local v2, "haveBypassingApps":Z
    iget-boolean v3, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    if-eq v3, v2, :cond_a0

    .line 1930
    iput-boolean v2, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    .line 1931
    iget-boolean v3, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    invoke-virtual {p0, v3, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->updateZenPolicy(ZIZ)V

    .line 1933
    :cond_a0
    return-void

    .line 1921
    .end local v2    # "haveBypassingApps":Z
    :goto_a1
    :try_start_a1
    monitor-exit v2
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_5f

    throw v3
.end method


# virtual methods
.method public areChannelsBypassingDnd()Z
    .registers 2

    .line 1966
    iget-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    return v0
.end method

.method public badgingEnabled(Landroid/os/UserHandle;)Z
    .registers 8
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 2822
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 2823
    .local v0, "userId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 2824
    return v2

    .line 2826
    :cond_9
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v1

    const/4 v3, 0x1

    if-gez v1, :cond_27

    .line 2827
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 2828
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "notification_badging"

    invoke-static {v4, v5, v3, v0}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    if-eqz v4, :cond_24

    move v2, v3

    .line 2827
    :cond_24
    invoke-virtual {v1, v0, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2832
    :cond_27
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    return v1
.end method

.method public bubblesEnabled(Landroid/os/UserHandle;)Z
    .registers 8
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 2858
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 2859
    .local v0, "userId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 2860
    return v2

    .line 2862
    :cond_9
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v1

    const/4 v3, 0x1

    if-gez v1, :cond_27

    .line 2863
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 2864
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "notification_bubbles"

    invoke-static {v4, v5, v3, v0}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    if-eqz v4, :cond_24

    move v2, v3

    .line 2863
    :cond_24
    invoke-virtual {v1, v0, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2868
    :cond_27
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    return v1
.end method

.method public canShowBadge(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 805
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 806
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 807
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_e

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    goto :goto_f

    .line 808
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 807
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_e
    const/4 v2, 0x1

    :goto_f
    monitor-exit v0

    return v2

    .line 808
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method public canShowNotificationsOnLockscreen(I)Z
    .registers 4
    .param p1, "userId"    # I

    .line 2911
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2912
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    .line 2914
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    return v0
.end method

.method public canShowPrivateNotificationsOnLockScreen(I)Z
    .registers 4
    .param p1, "userId"    # I

    .line 2919
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2920
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    .line 2922
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    return v0
.end method

.method public clearData(Ljava/lang/String;I)V
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 2739
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2740
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 2741
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_2d

    .line 2742
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    .line 2743
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    .line 2744
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    .line 2745
    const/4 v2, 0x0

    iput v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    .line 2746
    iput v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    .line 2747
    const/16 v3, -0x3e8

    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    .line 2748
    iput v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    .line 2749
    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    .line 2750
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    goto :goto_2d

    .line 2752
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_2b
    move-exception v1

    goto :goto_2f

    :cond_2d
    :goto_2d
    monitor-exit v0

    .line 2753
    return-void

    .line 2752
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_2b

    throw v1
.end method

.method clearLockedFieldsLocked(Landroid/app/NotificationChannel;)V
    .registers 3
    .param p1, "channel"    # Landroid/app/NotificationChannel;

    .line 1157
    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/NotificationChannel;->unlockFields(I)V

    .line 1158
    return-void
.end method

.method public createNotificationChannel(Ljava/lang/String;ILandroid/app/NotificationChannel;ZZIZ)Z
    .registers 25
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channel"    # Landroid/app/NotificationChannel;
    .param p4, "fromTargetApp"    # Z
    .param p5, "hasDndAccess"    # Z
    .param p6, "callingUid"    # I
    .param p7, "fromSystemOrSystemUi"    # Z

    .line 1002
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move-object/from16 v10, p3

    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1003
    invoke-static/range {p3 .. p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1004
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1005
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 1006
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    const/4 v3, 0x0

    if-ltz v0, :cond_32

    .line 1007
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    const/4 v4, 0x5

    if-gt v0, v4, :cond_32

    move v0, v2

    goto :goto_33

    :cond_32
    move v0, v3

    :goto_33
    const-string v4, "Invalid importance level"

    .line 1006
    invoke-static {v0, v4}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1009
    const/4 v4, 0x0

    .local v4, "needsPolicyFileChange":Z
    const/4 v5, 0x0

    .local v5, "wasUndeleted":Z
    const/4 v7, 0x0

    .line 1010
    .local v7, "needsDndChange":Z
    iget-object v11, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v11

    .line 1011
    :try_start_3e
    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v0

    move-object v12, v0

    .line 1012
    .local v12, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_55

    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    :cond_55
    goto :goto_65

    .line 1013
    :cond_56
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "NotificationChannelGroup doesn\'t exist"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v4    # "needsPolicyFileChange":Z
    .end local v5    # "wasUndeleted":Z
    .end local v7    # "needsDndChange":Z
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "channel":Landroid/app/NotificationChannel;
    .end local p4    # "fromTargetApp":Z
    .end local p5    # "hasDndAccess":Z
    .end local p6    # "callingUid":I
    .end local p7    # "fromSystemOrSystemUi":Z
    throw v0

    .line 1147
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v4    # "needsPolicyFileChange":Z
    .restart local v5    # "wasUndeleted":Z
    .restart local v7    # "needsDndChange":Z
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "channel":Landroid/app/NotificationChannel;
    .restart local p4    # "fromTargetApp":Z
    .restart local p5    # "hasDndAccess":Z
    .restart local p6    # "callingUid":I
    .restart local p7    # "fromSystemOrSystemUi":Z
    :catchall_5e
    move-exception v0

    move/from16 v2, p6

    move/from16 v3, p7

    goto/16 :goto_26e

    .line 1015
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_65
    const-string/jumbo v0, "miscellaneous"

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_262

    .line 1018
    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationChannel;

    move-object v13, v0

    .line 1019
    .local v13, "existing":Landroid/app/NotificationChannel;
    if-eqz v13, :cond_1a0

    if-eqz p4, :cond_1a0

    .line 1021
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 1023
    invoke-virtual {v13, v3}, Landroid/app/NotificationChannel;->setDeleted(Z)V

    .line 1024
    const-wide/16 v14, -0x1

    invoke-virtual {v13, v14, v15}, Landroid/app/NotificationChannel;->setDeletedTimeMs(J)V

    .line 1025
    const/4 v4, 0x1

    .line 1026
    const/4 v5, 0x1

    .line 1029
    invoke-direct {v1, v10, v8}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1031
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    invoke-interface {v0, v10, v9, v8}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelCreated(Landroid/app/NotificationChannel;ILjava/lang/String;)V
    :try_end_a3
    .catchall {:try_start_3e .. :try_end_a3} :catchall_5e

    move v14, v5

    goto :goto_a6

    .line 1021
    :cond_a5
    move v14, v5

    .line 1034
    .end local v5    # "wasUndeleted":Z
    .local v14, "wasUndeleted":Z
    :goto_a6
    :try_start_a6
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d2

    .line 1035
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    .line 1036
    const/4 v0, 0x1

    move v4, v0

    .end local v4    # "needsPolicyFileChange":Z
    .local v0, "needsPolicyFileChange":Z
    goto :goto_d2

    .line 1147
    .end local v0    # "needsPolicyFileChange":Z
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "existing":Landroid/app/NotificationChannel;
    .restart local v4    # "needsPolicyFileChange":Z
    :catchall_ca
    move-exception v0

    move/from16 v2, p6

    move/from16 v3, p7

    move v5, v14

    goto/16 :goto_26e

    .line 1038
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v13    # "existing":Landroid/app/NotificationChannel;
    :cond_d2
    :goto_d2
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e9

    .line 1039
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 1040
    const/4 v0, 0x1

    move v4, v0

    .line 1042
    :cond_e9
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->isBlockable()Z

    move-result v0

    invoke-virtual {v13}, Landroid/app/NotificationChannel;->isBlockable()Z

    move-result v2

    if-eq v0, v2, :cond_fc

    .line 1043
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->isBlockable()Z

    move-result v0

    invoke-virtual {v13, v0}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 1044
    const/4 v0, 0x1

    move v4, v0

    .line 1046
    :cond_fc
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_111

    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_111

    .line 1047
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    .line 1048
    const/4 v0, 0x1

    move v4, v0

    .line 1053
    :cond_111
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    .line 1054
    .local v0, "previousExistingImportance":I
    nop

    .line 1055
    invoke-static {v13}, Lcom/android/server/notification/NotificationChannelLogger;->getLoggingImportance(Landroid/app/NotificationChannel;)I

    move-result v6

    .line 1056
    .local v6, "previousLoggingImportance":I
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v2

    if-nez v2, :cond_133

    .line 1057
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v2

    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    if-ge v2, v3, :cond_133

    .line 1058
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v2

    invoke-virtual {v13, v2}, Landroid/app/NotificationChannel;->setImportance(I)V

    .line 1059
    const/4 v2, 0x1

    move v4, v2

    .line 1064
    :cond_133
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v2

    if-nez v2, :cond_15b

    if-eqz p5, :cond_15b

    .line 1065
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v2

    .line 1066
    .local v2, "bypassDnd":Z
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v3

    if-ne v2, v3, :cond_147

    if-eqz v14, :cond_15b

    .line 1067
    :cond_147
    invoke-virtual {v13, v2}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    .line 1068
    const/4 v4, 0x1

    .line 1070
    iget-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    if-ne v2, v3, :cond_158

    .line 1071
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3
    :try_end_153
    .catchall {:try_start_a6 .. :try_end_153} :catchall_ca

    if-eq v0, v3, :cond_156

    goto :goto_158

    :cond_156
    move v15, v7

    goto :goto_15c

    .line 1072
    :cond_158
    :goto_158
    const/4 v7, 0x1

    move v15, v7

    goto :goto_15c

    .line 1077
    .end local v2    # "bypassDnd":Z
    :cond_15b
    move v15, v7

    .end local v7    # "needsDndChange":Z
    .local v15, "needsDndChange":Z
    :goto_15c
    :try_start_15c
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getOriginalImportance()I

    move-result v2

    const/16 v3, -0x3e8

    if-ne v2, v3, :cond_178

    .line 1078
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v2

    invoke-virtual {v13, v2}, Landroid/app/NotificationChannel;->setOriginalImportance(I)V
    :try_end_16b
    .catchall {:try_start_15c .. :try_end_16b} :catchall_16f

    .line 1079
    const/4 v2, 0x1

    move/from16 v16, v2

    .end local v4    # "needsPolicyFileChange":Z
    .local v2, "needsPolicyFileChange":Z
    goto :goto_17a

    .line 1147
    .end local v0    # "previousExistingImportance":I
    .end local v2    # "needsPolicyFileChange":Z
    .end local v6    # "previousLoggingImportance":I
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "existing":Landroid/app/NotificationChannel;
    .restart local v4    # "needsPolicyFileChange":Z
    :catchall_16f
    move-exception v0

    move/from16 v2, p6

    move/from16 v3, p7

    move v5, v14

    move v7, v15

    goto/16 :goto_26e

    .line 1077
    .restart local v0    # "previousExistingImportance":I
    .restart local v6    # "previousLoggingImportance":I
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v13    # "existing":Landroid/app/NotificationChannel;
    :cond_178
    move/from16 v16, v4

    .line 1082
    .end local v4    # "needsPolicyFileChange":Z
    .local v16, "needsPolicyFileChange":Z
    :goto_17a
    if-eqz v16, :cond_18b

    .line 1083
    :try_start_17c
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    goto :goto_18b

    .line 1147
    .end local v0    # "previousExistingImportance":I
    .end local v6    # "previousLoggingImportance":I
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "existing":Landroid/app/NotificationChannel;
    :catchall_180
    move-exception v0

    move/from16 v2, p6

    move/from16 v3, p7

    move v5, v14

    move v7, v15

    move/from16 v4, v16

    goto/16 :goto_26e

    .line 1085
    .restart local v0    # "previousExistingImportance":I
    .restart local v6    # "previousLoggingImportance":I
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v13    # "existing":Landroid/app/NotificationChannel;
    :cond_18b
    :goto_18b
    if-eqz v16, :cond_19a

    if-nez v14, :cond_19a

    .line 1086
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    const/4 v7, 0x0

    move-object v3, v13

    move/from16 v4, p2

    move-object/from16 v5, p1

    invoke-interface/range {v2 .. v7}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelModified(Landroid/app/NotificationChannel;ILjava/lang/String;IZ)V
    :try_end_19a
    .catchall {:try_start_17c .. :try_end_19a} :catchall_180

    .line 1089
    .end local v0    # "previousExistingImportance":I
    .end local v6    # "previousLoggingImportance":I
    :cond_19a
    move v5, v14

    move v7, v15

    move/from16 v4, v16

    goto/16 :goto_244

    .line 1090
    .end local v14    # "wasUndeleted":Z
    .end local v15    # "needsDndChange":Z
    .end local v16    # "needsPolicyFileChange":Z
    .restart local v4    # "needsPolicyFileChange":Z
    .restart local v5    # "wasUndeleted":Z
    .restart local v7    # "needsDndChange":Z
    :cond_1a0
    :try_start_1a0
    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/16 v6, 0x1388

    if-ge v0, v6, :cond_254

    .line 1094
    const/4 v4, 0x1

    .line 1097
    if-eqz p4, :cond_1ba

    if-nez p5, :cond_1ba

    .line 1098
    iget v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    const/4 v6, 0x2

    if-ne v0, v6, :cond_1b6

    move v0, v2

    goto :goto_1b7

    :cond_1b6
    move v0, v3

    :goto_1b7
    invoke-virtual {v10, v0}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    .line 1100
    :cond_1ba
    if-eqz p4, :cond_1cf

    .line 1101
    iget v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    invoke-virtual {v10, v0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 1102
    if-eqz v13, :cond_1c8

    .line 1103
    invoke-virtual {v13}, Landroid/app/NotificationChannel;->getAllowBubbles()I

    move-result v0

    goto :goto_1c9

    .line 1104
    :cond_1c8
    const/4 v0, -0x1

    .line 1102
    :goto_1c9
    invoke-virtual {v10, v0}, Landroid/app/NotificationChannel;->setAllowBubbles(I)V

    .line 1105
    invoke-virtual {v10, v3}, Landroid/app/NotificationChannel;->setImportantConversation(Z)V

    .line 1107
    :cond_1cf
    invoke-virtual {v1, v10}, Lcom/android/server/notification/PreferencesHelper;->clearLockedFieldsLocked(Landroid/app/NotificationChannel;)V
    :try_end_1d2
    .catchall {:try_start_1a0 .. :try_end_1d2} :catchall_5e

    .line 1113
    :try_start_1d2
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v6

    invoke-static {v0, v6, v9}, Lcom/android/server/notification/PermissionHelper;->grantUriPermission(Lcom/android/server/uri/UriGrantsManagerInternal;Landroid/net/Uri;I)V
    :try_end_1db
    .catch Ljava/lang/SecurityException; {:try_start_1d2 .. :try_end_1db} :catch_1dc
    .catchall {:try_start_1d2 .. :try_end_1db} :catchall_5e

    .line 1118
    goto :goto_1e5

    .line 1114
    :catch_1dc
    move-exception v0

    nop

    .line 1116
    .local v0, "e":Ljava/lang/SecurityException;
    :try_start_1de
    sget-object v6, Landroid/provider/Settings$System;->DEFAULT_NOTIFICATION_URI:Landroid/net/Uri;

    sget-object v14, Landroid/app/Notification;->AUDIO_ATTRIBUTES_DEFAULT:Landroid/media/AudioAttributes;

    invoke-virtual {v10, v6, v14}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 1120
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_1e5
    iget-boolean v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    if-nez v0, :cond_1ed

    iget-boolean v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    if-eqz v0, :cond_1ee

    :cond_1ed
    goto :goto_1f0

    :cond_1ee
    move v0, v3

    goto :goto_1f1

    :goto_1f0
    move v0, v2

    :goto_1f1
    invoke-virtual {v10, v0}, Landroid/app/NotificationChannel;->setImportanceLockedByCriticalDeviceFunction(Z)V

    .line 1123
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v0

    if-ne v0, v2, :cond_1ff

    .line 1124
    const/16 v6, -0x3e8

    invoke-virtual {v10, v6}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 1127
    :cond_1ff
    iget-boolean v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    if-nez v0, :cond_206

    .line 1128
    invoke-virtual {v10, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 1130
    :cond_206
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/app/NotificationChannel;->setOriginalImportance(I)V

    .line 1133
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_222

    .line 1134
    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    .line 1135
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "Tried to create a conversation channel without a preexisting parent"

    .line 1134
    invoke-static {v0, v3}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1139
    :cond_222
    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1140
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v0

    iget-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    if-eq v0, v3, :cond_234

    .line 1141
    const/4 v7, 0x1

    .line 1143
    :cond_234
    invoke-direct {v1, v10, v8}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1145
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    invoke-interface {v0, v10, v9, v8}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelCreated(Landroid/app/NotificationChannel;ILjava/lang/String;)V

    .line 1147
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "existing":Landroid/app/NotificationChannel;
    :goto_244
    monitor-exit v11
    :try_end_245
    .catchall {:try_start_1de .. :try_end_245} :catchall_5e

    .line 1149
    if-eqz v7, :cond_24f

    .line 1150
    move/from16 v2, p6

    move/from16 v3, p7

    invoke-direct {v1, v2, v3}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    goto :goto_253

    .line 1149
    :cond_24f
    move/from16 v2, p6

    move/from16 v3, p7

    .line 1153
    :goto_253
    return v4

    .line 1091
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v13    # "existing":Landroid/app/NotificationChannel;
    :cond_254
    move/from16 v2, p6

    move/from16 v3, p7

    :try_start_258
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v6, "Limit exceed; cannot create more channels"

    invoke-direct {v0, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "needsPolicyFileChange":Z
    .end local v5    # "wasUndeleted":Z
    .end local v7    # "needsDndChange":Z
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "channel":Landroid/app/NotificationChannel;
    .end local p4    # "fromTargetApp":Z
    .end local p5    # "hasDndAccess":Z
    .end local p6    # "callingUid":I
    .end local p7    # "fromSystemOrSystemUi":Z
    throw v0

    .line 1147
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "existing":Landroid/app/NotificationChannel;
    .restart local v4    # "needsPolicyFileChange":Z
    .restart local v5    # "wasUndeleted":Z
    .restart local v7    # "needsDndChange":Z
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "channel":Landroid/app/NotificationChannel;
    .restart local p4    # "fromTargetApp":Z
    .restart local p5    # "hasDndAccess":Z
    .restart local p6    # "callingUid":I
    .restart local p7    # "fromSystemOrSystemUi":Z
    :catchall_260
    move-exception v0

    goto :goto_26e

    .line 1016
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_262
    move/from16 v2, p6

    move/from16 v3, p7

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Reserved id"

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v4    # "needsPolicyFileChange":Z
    .end local v5    # "wasUndeleted":Z
    .end local v7    # "needsDndChange":Z
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "channel":Landroid/app/NotificationChannel;
    .end local p4    # "fromTargetApp":Z
    .end local p5    # "hasDndAccess":Z
    .end local p6    # "callingUid":I
    .end local p7    # "fromSystemOrSystemUi":Z
    throw v0

    .line 1147
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v4    # "needsPolicyFileChange":Z
    .restart local v5    # "wasUndeleted":Z
    .restart local v7    # "needsDndChange":Z
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "channel":Landroid/app/NotificationChannel;
    .restart local p4    # "fromTargetApp":Z
    .restart local p5    # "hasDndAccess":Z
    .restart local p6    # "callingUid":I
    .restart local p7    # "fromSystemOrSystemUi":Z
    :goto_26e
    monitor-exit v11
    :try_end_26f
    .catchall {:try_start_258 .. :try_end_26f} :catchall_260

    throw v0
.end method

.method public createNotificationChannelGroup(Ljava/lang/String;ILandroid/app/NotificationChannelGroup;ZIZ)V
    .registers 20
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "group"    # Landroid/app/NotificationChannelGroup;
    .param p4, "fromTargetApp"    # Z
    .param p5, "callingUid"    # I
    .param p6, "fromSystemOrSystemUi"    # Z

    .line 952
    move-object v1, p0

    move-object/from16 v8, p3

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 953
    invoke-static/range {p3 .. p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 954
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 955
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_dc

    .line 958
    const/4 v2, 0x0

    .line 959
    .local v2, "needsDndChange":Z
    iget-object v9, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 960
    :try_start_1e
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v0

    .line 961
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    const/16 v4, 0x1770

    if-ge v3, v4, :cond_cc

    .line 964
    const/4 v3, 0x0

    if-eqz p4, :cond_3b

    .line 965
    invoke-virtual {v8, v3}, Landroid/app/NotificationChannelGroup;->setBlocked(Z)V

    goto :goto_3b

    .line 992
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_33
    move-exception v0

    move-object v12, p1

    move/from16 v3, p5

    move/from16 v4, p6

    goto/16 :goto_da

    .line 967
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_3b
    :goto_3b
    iget-object v4, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationChannelGroup;

    move-object v10, v4

    .line 968
    .local v10, "oldGroup":Landroid/app/NotificationChannelGroup;
    const/4 v4, 0x1

    if-eqz v10, :cond_7a

    .line 969
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->getChannels()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/app/NotificationChannelGroup;->setChannels(Ljava/util/List;)V

    .line 972
    if-eqz p4, :cond_6a

    .line 973
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v5

    invoke-virtual {v8, v5}, Landroid/app/NotificationChannelGroup;->setBlocked(Z)V

    .line 974
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getUserLockedFields()I

    move-result v5

    invoke-virtual {v8, v5}, Landroid/app/NotificationChannelGroup;->unlockFields(I)V

    .line 975
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->getUserLockedFields()I

    move-result v5

    invoke-virtual {v8, v5}, Landroid/app/NotificationChannelGroup;->lockFields(I)V

    goto :goto_7a

    .line 978
    :cond_6a
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v5

    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v6

    if-eq v5, v6, :cond_7a

    .line 979
    invoke-virtual {v8, v4}, Landroid/app/NotificationChannelGroup;->lockFields(I)V
    :try_end_77
    .catchall {:try_start_1e .. :try_end_77} :catchall_33

    .line 980
    const/4 v2, 0x1

    move v11, v2

    goto :goto_7b

    .line 984
    :cond_7a
    :goto_7a
    move v11, v2

    .end local v2    # "needsDndChange":Z
    .local v11, "needsDndChange":Z
    :goto_7b
    :try_start_7b
    invoke-virtual {v8, v10}, Landroid/app/NotificationChannelGroup;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b1

    .line 986
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v2
    :try_end_85
    .catchall {:try_start_7b .. :try_end_85} :catchall_ae

    move-object v12, p1

    :try_start_86
    invoke-direct {p0, v2, p1}, Lcom/android/server/notification/PreferencesHelper;->getChannelGroupLog(Ljava/lang/String;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 987
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    if-nez v10, :cond_93

    move v6, v4

    goto :goto_94

    :cond_93
    move v6, v3

    :goto_94
    if-eqz v10, :cond_a5

    .line 989
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v5

    if-eqz v5, :cond_a5

    move v7, v4

    goto :goto_a6

    .line 992
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v10    # "oldGroup":Landroid/app/NotificationChannelGroup;
    :catchall_9e
    move-exception v0

    :goto_9f
    move/from16 v3, p5

    move/from16 v4, p6

    move v2, v11

    goto :goto_da

    .line 989
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v10    # "oldGroup":Landroid/app/NotificationChannelGroup;
    :cond_a5
    move v7, v3

    .line 987
    :goto_a6
    move-object/from16 v3, p3

    move v4, p2

    move-object v5, p1

    invoke-interface/range {v2 .. v7}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelGroup(Landroid/app/NotificationChannelGroup;ILjava/lang/String;ZZ)V

    goto :goto_b2

    .line 992
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v10    # "oldGroup":Landroid/app/NotificationChannelGroup;
    :catchall_ae
    move-exception v0

    move-object v12, p1

    goto :goto_9f

    .line 984
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v10    # "oldGroup":Landroid/app/NotificationChannelGroup;
    :cond_b1
    move-object v12, p1

    .line 991
    :goto_b2
    iget-object v2, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    nop

    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v10    # "oldGroup":Landroid/app/NotificationChannelGroup;
    monitor-exit v9
    :try_end_bd
    .catchall {:try_start_86 .. :try_end_bd} :catchall_9e

    .line 993
    if-eqz v11, :cond_c7

    .line 994
    move/from16 v3, p5

    move/from16 v4, p6

    invoke-direct {p0, v3, v4}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    goto :goto_cb

    .line 993
    :cond_c7
    move/from16 v3, p5

    move/from16 v4, p6

    .line 996
    :goto_cb
    return-void

    .line 962
    .end local v11    # "needsDndChange":Z
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "needsDndChange":Z
    :cond_cc
    move-object v12, p1

    move/from16 v3, p5

    move/from16 v4, p6

    :try_start_d1
    new-instance v5, Ljava/lang/IllegalStateException;

    const-string v6, "Limit exceed; cannot create more groups"

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "needsDndChange":Z
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "group":Landroid/app/NotificationChannelGroup;
    .end local p4    # "fromTargetApp":Z
    .end local p5    # "callingUid":I
    .end local p6    # "fromSystemOrSystemUi":Z
    throw v5

    .line 992
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "needsDndChange":Z
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "group":Landroid/app/NotificationChannelGroup;
    .restart local p4    # "fromTargetApp":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "fromSystemOrSystemUi":Z
    :catchall_d9
    move-exception v0

    :goto_da
    monitor-exit v9
    :try_end_db
    .catchall {:try_start_d1 .. :try_end_db} :catchall_d9

    throw v0

    .line 956
    .end local v2    # "needsDndChange":Z
    :cond_dc
    move-object v12, p1

    move/from16 v3, p5

    move/from16 v4, p6

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v2, "group.getName() can\'t be empty"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public deleteConversations(Ljava/lang/String;ILjava/util/Set;IZ)Ljava/util/List;
    .registers 14
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p4, "callingUid"    # I
    .param p5, "fromSystemOrSystemUi"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;IZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1751
    .local p3, "conversationIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1752
    .local v0, "deletedChannelIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1753
    :try_start_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 1754
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_12

    .line 1755
    monitor-exit v1

    return-object v0

    .line 1773
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_10
    move-exception v2

    goto :goto_68

    .line 1757
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_12
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1758
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_19
    if-ge v4, v3, :cond_58

    .line 1759
    iget-object v5, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1760
    .local v5, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_55

    .line 1761
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_55

    .line 1762
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->setDeleted(Z)V

    .line 1763
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Landroid/app/NotificationChannel;->setDeletedTimeMs(J)V

    .line 1764
    invoke-direct {p0, v5, p1}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v6

    .line 1765
    .local v6, "lm":Landroid/metrics/LogMaker;
    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    .line 1767
    invoke-static {v6}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1768
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    invoke-interface {v7, v5, p2, p1}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelDeleted(Landroid/app/NotificationChannel;ILjava/lang/String;)V

    .line 1770
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1758
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    .end local v6    # "lm":Landroid/metrics/LogMaker;
    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_58
    nop

    .line 1773
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "N":I
    .end local v4    # "i":I
    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_8 .. :try_end_5a} :catchall_10

    .line 1774
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_67

    iget-boolean v1, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    if-eqz v1, :cond_67

    .line 1775
    invoke-direct {p0, p4, p5}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    .line 1777
    :cond_67
    return-object v0

    .line 1773
    :goto_68
    :try_start_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_10

    throw v2
.end method

.method public deleteNotificationChannel(Ljava/lang/String;ILjava/lang/String;IZ)Z
    .registers 12
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "callingUid"    # I
    .param p5, "fromSystemOrSystemUi"    # Z

    .line 1394
    const/4 v0, 0x0

    .line 1395
    .local v0, "deletedChannel":Z
    const/4 v1, 0x0

    .line 1396
    .local v1, "channelBypassedDnd":Z
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1397
    :try_start_5
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v3

    .line 1398
    .local v3, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v3, :cond_10

    .line 1399
    monitor-exit v2

    const/4 v2, 0x0

    return v2

    .line 1406
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_e
    move-exception v3

    goto :goto_2b

    .line 1401
    .restart local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_10
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationChannel;

    .line 1402
    .local v4, "channel":Landroid/app/NotificationChannel;
    if-eqz v4, :cond_24

    .line 1403
    invoke-virtual {v4}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v5

    move v1, v5

    .line 1404
    invoke-direct {p0, v4, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->deleteNotificationChannelLocked(Landroid/app/NotificationChannel;Ljava/lang/String;I)Z

    move-result v5

    move v0, v5

    .line 1406
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channel":Landroid/app/NotificationChannel;
    :cond_24
    monitor-exit v2
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_e

    .line 1407
    if-eqz v1, :cond_2a

    .line 1408
    invoke-direct {p0, p4, p5}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    .line 1410
    :cond_2a
    return v0

    .line 1406
    :goto_2b
    :try_start_2b
    monitor-exit v2
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_e

    throw v3
.end method

.method public deleteNotificationChannelGroup(Ljava/lang/String;ILjava/lang/String;IZ)Ljava/util/List;
    .registers 15
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "groupId"    # Ljava/lang/String;
    .param p4, "callingUid"    # I
    .param p5, "fromSystemOrSystemUi"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "IZ)",
            "Ljava/util/List<",
            "Landroid/app/NotificationChannel;",
            ">;"
        }
    .end annotation

    .line 1602
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1603
    .local v0, "deletedChannels":Ljava/util/List;, "Ljava/util/List<Landroid/app/NotificationChannel;>;"
    const/4 v1, 0x0

    .line 1604
    .local v1, "groupBypassedDnd":Z
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1605
    :try_start_9
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v3

    .line 1606
    .local v3, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v3, :cond_15

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_16

    :cond_15
    goto :goto_59

    .line 1610
    :cond_16
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v4, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationChannelGroup;

    .line 1611
    .local v4, "channelGroup":Landroid/app/NotificationChannelGroup;
    if-eqz v4, :cond_28

    .line 1612
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    invoke-interface {v5, v4, p2, p1}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelGroupDeleted(Landroid/app/NotificationChannelGroup;ILjava/lang/String;)V

    goto :goto_28

    .line 1625
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channelGroup":Landroid/app/NotificationChannelGroup;
    :catchall_26
    move-exception v3

    goto :goto_5b

    .line 1616
    .restart local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v4    # "channelGroup":Landroid/app/NotificationChannelGroup;
    :cond_28
    :goto_28
    iget-object v5, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    .line 1617
    .local v5, "N":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2f
    if-ge v6, v5, :cond_51

    .line 1618
    iget-object v7, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v7, v6}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/NotificationChannel;

    .line 1619
    .local v7, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4e

    .line 1620
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v8

    or-int/2addr v1, v8

    .line 1621
    invoke-direct {p0, v7, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->deleteNotificationChannelLocked(Landroid/app/NotificationChannel;Ljava/lang/String;I)Z

    .line 1622
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1617
    .end local v7    # "nc":Landroid/app/NotificationChannel;
    :cond_4e
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    :cond_51
    nop

    .line 1625
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channelGroup":Landroid/app/NotificationChannelGroup;
    .end local v5    # "N":I
    .end local v6    # "i":I
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_9 .. :try_end_53} :catchall_26

    .line 1626
    if-eqz v1, :cond_58

    .line 1627
    invoke-direct {p0, p4, p5}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    .line 1629
    :cond_58
    return-object v0

    .line 1607
    .restart local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_59
    :try_start_59
    monitor-exit v2

    return-object v0

    .line 1625
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_5b
    monitor-exit v2
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_26

    throw v3
.end method

.method didUserEverDemoteInvalidMsgApp(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 885
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 886
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 887
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_11

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userDemotedMsgApp:Z

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    .line 888
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_14

    .line 887
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    const/4 v2, 0x0

    :goto_12
    monitor-exit v0

    return v2

    .line 888
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_f

    throw v1
.end method

.method public dump(Landroid/util/proto/ProtoOutputStream;Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;)V
    .registers 13
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/proto/ProtoOutputStream;",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)V"
        }
    .end annotation

    .line 2090
    .local p3, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    iget-object v8, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 2091
    :try_start_3
    iget-object v6, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    const-wide v3, 0x20b00000002L

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/notification/PreferencesHelper;->dumpPackagePreferencesLocked(Landroid/util/proto/ProtoOutputStream;JLcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 2093
    iget-object v6, p0, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    const/4 v7, 0x0

    const-wide v3, 0x20b00000003L

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v1 .. v7}, Lcom/android/server/notification/PreferencesHelper;->dumpPackagePreferencesLocked(Landroid/util/proto/ProtoOutputStream;JLcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 2095
    monitor-exit v8

    .line 2096
    return-void

    .line 2095
    :catchall_21
    move-exception v0

    monitor-exit v8
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v0
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;)V
    .registers 13
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/String;",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)V"
        }
    .end annotation

    .line 2076
    .local p4, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2077
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "per-package config version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/notification/PreferencesHelper;->XML_VERSION:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2079
    const-string v0, "PackagePreferences:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2080
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2081
    :try_start_22
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/PreferencesHelper;->dumpPackagePreferencesLocked(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 2082
    const-string v1, "Restored without uid:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2083
    iget-object v6, p0, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/PreferencesHelper;->dumpPackagePreferencesLocked(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 2084
    monitor-exit v0

    .line 2085
    return-void

    .line 2084
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_22 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public dumpBansJson(Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;)Lorg/json/JSONArray;
    .registers 11
    .param p1, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 2528
    .local p2, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 2529
    .local v0, "bans":Lorg/json/JSONArray;
    invoke-virtual {p0, p2}, Lcom/android/server/notification/PreferencesHelper;->getPermissionBasedPackageBans(Landroid/util/ArrayMap;)Ljava/util/Map;

    move-result-object v1

    .line 2530
    .local v1, "packageBans":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_53

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2531
    .local v3, "ban":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 2532
    .local v4, "userId":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2533
    .local v5, "packageName":Ljava/lang/String;
    if-eqz p1, :cond_39

    invoke-virtual {p1, v5}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_52

    .line 2534
    :cond_39
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 2536
    .local v6, "banJson":Lorg/json/JSONObject;
    :try_start_3e
    const-string/jumbo v7, "userId"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2537
    const-string/jumbo v7, "packageName"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4a
    .catch Lorg/json/JSONException; {:try_start_3e .. :try_end_4a} :catch_4b

    .line 2540
    goto :goto_4f

    .line 2538
    :catch_4b
    move-exception v7

    .line 2539
    .local v7, "e":Lorg/json/JSONException;
    invoke-virtual {v7}, Lorg/json/JSONException;->printStackTrace()V

    .line 2541
    .end local v7    # "e":Lorg/json/JSONException;
    :goto_4f
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2543
    .end local v3    # "ban":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v4    # "userId":I
    .end local v5    # "packageName":Ljava/lang/String;
    .end local v6    # "banJson":Lorg/json/JSONObject;
    :cond_52
    goto :goto_11

    .line 2544
    :cond_53
    return-object v0
.end method

.method public dumpChannelsJson(Lcom/android/server/notification/NotificationManagerService$DumpFilter;)Lorg/json/JSONArray;
    .registers 10
    .param p1, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;

    .line 2587
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 2588
    .local v0, "channels":Lorg/json/JSONArray;
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->getPackageChannels()Ljava/util/Map;

    move-result-object v1

    .line 2589
    .local v1, "packageChannels":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2590
    .local v3, "channelCount":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2591
    .local v4, "packageName":Ljava/lang/String;
    if-eqz p1, :cond_2b

    invoke-virtual {p1, v4}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_47

    .line 2592
    :cond_2b
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 2594
    .local v5, "channelCountJson":Lorg/json/JSONObject;
    :try_start_30
    const-string/jumbo v6, "packageName"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2595
    const-string v6, "channelCount"

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3f
    .catch Lorg/json/JSONException; {:try_start_30 .. :try_end_3f} :catch_40

    .line 2598
    goto :goto_44

    .line 2596
    :catch_40
    move-exception v6

    .line 2597
    .local v6, "e":Lorg/json/JSONException;
    invoke-virtual {v6}, Lorg/json/JSONException;->printStackTrace()V

    .line 2599
    .end local v6    # "e":Lorg/json/JSONException;
    :goto_44
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2601
    .end local v3    # "channelCount":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "channelCountJson":Lorg/json/JSONObject;
    :cond_47
    goto :goto_11

    .line 2602
    :cond_48
    return-object v0
.end method

.method public dumpJson(Lcom/android/server/notification/NotificationManagerService$DumpFilter;Landroid/util/ArrayMap;)Lorg/json/JSONObject;
    .registers 20
    .param p1, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/notification/NotificationManagerService$DumpFilter;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 2426
    .local p2, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v4, v0

    .line 2427
    .local v4, "ranking":Lorg/json/JSONObject;
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    move-object v5, v0

    .line 2428
    .local v5, "PackagePreferencess":Lorg/json/JSONArray;
    iget-object v6, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 2430
    :try_start_15
    const-string/jumbo v0, "noUid"

    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v7

    invoke-virtual {v4, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_15 .. :try_end_21} :catch_25
    .catchall {:try_start_15 .. :try_end_21} :catchall_22

    .line 2433
    goto :goto_26

    .line 2434
    :catchall_22
    move-exception v0

    goto/16 :goto_1ad

    .line 2431
    :catch_25
    move-exception v0

    .line 2434
    :goto_26
    :try_start_26
    monitor-exit v6
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_22

    .line 2437
    const/4 v0, 0x0

    .line 2438
    .local v0, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    if-eqz v3, :cond_30

    .line 2439
    invoke-virtual/range {p2 .. p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v7, v0

    goto :goto_31

    .line 2438
    :cond_30
    move-object v7, v0

    .line 2442
    .end local v0    # "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    .local v7, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    :goto_31
    iget-object v8, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 2443
    :try_start_34
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    move v6, v0

    .line 2444
    .local v6, "N":I
    const/4 v0, 0x0

    move v9, v0

    .local v9, "i":I
    :goto_3d
    const/4 v10, 0x0

    const/4 v11, 0x3

    if-ge v9, v6, :cond_13e

    .line 2445
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v0, v9}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-object v12, v0

    .line 2446
    .local v12, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v2, :cond_54

    iget-object v0, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13a

    :cond_54
    goto :goto_58

    .line 2487
    .end local v6    # "N":I
    .end local v9    # "i":I
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_55
    move-exception v0

    goto/16 :goto_1ab

    .line 2447
    .restart local v6    # "N":I
    .restart local v9    # "i":I
    .restart local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_58
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_5d
    .catchall {:try_start_34 .. :try_end_5d} :catchall_55

    move-object v13, v0

    .line 2449
    .local v13, "PackagePreferences":Lorg/json/JSONObject;
    :try_start_5e
    const-string/jumbo v0, "userId"

    iget v14, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v14}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v14

    invoke-virtual {v13, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2450
    const-string/jumbo v0, "packageName"

    iget-object v14, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v13, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2451
    new-instance v0, Landroid/util/Pair;

    iget v14, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-object v15, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-direct {v0, v14, v15}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2452
    .local v0, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz v3, :cond_ab

    .line 2453
    invoke-interface {v7, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ab

    .line 2454
    const-string/jumbo v14, "importance"

    .line 2456
    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/util/Pair;

    iget-object v15, v15, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eqz v15, :cond_9c

    .line 2457
    move v10, v11

    goto :goto_9d

    :cond_9c
    nop

    .line 2455
    :goto_9d
    invoke-static {v10}, Landroid/service/notification/NotificationListenerService$Ranking;->importanceToString(I)Ljava/lang/String;

    move-result-object v10

    .line 2454
    invoke-virtual {v13, v14, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2458
    invoke-interface {v7, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_ab

    .line 2481
    .end local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :catch_a8
    move-exception v0

    goto/16 :goto_137

    .line 2460
    .restart local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_ab
    :goto_ab
    iget v10, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    if-eqz v10, :cond_bb

    .line 2461
    const-string/jumbo v10, "priority"

    iget v11, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    .line 2462
    invoke-static {v11}, Landroid/app/Notification;->priorityToString(I)Ljava/lang/String;

    move-result-object v11

    .line 2461
    invoke-virtual {v13, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2464
    :cond_bb
    iget v10, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    const/16 v11, -0x3e8

    if-eq v10, v11, :cond_cd

    .line 2465
    const-string/jumbo v10, "visibility"

    iget v11, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    .line 2466
    invoke-static {v11}, Landroid/app/Notification;->visibilityToString(I)Ljava/lang/String;

    move-result-object v11

    .line 2465
    invoke-virtual {v13, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2468
    :cond_cd
    iget-boolean v10, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    const/4 v11, 0x1

    if-eq v10, v11, :cond_de

    .line 2469
    const-string/jumbo v10, "showBadge"

    iget-boolean v11, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v13, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2471
    :cond_de
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 2472
    .local v10, "channels":Lorg/json/JSONArray;
    iget-object v11, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v11}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_ed
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_102

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/app/NotificationChannel;

    .line 2473
    .local v14, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v14}, Landroid/app/NotificationChannel;->toJson()Lorg/json/JSONObject;

    move-result-object v15

    invoke-virtual {v10, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2474
    nop

    .end local v14    # "channel":Landroid/app/NotificationChannel;
    goto :goto_ed

    .line 2475
    :cond_102
    const-string v11, "channels"

    invoke-virtual {v13, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2476
    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    .line 2477
    .local v11, "groups":Lorg/json/JSONArray;
    iget-object v14, v12, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v14}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_116
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_12e

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/app/NotificationChannelGroup;

    .line 2478
    .local v15, "group":Landroid/app/NotificationChannelGroup;
    move-object/from16 v16, v0

    .end local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .local v16, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-virtual {v15}, Landroid/app/NotificationChannelGroup;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2479
    move-object/from16 v0, v16

    .end local v15    # "group":Landroid/app/NotificationChannelGroup;
    goto :goto_116

    .line 2480
    .end local v16    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .restart local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_12e
    move-object/from16 v16, v0

    .end local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .restart local v16    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    const-string/jumbo v0, "groups"

    invoke-virtual {v13, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_136
    .catch Lorg/json/JSONException; {:try_start_5e .. :try_end_136} :catch_a8
    .catchall {:try_start_5e .. :try_end_136} :catchall_55

    .line 2483
    .end local v10    # "channels":Lorg/json/JSONArray;
    .end local v11    # "groups":Lorg/json/JSONArray;
    .end local v16    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    nop

    .line 2484
    :goto_137
    :try_start_137
    invoke-virtual {v5, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2444
    .end local v12    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v13    # "PackagePreferences":Lorg/json/JSONObject;
    :cond_13a
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3d

    :cond_13e
    nop

    .line 2487
    .end local v6    # "N":I
    .end local v9    # "i":I
    monitor-exit v8
    :try_end_140
    .catchall {:try_start_137 .. :try_end_140} :catchall_55

    .line 2490
    if-eqz v7, :cond_1a3

    .line 2491
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_146
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    nop

    if-eqz v0, :cond_1a3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/util/Pair;

    .line 2492
    .local v8, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz v2, :cond_160

    iget-object v0, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/android/server/notification/NotificationManagerService$DumpFilter;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a2

    .line 2493
    :cond_160
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v9, v0

    .line 2495
    .local v9, "PackagePreferences":Lorg/json/JSONObject;
    :try_start_166
    const-string/jumbo v0, "userId"

    iget-object v12, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static {v12}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v12

    invoke-virtual {v9, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2496
    const-string/jumbo v0, "packageName"

    iget-object v12, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v9, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2497
    const-string/jumbo v0, "importance"

    .line 2499
    invoke-virtual {v3, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/util/Pair;

    iget-object v12, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-eqz v12, :cond_195

    .line 2500
    move v12, v11

    goto :goto_196

    :cond_195
    move v12, v10

    .line 2498
    :goto_196
    invoke-static {v12}, Landroid/service/notification/NotificationListenerService$Ranking;->importanceToString(I)Ljava/lang/String;

    move-result-object v12

    .line 2497
    invoke-virtual {v9, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_19d
    .catch Lorg/json/JSONException; {:try_start_166 .. :try_end_19d} :catch_19e

    .line 2503
    goto :goto_19f

    .line 2501
    :catch_19e
    move-exception v0

    .line 2504
    :goto_19f
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2506
    .end local v8    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v9    # "PackagePreferences":Lorg/json/JSONObject;
    :cond_1a2
    goto :goto_146

    .line 2510
    :cond_1a3
    :try_start_1a3
    const-string v0, "PackagePreferencess"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1a8
    .catch Lorg/json/JSONException; {:try_start_1a3 .. :try_end_1a8} :catch_1a9

    .line 2513
    goto :goto_1aa

    .line 2511
    :catch_1a9
    move-exception v0

    .line 2514
    :goto_1aa
    return-object v4

    .line 2487
    :goto_1ab
    :try_start_1ab
    monitor-exit v8
    :try_end_1ac
    .catchall {:try_start_1ab .. :try_end_1ac} :catchall_55

    throw v0

    .line 2434
    .end local v7    # "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    :goto_1ad
    :try_start_1ad
    monitor-exit v6
    :try_end_1ae
    .catchall {:try_start_1ad .. :try_end_1ae} :catchall_22

    throw v0
.end method

.method public getAppLockedFields(Ljava/lang/String;I)I
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 797
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 798
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 799
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_e

    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    goto :goto_f

    .line 800
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 799
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_e
    const/4 v2, 0x0

    :goto_f
    monitor-exit v0

    return v2

    .line 800
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method public getBlockedChannelCount(Ljava/lang/String;I)I
    .registers 10
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 1861
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1862
    const/4 v0, 0x0

    .line 1863
    .local v0, "blockedCount":I
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1864
    :try_start_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 1865
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_11

    .line 1866
    monitor-exit v1

    return v0

    .line 1876
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v2

    goto :goto_36

    .line 1868
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1869
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_18
    if-ge v4, v3, :cond_33

    .line 1870
    iget-object v5, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1871
    .local v5, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-nez v6, :cond_30

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v6

    if-nez v6, :cond_30

    .line 1872
    add-int/lit8 v0, v0, 0x1

    .line 1869
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_33
    nop

    .line 1875
    .end local v4    # "i":I
    monitor-exit v1

    return v0

    .line 1876
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "N":I
    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_7 .. :try_end_37} :catchall_f

    throw v2
.end method

.method public getBubblePreference(Ljava/lang/String;I)I
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 790
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 791
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 792
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_e

    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    goto :goto_f

    .line 793
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 792
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_e
    const/4 v2, 0x0

    :goto_f
    monitor-exit v0

    return v2

    .line 793
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method public getConversationNotificationChannel(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)Landroid/app/NotificationChannel;
    .registers 12
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "conversationId"    # Ljava/lang/String;
    .param p5, "returnParentIfNoConversationChannel"    # Z
    .param p6, "includeDeleted"    # Z

    .line 1354
    invoke-static {p1}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1355
    const/4 v0, -0x1

    if-ne p2, v0, :cond_8

    .line 1356
    const/4 v0, 0x0

    return-object v0

    .line 1358
    :cond_8
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1359
    :try_start_b
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1360
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez p3, :cond_18

    .line 1361
    const-string/jumbo v2, "miscellaneous"

    move-object p3, v2

    goto :goto_18

    .line 1376
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_16
    move-exception v1

    goto :goto_3a

    .line 1363
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_18
    :goto_18
    const/4 v2, 0x0

    .line 1364
    .local v2, "channel":Landroid/app/NotificationChannel;
    if-eqz p4, :cond_20

    .line 1366
    invoke-direct {p0, v1, p3, p4, p6}, Lcom/android/server/notification/PreferencesHelper;->findConversationChannel(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/NotificationChannel;

    move-result-object v3

    move-object v2, v3

    .line 1368
    :cond_20
    if-nez v2, :cond_38

    if-eqz p5, :cond_38

    .line 1370
    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannel;

    .line 1371
    .local v3, "nc":Landroid/app/NotificationChannel;
    if-eqz v3, :cond_38

    if-nez p6, :cond_36

    invoke-virtual {v3}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v4

    if-nez v4, :cond_38

    .line 1372
    :cond_36
    monitor-exit v0

    return-object v3

    .line 1375
    .end local v3    # "nc":Landroid/app/NotificationChannel;
    :cond_38
    monitor-exit v0

    return-object v2

    .line 1376
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "channel":Landroid/app/NotificationChannel;
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_b .. :try_end_3b} :catchall_16

    throw v1
.end method

.method public getConversations(Landroid/util/IntArray;Z)Ljava/util/ArrayList;
    .registers 15
    .param p1, "userIds"    # Landroid/util/IntArray;
    .param p2, "onlyImportant"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/IntArray;",
            "Z)",
            "Ljava/util/ArrayList<",
            "Landroid/service/notification/ConversationChannelWrapper;",
            ">;"
        }
    .end annotation

    .line 1666
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1667
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1668
    .local v1, "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 1669
    .local v3, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/util/IntArray;->binarySearch(I)I

    move-result v4

    if-ltz v4, :cond_b1

    .line 1670
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    .line 1671
    .local v4, "N":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_31
    if-ge v5, v4, :cond_b1

    .line 1672
    iget-object v6, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationChannel;

    .line 1673
    .local v6, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v6}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_ae

    invoke-virtual {v6}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v7

    if-nez v7, :cond_ae

    .line 1674
    invoke-virtual {v6}, Landroid/app/NotificationChannel;->isDemoted()Z

    move-result v7

    if-nez v7, :cond_ae

    .line 1675
    invoke-virtual {v6}, Landroid/app/NotificationChannel;->isImportantConversation()Z

    move-result v7

    if-nez v7, :cond_59

    if-nez p2, :cond_ae

    .line 1676
    :cond_59
    new-instance v7, Landroid/service/notification/ConversationChannelWrapper;

    invoke-direct {v7}, Landroid/service/notification/ConversationChannelWrapper;-><init>()V

    .line 1678
    .local v7, "conversation":Landroid/service/notification/ConversationChannelWrapper;
    iget-object v8, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/service/notification/ConversationChannelWrapper;->setPkg(Ljava/lang/String;)V

    .line 1679
    iget v8, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {v7, v8}, Landroid/service/notification/ConversationChannelWrapper;->setUid(I)V

    .line 1680
    invoke-virtual {v7, v6}, Landroid/service/notification/ConversationChannelWrapper;->setNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1681
    iget-object v8, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/NotificationChannel;

    .line 1682
    .local v8, "parent":Landroid/app/NotificationChannel;
    if-nez v8, :cond_7b

    .line 1683
    const/4 v9, 0x0

    goto :goto_7f

    .line 1684
    :cond_7b
    invoke-virtual {v8}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v9

    .line 1682
    :goto_7f
    invoke-virtual {v7, v9}, Landroid/service/notification/ConversationChannelWrapper;->setParentChannelLabel(Ljava/lang/CharSequence;)V

    .line 1685
    const/4 v9, 0x0

    .line 1686
    .local v9, "blockedByGroup":Z
    invoke-virtual {v6}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_a9

    .line 1687
    iget-object v10, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual {v6}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/NotificationChannelGroup;

    .line 1688
    .local v10, "group":Landroid/app/NotificationChannelGroup;
    if-eqz v10, :cond_a9

    .line 1689
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v11

    if-eqz v11, :cond_9f

    .line 1690
    const/4 v9, 0x1

    goto :goto_a9

    .line 1692
    :cond_9f
    invoke-virtual {v10}, Landroid/app/NotificationChannelGroup;->getName()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/service/notification/ConversationChannelWrapper;->setGroupLabel(Ljava/lang/CharSequence;)V

    goto :goto_a9

    .line 1705
    .end local v1    # "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    .end local v3    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "N":I
    .end local v5    # "i":I
    .end local v6    # "nc":Landroid/app/NotificationChannel;
    .end local v7    # "conversation":Landroid/service/notification/ConversationChannelWrapper;
    .end local v8    # "parent":Landroid/app/NotificationChannel;
    .end local v9    # "blockedByGroup":Z
    .end local v10    # "group":Landroid/app/NotificationChannelGroup;
    :catchall_a7
    move-exception v1

    goto :goto_b5

    .line 1696
    .restart local v1    # "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    .restart local v3    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v4    # "N":I
    .restart local v5    # "i":I
    .restart local v6    # "nc":Landroid/app/NotificationChannel;
    .restart local v7    # "conversation":Landroid/service/notification/ConversationChannelWrapper;
    .restart local v8    # "parent":Landroid/app/NotificationChannel;
    .restart local v9    # "blockedByGroup":Z
    :cond_a9
    :goto_a9
    if-nez v9, :cond_ae

    .line 1697
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1671
    .end local v6    # "nc":Landroid/app/NotificationChannel;
    .end local v7    # "conversation":Landroid/service/notification/ConversationChannelWrapper;
    .end local v8    # "parent":Landroid/app/NotificationChannel;
    .end local v9    # "blockedByGroup":Z
    :cond_ae
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    .line 1702
    .end local v3    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "N":I
    .end local v5    # "i":I
    :cond_b1
    goto/16 :goto_12

    .line 1704
    :cond_b3
    monitor-exit v0

    return-object v1

    .line 1705
    .end local v1    # "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    :goto_b5
    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_3 .. :try_end_b6} :catchall_a7

    throw v1
.end method

.method public getConversations(Ljava/lang/String;I)Ljava/util/ArrayList;
    .registers 13
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/ArrayList<",
            "Landroid/service/notification/ConversationChannelWrapper;",
            ">;"
        }
    .end annotation

    .line 1709
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1710
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1711
    :try_start_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1712
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v1, :cond_16

    .line 1713
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object v2

    .line 1746
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_13
    move-exception v1

    goto/16 :goto_96

    .line 1715
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_16
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1716
    .local v2, "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1717
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_22
    if-ge v4, v3, :cond_93

    .line 1718
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1719
    .local v5, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_90

    .line 1720
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-nez v6, :cond_90

    .line 1721
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDemoted()Z

    move-result v6

    if-nez v6, :cond_90

    .line 1722
    new-instance v6, Landroid/service/notification/ConversationChannelWrapper;

    invoke-direct {v6}, Landroid/service/notification/ConversationChannelWrapper;-><init>()V

    .line 1723
    .local v6, "conversation":Landroid/service/notification/ConversationChannelWrapper;
    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/service/notification/ConversationChannelWrapper;->setPkg(Ljava/lang/String;)V

    .line 1724
    iget v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {v6, v7}, Landroid/service/notification/ConversationChannelWrapper;->setUid(I)V

    .line 1725
    invoke-virtual {v6, v5}, Landroid/service/notification/ConversationChannelWrapper;->setNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1726
    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    .line 1727
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getParentChannelId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/NotificationChannel;

    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v7

    .line 1726
    invoke-virtual {v6, v7}, Landroid/service/notification/ConversationChannelWrapper;->setParentChannelLabel(Ljava/lang/CharSequence;)V

    .line 1728
    const/4 v7, 0x0

    .line 1729
    .local v7, "blockedByGroup":Z
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_8b

    .line 1730
    iget-object v8, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/NotificationChannelGroup;

    .line 1731
    .local v8, "group":Landroid/app/NotificationChannelGroup;
    if-eqz v8, :cond_8b

    .line 1732
    invoke-virtual {v8}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v9

    if-eqz v9, :cond_84

    .line 1733
    const/4 v7, 0x1

    goto :goto_8b

    .line 1735
    :cond_84
    invoke-virtual {v8}, Landroid/app/NotificationChannelGroup;->getName()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/service/notification/ConversationChannelWrapper;->setGroupLabel(Ljava/lang/CharSequence;)V

    .line 1739
    .end local v8    # "group":Landroid/app/NotificationChannelGroup;
    :cond_8b
    :goto_8b
    if-nez v7, :cond_90

    .line 1740
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1717
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    .end local v6    # "conversation":Landroid/service/notification/ConversationChannelWrapper;
    .end local v7    # "blockedByGroup":Z
    :cond_90
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_93
    nop

    .line 1745
    .end local v4    # "i":I
    monitor-exit v0

    return-object v2

    .line 1746
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "conversations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ConversationChannelWrapper;>;"
    .end local v3    # "N":I
    :goto_96
    monitor-exit v0
    :try_end_97
    .catchall {:try_start_6 .. :try_end_97} :catchall_13

    throw v1
.end method

.method public getDeletedChannelCount(Ljava/lang/String;I)I
    .registers 10
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 1842
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1843
    const/4 v0, 0x0

    .line 1844
    .local v0, "deletedCount":I
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1845
    :try_start_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 1846
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_11

    .line 1847
    monitor-exit v1

    return v0

    .line 1857
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v2

    goto :goto_30

    .line 1849
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1850
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_18
    if-ge v4, v3, :cond_2d

    .line 1851
    iget-object v5, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1852
    .local v5, "nc":Landroid/app/NotificationChannel;
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-eqz v6, :cond_2a

    .line 1853
    add-int/lit8 v0, v0, 0x1

    .line 1850
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_2d
    nop

    .line 1856
    .end local v4    # "i":I
    monitor-exit v1

    return v0

    .line 1857
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "N":I
    :goto_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_f

    throw v2
.end method

.method getFsiState(Ljava/lang/String;IZ)I
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "requestedFSIPermission"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2246
    if-nez p3, :cond_4

    .line 2247
    const/4 v0, 0x0

    return v0

    .line 2249
    :cond_4
    new-instance v0, Landroid/content/AttributionSource$Builder;

    invoke-direct {v0, p2}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 2250
    invoke-virtual {v0, p1}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v0

    .line 2252
    .local v0, "attributionSource":Landroid/content/AttributionSource;
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v2, "android.permission.USE_FULL_SCREEN_INTENT"

    invoke-virtual {v1, v2, v0}, Landroid/permission/PermissionManager;->checkPermissionForPreflight(Ljava/lang/String;Landroid/content/AttributionSource;)I

    move-result v1

    .line 2255
    .local v1, "result":I
    if-nez v1, :cond_1d

    .line 2256
    const/4 v2, 0x1

    return v2

    .line 2258
    :cond_1d
    const/4 v2, 0x2

    return v2
.end method

.method public getGroupForChannel(Ljava/lang/String;ILjava/lang/String;)Landroid/app/NotificationChannelGroup;
    .registers 9
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channelId"    # Ljava/lang/String;

    .line 1647
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1648
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1649
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_31

    .line 1650
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationChannel;

    .line 1651
    .local v2, "nc":Landroid/app/NotificationChannel;
    if-eqz v2, :cond_31

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v3

    if-nez v3, :cond_31

    .line 1652
    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_31

    .line 1653
    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannelGroup;

    .line 1654
    .local v3, "group":Landroid/app/NotificationChannelGroup;
    if-eqz v3, :cond_31

    .line 1655
    monitor-exit v0

    return-object v3

    .line 1660
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "nc":Landroid/app/NotificationChannel;
    .end local v3    # "group":Landroid/app/NotificationChannelGroup;
    :catchall_2f
    move-exception v1

    goto :goto_34

    :cond_31
    monitor-exit v0

    .line 1661
    const/4 v0, 0x0

    return-object v0

    .line 1660
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_2f

    throw v1
.end method

.method public getNotificationChannel(Ljava/lang/String;ILjava/lang/String;Z)Landroid/app/NotificationChannel;
    .registers 13
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "includeDeleted"    # Z

    .line 1343
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1344
    const/4 v0, -0x1

    if-ne p2, v0, :cond_8

    .line 1345
    const/4 v0, 0x0

    return-object v0

    .line 1347
    :cond_8
    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v7, p4

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/notification/PreferencesHelper;->getConversationNotificationChannel(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)Landroid/app/NotificationChannel;

    move-result-object v0

    return-object v0
.end method

.method public getNotificationChannelGroup(Ljava/lang/String;Ljava/lang/String;I)Landroid/app/NotificationChannelGroup;
    .registers 7
    .param p1, "groupId"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "uid"    # I

    .line 1542
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1543
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1544
    :try_start_6
    invoke-direct {p0, p2, p3}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1545
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v1, :cond_11

    .line 1546
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 1549
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_1b

    .line 1548
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationChannelGroup;

    monitor-exit v0

    return-object v2

    .line 1549
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_6 .. :try_end_1c} :catchall_f

    throw v1
.end method

.method public getNotificationChannelGroupWithChannels(Ljava/lang/String;ILjava/lang/String;Z)Landroid/app/NotificationChannelGroup;
    .registers 12
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "groupId"    # Ljava/lang/String;
    .param p4, "includeDeleted"    # Z

    .line 1519
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1520
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1521
    :try_start_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1522
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_16

    if-eqz p3, :cond_16

    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    :cond_16
    goto :goto_5a

    .line 1525
    :cond_17
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationChannelGroup;

    invoke-virtual {v2}, Landroid/app/NotificationChannelGroup;->clone()Landroid/app/NotificationChannelGroup;

    move-result-object v2

    .line 1526
    .local v2, "group":Landroid/app/NotificationChannelGroup;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v3}, Landroid/app/NotificationChannelGroup;->setChannels(Ljava/util/List;)V

    .line 1527
    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1528
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_32
    if-ge v4, v3, :cond_57

    .line 1529
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1530
    .local v5, "nc":Landroid/app/NotificationChannel;
    if-nez p4, :cond_44

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-nez v6, :cond_54

    :cond_44
    goto :goto_47

    .line 1537
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "group":Landroid/app/NotificationChannelGroup;
    .end local v3    # "N":I
    .end local v4    # "i":I
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    :catchall_45
    move-exception v1

    goto :goto_5d

    .line 1531
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "group":Landroid/app/NotificationChannelGroup;
    .restart local v3    # "N":I
    .restart local v4    # "i":I
    .restart local v5    # "nc":Landroid/app/NotificationChannel;
    :goto_47
    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_54

    .line 1532
    invoke-virtual {v2, v5}, Landroid/app/NotificationChannelGroup;->addChannel(Landroid/app/NotificationChannel;)V

    .line 1528
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    :cond_54
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_57
    nop

    .line 1536
    .end local v4    # "i":I
    monitor-exit v0

    return-object v2

    .line 1523
    .end local v2    # "group":Landroid/app/NotificationChannelGroup;
    .end local v3    # "N":I
    :goto_5a
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 1537
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_5d
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_6 .. :try_end_5e} :catchall_45

    throw v1
.end method

.method public getNotificationChannelGroups(Ljava/lang/String;IZZZZLjava/util/Set;)Landroid/content/pm/ParceledListSlice;
    .registers 22
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "includeDeleted"    # Z
    .param p4, "includeNonGrouped"    # Z
    .param p5, "includeEmpty"    # Z
    .param p6, "includeBlocked"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IZZZZ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/app/NotificationChannelGroup;",
            ">;"
        }
    .end annotation

    .line 1555
    .local p7, "activeChannelFilter":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p7

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1556
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v2, v0

    .line 1557
    .local v2, "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/app/NotificationChannelGroup;>;"
    move-object v3, p0

    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1558
    :try_start_f
    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v0

    .line 1559
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v0, :cond_1e

    .line 1560
    invoke-static {}, Landroid/content/pm/ParceledListSlice;->emptyList()Landroid/content/pm/ParceledListSlice;

    move-result-object v5

    monitor-exit v4

    return-object v5

    .line 1597
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_1b
    move-exception v0

    goto/16 :goto_ec

    .line 1562
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_1e
    new-instance v5, Landroid/app/NotificationChannelGroup;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6}, Landroid/app/NotificationChannelGroup;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 1563
    .local v5, "nonGrouped":Landroid/app/NotificationChannelGroup;
    iget-object v7, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v7

    .line 1564
    .local v7, "N":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2b
    if-ge v8, v7, :cond_a2

    .line 1565
    iget-object v9, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v9, v8}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/NotificationChannel;

    .line 1566
    .local v9, "nc":Landroid/app/NotificationChannel;
    if-nez p3, :cond_3d

    invoke-virtual {v9}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v10

    if-nez v10, :cond_54

    :cond_3d
    nop

    nop

    if-eqz v1, :cond_56

    if-eqz p6, :cond_49

    .line 1568
    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v10

    if-eqz v10, :cond_56

    .line 1569
    :cond_49
    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_54

    goto :goto_56

    :cond_54
    const/4 v10, 0x0

    goto :goto_57

    :cond_56
    :goto_56
    const/4 v10, 0x1

    :goto_57
    nop

    .line 1570
    .local v10, "includeChannel":Z
    if-eqz v10, :cond_9f

    .line 1571
    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_9c

    .line 1572
    iget-object v11, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_9f

    .line 1573
    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/app/NotificationChannelGroup;

    .line 1574
    .local v11, "ncg":Landroid/app/NotificationChannelGroup;
    if-nez v11, :cond_98

    .line 1575
    iget-object v12, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/app/NotificationChannelGroup;

    invoke-virtual {v12}, Landroid/app/NotificationChannelGroup;->clone()Landroid/app/NotificationChannelGroup;

    move-result-object v12

    move-object v11, v12

    .line 1576
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v11, v12}, Landroid/app/NotificationChannelGroup;->setChannels(Ljava/util/List;)V

    .line 1577
    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getGroup()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1579
    :cond_98
    invoke-virtual {v11, v9}, Landroid/app/NotificationChannelGroup;->addChannel(Landroid/app/NotificationChannel;)V

    .line 1580
    .end local v11    # "ncg":Landroid/app/NotificationChannelGroup;
    goto :goto_9f

    .line 1582
    :cond_9c
    invoke-virtual {v5, v9}, Landroid/app/NotificationChannelGroup;->addChannel(Landroid/app/NotificationChannel;)V

    .line 1564
    .end local v9    # "nc":Landroid/app/NotificationChannel;
    .end local v10    # "includeChannel":Z
    :cond_9f
    :goto_9f
    add-int/lit8 v8, v8, 0x1

    goto :goto_2b

    :cond_a2
    nop

    .line 1586
    .end local v8    # "i":I
    if-eqz p4, :cond_b2

    invoke-virtual {v5}, Landroid/app/NotificationChannelGroup;->getChannels()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_b2

    .line 1587
    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1589
    :cond_b2
    if-eqz p5, :cond_dc

    .line 1590
    iget-object v6, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_be
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_dc

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/NotificationChannelGroup;

    .line 1591
    .local v8, "group":Landroid/app/NotificationChannelGroup;
    invoke-virtual {v8}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_db

    .line 1592
    invoke-virtual {v8}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1594
    .end local v8    # "group":Landroid/app/NotificationChannelGroup;
    :cond_db
    goto :goto_be

    .line 1596
    :cond_dc
    new-instance v6, Landroid/content/pm/ParceledListSlice;

    new-instance v8, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v6, v8}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    monitor-exit v4

    return-object v6

    .line 1597
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v5    # "nonGrouped":Landroid/app/NotificationChannelGroup;
    .end local v7    # "N":I
    :goto_ec
    monitor-exit v4
    :try_end_ed
    .catchall {:try_start_f .. :try_end_ed} :catchall_1b

    throw v0
.end method

.method public getNotificationChannelGroups(Ljava/lang/String;I)Ljava/util/Collection;
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Collection<",
            "Landroid/app/NotificationChannelGroup;",
            ">;"
        }
    .end annotation

    .line 1635
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1636
    .local v0, "groups":Ljava/util/List;, "Ljava/util/List<Landroid/app/NotificationChannelGroup;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1637
    :try_start_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 1638
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_12

    .line 1639
    monitor-exit v1

    return-object v0

    .line 1642
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_10
    move-exception v2

    goto :goto_1e

    .line 1641
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_12
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1642
    nop

    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v1

    .line 1643
    return-object v0

    .line 1642
    :goto_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_10

    throw v2
.end method

.method public getNotificationChannels(Ljava/lang/String;IZ)Landroid/content/pm/ParceledListSlice;
    .registers 11
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "includeDeleted"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IZ)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/app/NotificationChannel;",
            ">;"
        }
    .end annotation

    .line 1783
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1784
    const/4 v0, -0x1

    if-ne p2, v0, :cond_b

    .line 1785
    invoke-static {}, Landroid/content/pm/ParceledListSlice;->emptyList()Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    return-object v0

    .line 1787
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1788
    .local v0, "channels":Ljava/util/List;, "Ljava/util/List<Landroid/app/NotificationChannel;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1789
    :try_start_13
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 1790
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_21

    .line 1791
    invoke-static {}, Landroid/content/pm/ParceledListSlice;->emptyList()Landroid/content/pm/ParceledListSlice;

    move-result-object v3

    monitor-exit v1

    return-object v3

    .line 1801
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_1f
    move-exception v2

    goto :goto_48

    .line 1793
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_21
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1794
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_28
    if-ge v4, v3, :cond_40

    .line 1795
    iget-object v5, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1796
    .local v5, "nc":Landroid/app/NotificationChannel;
    if-nez p3, :cond_3a

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v6

    if-nez v6, :cond_3d

    .line 1797
    :cond_3a
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1794
    .end local v5    # "nc":Landroid/app/NotificationChannel;
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    :cond_40
    nop

    .line 1800
    .end local v4    # "i":I
    new-instance v4, Landroid/content/pm/ParceledListSlice;

    invoke-direct {v4, v0}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    monitor-exit v1

    return-object v4

    .line 1801
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "N":I
    :goto_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_13 .. :try_end_49} :catchall_1f

    throw v2
.end method

.method public getNotificationChannelsBypassingDnd(Ljava/lang/String;I)Landroid/content/pm/ParceledListSlice;
    .registers 9
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/app/NotificationChannel;",
            ">;"
        }
    .end annotation

    .line 1809
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1810
    .local v0, "channels":Ljava/util/List;, "Ljava/util/List<Landroid/app/NotificationChannel;>;"
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1811
    :try_start_8
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    .line 1812
    invoke-static {p1, p2}, Lcom/android/server/notification/PreferencesHelper;->packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 1811
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 1813
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v2, :cond_3f

    .line 1814
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_20
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationChannel;

    .line 1815
    .local v4, "channel":Landroid/app/NotificationChannel;
    invoke-direct {p0, v2, v4}, Lcom/android/server/notification/PreferencesHelper;->channelIsLiveLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Landroid/app/NotificationChannel;)Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-virtual {v4}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v5

    if-eqz v5, :cond_3e

    .line 1816
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 1820
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v4    # "channel":Landroid/app/NotificationChannel;
    :catchall_3c
    move-exception v2

    goto :goto_46

    .line 1818
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_3e
    :goto_3e
    goto :goto_20

    .line 1820
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_8 .. :try_end_40} :catchall_3c

    .line 1821
    new-instance v1, Landroid/content/pm/ParceledListSlice;

    invoke-direct {v1, v0}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    return-object v1

    .line 1820
    :goto_46
    :try_start_46
    monitor-exit v1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_3c

    throw v2
.end method

.method public getNotificationDelegate(Ljava/lang/String;I)Ljava/lang/String;
    .registers 7
    .param p1, "sourcePkg"    # Ljava/lang/String;
    .param p2, "sourceUid"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1992
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1993
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1995
    .local v1, "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v2, 0x0

    if-eqz v1, :cond_e

    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    if-nez v3, :cond_f

    :cond_e
    goto :goto_1f

    .line 1998
    :cond_f
    iget-object v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget-boolean v3, v3, Lcom/android/server/notification/PreferencesHelper$Delegate;->mEnabled:Z

    if-nez v3, :cond_19

    .line 1999
    monitor-exit v0

    return-object v2

    .line 2002
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_17
    move-exception v1

    goto :goto_21

    .line 2001
    .restart local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_19
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget-object v2, v2, Lcom/android/server/notification/PreferencesHelper$Delegate;->mPkg:Ljava/lang/String;

    monitor-exit v0

    return-object v2

    .line 1996
    :goto_1f
    monitor-exit v0

    return-object v2

    .line 2002
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_17

    throw v1
.end method

.method public getPackageBans()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2548
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2549
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 2550
    .local v1, "N":I
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 2551
    .local v2, "packageBans":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/lang/String;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    if-ge v3, v1, :cond_2e

    .line 2552
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2553
    .local v4, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v5, v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    if-nez v5, :cond_2b

    .line 2554
    iget v5, v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    .line 2559
    .end local v1    # "N":I
    .end local v2    # "packageBans":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v3    # "i":I
    .end local v4    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_29
    move-exception v1

    goto :goto_31

    .line 2551
    .restart local v1    # "N":I
    .restart local v2    # "packageBans":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/lang/String;>;"
    .restart local v3    # "i":I
    :cond_2b
    :goto_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2e
    nop

    .line 2558
    .end local v3    # "i":I
    monitor-exit v0

    return-object v2

    .line 2559
    .end local v1    # "N":I
    .end local v2    # "packageBans":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/lang/String;>;"
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_29

    throw v1
.end method

.method getPackagePriority(Ljava/lang/String;I)I
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 936
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 937
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 938
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_e

    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    goto :goto_f

    .line 939
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 938
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_e
    const/4 v2, 0x0

    :goto_f
    monitor-exit v0

    return v2

    .line 939
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method getPackageVisibility(Ljava/lang/String;I)I
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 943
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 944
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 945
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_e

    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    goto :goto_10

    .line 946
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_c
    move-exception v1

    goto :goto_12

    .line 945
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_e
    const/16 v2, -0x3e8

    :goto_10
    monitor-exit v0

    return v2

    .line 946
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_c

    throw v1
.end method

.method protected getPermissionBasedPackageBans(Landroid/util/ArrayMap;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2566
    .local p1, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 2567
    .local v0, "packageBans":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz p1, :cond_38

    .line 2568
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 2569
    .local v2, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_37

    .line 2570
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2572
    .end local v2    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_37
    goto :goto_f

    .line 2574
    :cond_38
    return-object v0
.end method

.method hasSentInvalidMsg(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 869
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 870
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 871
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_11

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    .line 872
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_14

    .line 871
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    const/4 v2, 0x0

    :goto_12
    monitor-exit v0

    return v2

    .line 872
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_f

    throw v1
.end method

.method hasSentValidBubble(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 902
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 903
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 904
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_11

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidBubble:Z

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    .line 905
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_14

    .line 904
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    const/4 v2, 0x0

    :goto_12
    monitor-exit v0

    return v2

    .line 905
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_f

    throw v1
.end method

.method hasSentValidMsg(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 877
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 878
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 879
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_11

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    .line 880
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_14

    .line 879
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    const/4 v2, 0x0

    :goto_12
    monitor-exit v0

    return v2

    .line 880
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_f

    throw v1
.end method

.method public hasUserDemotedInvalidMsgApp(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 834
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 835
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 836
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_17

    invoke-virtual {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->isInInvalidMsgState(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userDemotedMsgApp:Z

    if-eqz v2, :cond_17

    const/4 v2, 0x1

    goto :goto_18

    .line 837
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_15
    move-exception v1

    goto :goto_1a

    .line 836
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_17
    const/4 v2, 0x0

    :goto_18
    monitor-exit v0

    return v2

    .line 837
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_15

    throw v1
.end method

.method public isDelegateAllowed(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 8
    .param p1, "sourcePkg"    # Ljava/lang/String;
    .param p2, "sourceUid"    # I
    .param p3, "potentialDelegatePkg"    # Ljava/lang/String;
    .param p4, "potentialDelegateUid"    # I

    .line 2034
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2035
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 2037
    .local v1, "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_13

    invoke-virtual {v1, p3, p4}, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->isValidDelegate(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_14

    .line 2039
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_11
    move-exception v1

    goto :goto_16

    .line 2037
    .restart local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_13
    const/4 v2, 0x0

    :goto_14
    monitor-exit v0

    return v2

    .line 2039
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_11

    throw v1
.end method

.method isFsiPermissionUserSet(Ljava/lang/String;III)Z
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "fsiState"    # I
    .param p4, "currentPermissionFlags"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2267
    const/4 v0, 0x0

    if-nez p3, :cond_4

    .line 2268
    return v0

    .line 2270
    :cond_4
    and-int/lit8 v1, p4, 0x1

    if-eqz v1, :cond_9

    const/4 v0, 0x1

    :cond_9
    return v0
.end method

.method public isGroupBlocked(Ljava/lang/String;ILjava/lang/String;)Z
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "groupId"    # Ljava/lang/String;

    .line 919
    const/4 v0, 0x0

    if-nez p3, :cond_4

    .line 920
    return v0

    .line 922
    :cond_4
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 923
    :try_start_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 924
    .local v2, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v2, :cond_11

    .line 925
    monitor-exit v1

    return v0

    .line 932
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v0

    goto :goto_23

    .line 927
    .restart local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v3, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannelGroup;

    .line 928
    .local v3, "group":Landroid/app/NotificationChannelGroup;
    if-nez v3, :cond_1d

    .line 929
    monitor-exit v1

    return v0

    .line 931
    :cond_1d
    invoke-virtual {v3}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v0

    monitor-exit v1

    return v0

    .line 932
    .end local v2    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "group":Landroid/app/NotificationChannelGroup;
    :goto_23
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_f

    throw v0
.end method

.method isImportanceLocked(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 909
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 910
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 911
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 912
    iget-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    if-nez v3, :cond_12

    iget-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    if-eqz v3, :cond_18

    :cond_12
    goto :goto_15

    .line 914
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_13
    move-exception v1

    goto :goto_1a

    .line 912
    .restart local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_15
    const/4 v2, 0x1

    goto :goto_18

    .line 913
    :cond_17
    nop

    :cond_18
    :goto_18
    monitor-exit v0

    .line 911
    return v2

    .line 914
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_13

    throw v1
.end method

.method public isInInvalidMsgState(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 827
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 828
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 829
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_15

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    if-eqz v2, :cond_15

    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    if-nez v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    .line 830
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_13
    move-exception v1

    goto :goto_18

    .line 829
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_15
    const/4 v2, 0x0

    :goto_16
    monitor-exit v0

    return v2

    .line 830
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_13

    throw v1
.end method

.method public isMediaNotificationFilteringEnabled()Z
    .registers 2

    .line 2798
    iget-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mIsMediaNotificationFilteringEnabled:Z

    return v0
.end method

.method public migrateNotificationPermissions(Ljava/util/List;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 2938
    .local p1, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/UserInfo;

    .line 2939
    .local v1, "user":Landroid/content/pm/UserInfo;
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 2940
    const-wide/32 v3, 0x20000

    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v3

    .line 2941
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    .line 2939
    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(Landroid/content/pm/PackageManager$PackageInfoFlags;I)Ljava/util/List;

    move-result-object v2

    .line 2942
    .local v2, "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_29
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_8a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 2943
    .local v4, "pi":Landroid/content/pm/PackageInfo;
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 2944
    :try_start_39
    iget-object v6, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v7, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-direct {p0, v6, v7}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v6

    .line 2946
    .local v6, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-boolean v7, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->migrateToPm:Z

    if-eqz v7, :cond_86

    iget v7, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I
    :try_end_49
    .catchall {:try_start_39 .. :try_end_49} :catchall_6a

    const/4 v8, -0x1

    if-eq v7, v8, :cond_86

    .line 2948
    :try_start_4c
    new-instance v7, Lcom/android/server/notification/PermissionHelper$PackagePermission;

    iget-object v8, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v9, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2949
    invoke-static {v9}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v9

    iget v10, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    if-eqz v10, :cond_5c

    const/4 v10, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v10, 0x0

    .line 2951
    :goto_5d
    invoke-direct {p0, v6}, Lcom/android/server/notification/PreferencesHelper;->hasUserConfiguredSettings(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/android/server/notification/PermissionHelper$PackagePermission;-><init>(Ljava/lang/String;IZZ)V

    .line 2952
    .local v7, "pkgPerm":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    iget-object v8, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    invoke-virtual {v8, v7}, Lcom/android/server/notification/PermissionHelper;->setNotificationPermission(Lcom/android/server/notification/PermissionHelper$PackagePermission;)V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_69} :catch_6c
    .catchall {:try_start_4c .. :try_end_69} :catchall_6a

    .line 2955
    .end local v7    # "pkgPerm":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    goto :goto_86

    .line 2957
    .end local v6    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_6a
    move-exception v0

    goto :goto_88

    .line 2953
    .restart local v6    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catch_6c
    move-exception v7

    nop

    .line 2954
    .local v7, "e":Ljava/lang/Exception;
    :try_start_6e
    const-string v8, "NotificationPrefHelper"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "could not migrate setting for "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v6, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2957
    .end local v6    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_86
    :goto_86
    monitor-exit v5

    .line 2958
    .end local v4    # "pi":Landroid/content/pm/PackageInfo;
    goto :goto_29

    .line 2957
    .restart local v4    # "pi":Landroid/content/pm/PackageInfo;
    :goto_88
    monitor-exit v5
    :try_end_89
    .catchall {:try_start_6e .. :try_end_89} :catchall_6a

    throw v0

    .line 2959
    .end local v1    # "user":Landroid/content/pm/UserInfo;
    .end local v2    # "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    .end local v4    # "pi":Landroid/content/pm/PackageInfo;
    :cond_8a
    goto/16 :goto_4

    .line 2960
    :cond_8c
    return-void
.end method

.method protected onLocaleChanged(Landroid/content/Context;I)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userId"    # I

    .line 2635
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2636
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 2637
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_46

    .line 2638
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2639
    .local v3, "PackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    if-ne v4, p2, :cond_43

    .line 2640
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    const-string/jumbo v5, "miscellaneous"

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 2642
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    const-string/jumbo v5, "miscellaneous"

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationChannel;

    .line 2644
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x1040330

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2643
    invoke-virtual {v4, v5}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    goto :goto_43

    .line 2649
    .end local v1    # "N":I
    .end local v2    # "i":I
    .end local v3    # "PackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_41
    move-exception v1

    goto :goto_49

    .line 2637
    .restart local v1    # "N":I
    .restart local v2    # "i":I
    :cond_43
    :goto_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_46
    nop

    .line 2649
    .end local v1    # "N":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 2650
    return-void

    .line 2649
    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_41

    throw v1
.end method

.method public onPackagesChanged(ZI[Ljava/lang/String;[I)Z
    .registers 24
    .param p1, "removingPackage"    # Z
    .param p2, "changeUserId"    # I
    .param p3, "pkgList"    # [Ljava/lang/String;
    .param p4, "uidList"    # [I

    .line 2654
    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    if-eqz v3, :cond_d

    array-length v0, v3

    if-nez v0, :cond_f

    :cond_d
    goto/16 :goto_166

    .line 2657
    :cond_f
    const/4 v0, 0x0

    .line 2658
    .local v0, "updated":Z
    if-eqz p1, :cond_41

    .line 2660
    array-length v5, v3

    array-length v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 2661
    .local v5, "size":I
    const/4 v6, 0x0

    move v7, v6

    move v6, v0

    .end local v0    # "updated":Z
    .local v6, "updated":Z
    .local v7, "i":I
    :goto_1b
    if-ge v7, v5, :cond_3e

    .line 2662
    aget-object v8, v3, v7

    .line 2663
    .local v8, "pkg":Ljava/lang/String;
    aget v9, v4, v7

    .line 2664
    .local v9, "uid":I
    iget-object v10, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v10

    .line 2665
    :try_start_24
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-static {v8, v9}, Lcom/android/server/notification/PreferencesHelper;->packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2666
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-static {v8, v2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2667
    monitor-exit v10

    .line 2668
    const/4 v6, 0x1

    .line 2661
    .end local v8    # "pkg":Ljava/lang/String;
    .end local v9    # "uid":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    .line 2667
    .restart local v8    # "pkg":Ljava/lang/String;
    .restart local v9    # "uid":I
    :catchall_3b
    move-exception v0

    monitor-exit v10
    :try_end_3d
    .catchall {:try_start_24 .. :try_end_3d} :catchall_3b

    throw v0

    .line 2661
    .end local v8    # "pkg":Ljava/lang/String;
    .end local v9    # "uid":I
    :cond_3e
    nop

    .line 2670
    .end local v5    # "size":I
    .end local v7    # "i":I
    goto/16 :goto_160

    .line 2671
    .end local v6    # "updated":Z
    .restart local v0    # "updated":Z
    :cond_41
    array-length v6, v3

    move v7, v0

    const/4 v8, 0x0

    .end local v0    # "updated":Z
    .local v7, "updated":Z
    :goto_44
    nop

    if-ge v8, v6, :cond_15f

    aget-object v9, v3, v8

    .line 2674
    .local v9, "pkg":Ljava/lang/String;
    :try_start_49
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v9, v2}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v0

    move v10, v0

    .line 2675
    .local v10, "uid":I
    const/4 v11, 0x0

    .line 2676
    .local v11, "p":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    iget-object v12, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_54} :catch_121

    .line 2677
    :try_start_54
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    .line 2678
    invoke-static {v9, v2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2679
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v0, :cond_111

    .line 2680
    iput v10, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2681
    iget-object v13, v1, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-static {v9, v2}, Lcom/android/server/notification/PreferencesHelper;->unrestoredPackageKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2682
    iget-object v13, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    iget-object v14, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v15, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v14, v15}, Lcom/android/server/notification/PreferencesHelper;->packagePreferencesKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2685
    iget-object v13, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v13}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_84
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_ef

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/app/NotificationChannel;

    .line 2686
    .local v14, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v14}, Landroid/app/NotificationChannel;->isSoundRestored()Z

    move-result v16

    if-nez v16, :cond_e6

    .line 2687
    invoke-virtual {v14}, Landroid/app/NotificationChannel;->getSound()Landroid/net/Uri;

    move-result-object v16

    move-object/from16 v17, v16

    .line 2688
    .local v17, "uri":Landroid/net/Uri;
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 2693
    invoke-virtual {v14}, Landroid/app/NotificationChannel;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v15

    .line 2689
    move-object/from16 v4, v17

    const/4 v3, 0x1

    .end local v17    # "uri":Landroid/net/Uri;
    .local v4, "uri":Landroid/net/Uri;
    invoke-virtual {v14, v5, v4, v3, v15}, Landroid/app/NotificationChannel;->restoreSoundUri(Landroid/content/Context;Landroid/net/Uri;ZI)Landroid/net/Uri;

    move-result-object v3

    .line 2694
    .local v3, "restoredUri":Landroid/net/Uri;
    sget-object v5, Landroid/provider/Settings$System;->DEFAULT_NOTIFICATION_URI:Landroid/net/Uri;

    invoke-virtual {v5, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_dc

    .line 2696
    const-string v5, "NotificationPrefHelper"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_bc
    .catchall {:try_start_54 .. :try_end_bc} :catchall_d8

    move/from16 v17, v6

    :try_start_be
    const-string v6, "Could not restore sound: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " for channel: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_de

    .line 2712
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v3    # "restoredUri":Landroid/net/Uri;
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v14    # "channel":Landroid/app/NotificationChannel;
    :catchall_d6
    move-exception v0

    goto :goto_11f

    :catchall_d8
    move-exception v0

    move/from16 v17, v6

    goto :goto_11f

    .line 2694
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v3    # "restoredUri":Landroid/net/Uri;
    .restart local v4    # "uri":Landroid/net/Uri;
    .restart local v14    # "channel":Landroid/app/NotificationChannel;
    :cond_dc
    move/from16 v17, v6

    .line 2700
    :goto_de
    invoke-virtual {v14}, Landroid/app/NotificationChannel;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v5

    invoke-virtual {v14, v3, v5}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    goto :goto_e8

    .line 2686
    .end local v3    # "restoredUri":Landroid/net/Uri;
    .end local v4    # "uri":Landroid/net/Uri;
    :cond_e6
    move/from16 v17, v6

    .line 2702
    .end local v14    # "channel":Landroid/app/NotificationChannel;
    :goto_e8
    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v6, v17

    goto :goto_84

    .line 2704
    :cond_ef
    move/from16 v17, v6

    const/4 v3, 0x1

    iget-boolean v4, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->migrateToPm:Z

    if-eqz v4, :cond_10f

    .line 2705
    new-instance v4, Lcom/android/server/notification/PermissionHelper$PackagePermission;

    iget-object v5, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v6, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2706
    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v6

    iget v13, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    if-eqz v13, :cond_106

    move v15, v3

    goto :goto_107

    :cond_106
    const/4 v15, 0x0

    .line 2708
    :goto_107
    invoke-direct {v1, v0}, Lcom/android/server/notification/PreferencesHelper;->hasUserConfiguredSettings(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v3

    invoke-direct {v4, v5, v6, v15, v3}, Lcom/android/server/notification/PermissionHelper$PackagePermission;-><init>(Ljava/lang/String;IZZ)V

    move-object v11, v4

    .line 2710
    :cond_10f
    const/4 v7, 0x1

    goto :goto_113

    .line 2679
    :cond_111
    move/from16 v17, v6

    .line 2712
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_113
    monitor-exit v12
    :try_end_114
    .catchall {:try_start_be .. :try_end_114} :catchall_d6

    .line 2713
    if-eqz v11, :cond_11e

    .line 2714
    :try_start_116
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    invoke-virtual {v0, v11}, Lcom/android/server/notification/PermissionHelper;->setNotificationPermission(Lcom/android/server/notification/PermissionHelper$PackagePermission;)V
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_116 .. :try_end_11b} :catch_11c

    goto :goto_11e

    .line 2716
    .end local v10    # "uid":I
    .end local v11    # "p":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    :catch_11c
    move-exception v0

    goto :goto_124

    .line 2718
    :cond_11e
    :goto_11e
    goto :goto_13b

    .line 2712
    .restart local v10    # "uid":I
    .restart local v11    # "p":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    :goto_11f
    :try_start_11f
    monitor-exit v12
    :try_end_120
    .catchall {:try_start_11f .. :try_end_120} :catchall_d6

    .end local v7    # "updated":Z
    .end local v9    # "pkg":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "removingPackage":Z
    .end local p2    # "changeUserId":I
    .end local p3    # "pkgList":[Ljava/lang/String;
    .end local p4    # "uidList":[I
    :try_start_120
    throw v0
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_121} :catch_11c

    .line 2716
    .end local v10    # "uid":I
    .end local v11    # "p":Lcom/android/server/notification/PermissionHelper$PackagePermission;
    .restart local v7    # "updated":Z
    .restart local v9    # "pkg":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "removingPackage":Z
    .restart local p2    # "changeUserId":I
    .restart local p3    # "pkgList":[Ljava/lang/String;
    .restart local p4    # "uidList":[I
    :catch_121
    move-exception v0

    move/from16 v17, v6

    :goto_124
    nop

    .line 2717
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "NotificationPrefHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "could not restore "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2721
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_13b
    :try_start_13b
    iget-object v0, v1, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 2722
    invoke-virtual {v0, v9, v2}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v0

    .line 2721
    invoke-direct {v1, v9, v0}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v0

    .line 2723
    .local v0, "fullPackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v0, :cond_154

    .line 2724
    invoke-direct {v1, v0}, Lcom/android/server/notification/PreferencesHelper;->createDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v3

    or-int/2addr v7, v3

    .line 2725
    invoke-direct {v1, v0}, Lcom/android/server/notification/PreferencesHelper;->deleteDefaultChannelIfNeededLocked(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;)Z

    move-result v3
    :try_end_150
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13b .. :try_end_150} :catch_152

    or-int/2addr v7, v3

    goto :goto_154

    .line 2727
    .end local v0    # "fullPackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catch_152
    move-exception v0

    goto :goto_155

    .line 2728
    :cond_154
    :goto_154
    nop

    .line 2671
    .end local v9    # "pkg":Ljava/lang/String;
    :goto_155
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v6, v17

    goto/16 :goto_44

    :cond_15f
    move v6, v7

    .line 2732
    .end local v7    # "updated":Z
    .restart local v6    # "updated":Z
    :goto_160
    if-eqz v6, :cond_165

    .line 2733
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2735
    :cond_165
    return v6

    .line 2655
    .end local v6    # "updated":Z
    :goto_166
    const/4 v3, 0x0

    return v3
.end method

.method public onUserRemoved(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 2623
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2624
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 2625
    .local v1, "N":I
    add-int/lit8 v2, v1, -0x1

    .local v2, "i":I
    :goto_b
    if-ltz v2, :cond_28

    .line 2626
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2627
    .local v3, "PackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    if-ne v4, p1, :cond_25

    .line 2628
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    goto :goto_25

    .line 2631
    .end local v1    # "N":I
    .end local v2    # "i":I
    .end local v3    # "PackagePreferences":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_23
    move-exception v1

    goto :goto_2b

    .line 2625
    .restart local v1    # "N":I
    .restart local v2    # "i":I
    :cond_25
    :goto_25
    add-int/lit8 v2, v2, -0x1

    goto :goto_b

    :cond_28
    nop

    .line 2631
    .end local v1    # "N":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 2632
    return-void

    .line 2631
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_23

    throw v1
.end method

.method public onlyHasDefaultChannel(Ljava/lang/String;I)Z
    .registers 8
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 1831
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1832
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1833
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1f

    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    const-string/jumbo v4, "miscellaneous"

    .line 1834
    invoke-virtual {v2, v4}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 1835
    monitor-exit v0

    return v3

    .line 1838
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_1d
    move-exception v1

    goto :goto_22

    .line 1837
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_1f
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 1838
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1d

    throw v1
.end method

.method public permanentlyDeleteNotificationChannel(Ljava/lang/String;ILjava/lang/String;)V
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "channelId"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1430
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1431
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1432
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1433
    :try_start_9
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1434
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v1, :cond_13

    .line 1435
    monitor-exit v0

    return-void

    .line 1438
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_11
    move-exception v1

    goto :goto_1b

    .line 1437
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_13
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1438
    nop

    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v0

    .line 1439
    return-void

    .line 1438
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_11

    throw v1
.end method

.method public permanentlyDeleteNotificationChannels(Ljava/lang/String;I)V
    .registers 9
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 1443
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1444
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1445
    :try_start_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1446
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-nez v1, :cond_10

    .line 1447
    monitor-exit v0

    return-void

    .line 1456
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_e
    move-exception v1

    goto :goto_37

    .line 1449
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_10
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 1450
    .local v2, "N":I
    move v3, v2

    .local v3, "i":I
    :goto_19
    if-ltz v3, :cond_34

    .line 1451
    iget-object v4, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1452
    .local v4, "key":Ljava/lang/String;
    const-string/jumbo v5, "miscellaneous"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_31

    .line 1453
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1450
    .end local v4    # "key":Ljava/lang/String;
    :cond_31
    add-int/lit8 v3, v3, -0x1

    goto :goto_19

    :cond_34
    nop

    .line 1456
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "N":I
    .end local v3    # "i":I
    monitor-exit v0

    .line 1457
    return-void

    .line 1456
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_6 .. :try_end_38} :catchall_e

    throw v1
.end method

.method public pullPackageChannelGroupPreferencesStats(Ljava/util/List;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)V"
        }
    .end annotation

    .line 2399
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2400
    const/4 v1, 0x0

    .line 2401
    .local v1, "totalGroupsPulled":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_5
    :try_start_5
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_5f

    .line 2402
    const/16 v3, 0x3e8

    if-le v1, v3, :cond_12

    .line 2403
    goto :goto_5f

    .line 2405
    :cond_12
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2406
    .local v4, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v5, v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationChannelGroup;

    .line 2407
    .local v6, "groupChannel":Landroid/app/NotificationChannelGroup;
    add-int/lit8 v1, v1, 0x1

    if-le v1, v3, :cond_35

    .line 2408
    goto :goto_5c

    .line 2410
    :cond_35
    iget v8, v4, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2413
    invoke-virtual {v6}, Landroid/app/NotificationChannelGroup;->getId()Ljava/lang/String;

    move-result-object v9

    .line 2414
    invoke-virtual {v6}, Landroid/app/NotificationChannelGroup;->getName()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    .line 2415
    invoke-virtual {v6}, Landroid/app/NotificationChannelGroup;->getDescription()Ljava/lang/String;

    move-result-object v11

    .line 2416
    invoke-virtual {v6}, Landroid/app/NotificationChannelGroup;->isBlocked()Z

    move-result v12

    .line 2418
    invoke-virtual {v6}, Landroid/app/NotificationChannelGroup;->getUserLockedFields()I

    move-result v13

    .line 2410
    const/16 v7, 0x2759

    invoke-static/range {v7 .. v13}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)Landroid/util/StatsEvent;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2419
    nop

    .end local v6    # "groupChannel":Landroid/app/NotificationChannelGroup;
    goto :goto_24

    .line 2421
    .end local v1    # "totalGroupsPulled":I
    .end local v2    # "i":I
    .end local v4    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_5a
    move-exception v1

    goto :goto_61

    .line 2401
    .restart local v1    # "totalGroupsPulled":I
    .restart local v2    # "i":I
    :cond_5c
    :goto_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 2421
    .end local v1    # "totalGroupsPulled":I
    .end local v2    # "i":I
    :cond_5f
    :goto_5f
    monitor-exit v0

    .line 2422
    return-void

    .line 2421
    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_5 .. :try_end_62} :catchall_5a

    throw v1
.end method

.method public pullPackageChannelPreferencesStats(Ljava/util/List;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)V"
        }
    .end annotation

    .line 2363
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2364
    const/4 v0, 0x0

    .line 2365
    .local v0, "totalChannelsPulled":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    :try_start_7
    iget-object v4, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v3, v4, :cond_86

    .line 2366
    const/16 v4, 0x7d0

    if-le v0, v4, :cond_17

    .line 2367
    move-object/from16 v9, p1

    goto/16 :goto_88

    .line 2369
    :cond_17
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2370
    .local v5, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v6, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v6}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_29
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_81

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/NotificationChannel;

    .line 2371
    .local v7, "channel":Landroid/app/NotificationChannel;
    add-int/lit8 v0, v0, 0x1

    if-le v0, v4, :cond_3c

    .line 2372
    move-object/from16 v9, p1

    goto :goto_83

    .line 2374
    :cond_3c
    iget v9, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2377
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v10

    .line 2378
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2379
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getDescription()Ljava/lang/String;

    move-result-object v12

    .line 2380
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v13

    .line 2382
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v14

    .line 2383
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v15

    .line 2385
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getConversationId()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_64

    const/4 v8, 0x1

    :goto_61
    move/from16 v16, v8

    goto :goto_66

    :cond_64
    const/4 v8, 0x0

    goto :goto_61

    .line 2386
    :goto_66
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->isDemoted()Z

    move-result v17

    .line 2388
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->isImportantConversation()Z

    move-result v18

    .line 2374
    const/16 v8, 0x2758

    invoke-static/range {v8 .. v18}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZZZ)Landroid/util/StatsEvent;

    move-result-object v8
    :try_end_74
    .catchall {:try_start_7 .. :try_end_74} :catchall_7d

    move-object/from16 v9, p1

    :try_start_76
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2389
    nop

    .end local v7    # "channel":Landroid/app/NotificationChannel;
    goto :goto_29

    .line 2391
    .end local v0    # "totalChannelsPulled":I
    .end local v3    # "i":I
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_7b
    move-exception v0

    goto :goto_8a

    :catchall_7d
    move-exception v0

    move-object/from16 v9, p1

    goto :goto_8a

    .line 2370
    .restart local v0    # "totalChannelsPulled":I
    .restart local v3    # "i":I
    .restart local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_81
    move-object/from16 v9, p1

    .line 2365
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_83
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_86
    move-object/from16 v9, p1

    .line 2391
    .end local v0    # "totalChannelsPulled":I
    .end local v3    # "i":I
    :goto_88
    monitor-exit v2

    .line 2392
    return-void

    .line 2391
    :goto_8a
    monitor-exit v2
    :try_end_8b
    .catchall {:try_start_76 .. :try_end_8b} :catchall_7b

    throw v0
.end method

.method public pullPackagePreferencesStats(Ljava/util/List;Landroid/util/ArrayMap;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;)V"
        }
    .end annotation

    .line 2278
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    .local p2, "pkgPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const/4 v0, 0x0

    .line 2279
    .local v0, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    if-eqz v3, :cond_f

    .line 2280
    invoke-virtual/range {p2 .. p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v4, v0

    goto :goto_10

    .line 2279
    :cond_f
    move-object v4, v0

    .line 2282
    .end local v0    # "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    .local v4, "pkgsWithPermissionsToHandle":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    :goto_10
    const/4 v0, 0x0

    .line 2283
    .local v0, "pulledEvents":I
    iget-object v5, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 2284
    const/4 v6, 0x0

    move/from16 v23, v6

    move v6, v0

    move/from16 v0, v23

    .local v0, "i":I
    .local v6, "pulledEvents":I
    :goto_1a
    :try_start_1a
    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v7
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_6d

    const/4 v8, 0x0

    const/4 v9, 0x3

    const/16 v10, 0x3e8

    if-ge v0, v7, :cond_c8

    .line 2285
    if-le v6, v10, :cond_2a

    .line 2286
    goto/16 :goto_c8

    .line 2288
    :cond_2a
    add-int/lit8 v6, v6, 0x1

    .line 2289
    :try_start_2c
    iget-object v7, v1, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2293
    .local v7, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v10, 0x0

    .line 2298
    .local v10, "importanceIsUserSet":Z
    const/16 v11, -0x3e8

    .line 2299
    .local v11, "importance":I
    new-instance v12, Landroid/util/Pair;

    iget v13, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v14, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-direct {v12, v13, v14}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_44
    .catchall {:try_start_2c .. :try_end_44} :catchall_c4

    .line 2300
    .local v12, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-eqz v3, :cond_70

    :try_start_46
    invoke-interface {v4, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_70

    .line 2301
    invoke-virtual {v3, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/Pair;

    .line 2302
    .local v13, "permissionPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    iget-object v14, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_5e

    .line 2303
    move v8, v9

    goto :goto_5f

    :cond_5e
    nop

    :goto_5f
    move v11, v8

    .line 2305
    iget-object v8, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    move v10, v8

    .line 2307
    invoke-interface {v4, v12}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_6c
    .catchall {:try_start_46 .. :try_end_6c} :catchall_6d

    goto :goto_70

    .line 2333
    .end local v0    # "i":I
    .end local v7    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v10    # "importanceIsUserSet":Z
    .end local v11    # "importance":I
    .end local v12    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v13    # "permissionPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    :catchall_6d
    move-exception v0

    goto/16 :goto_11c

    .line 2310
    .restart local v0    # "i":I
    .restart local v7    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v10    # "importanceIsUserSet":Z
    .restart local v11    # "importance":I
    .restart local v12    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    :cond_70
    :goto_70
    :try_start_70
    iget-object v8, v1, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    const-string v9, "android.permission.USE_FULL_SCREEN_INTENT"

    iget-object v13, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v14, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {v8, v9, v13, v14}, Lcom/android/server/notification/PermissionHelper;->hasRequestedPermission(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v8

    .line 2313
    .local v8, "requestedFSIPermission":Z
    iget-object v9, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v13, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-virtual {v1, v9, v13, v8}, Lcom/android/server/notification/PreferencesHelper;->getFsiState(Ljava/lang/String;IZ)I

    move-result v9

    .line 2315
    .local v9, "fsiState":I
    iget-object v13, v1, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    const-string v14, "android.permission.USE_FULL_SCREEN_INTENT"

    iget-object v15, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;
    :try_end_8a
    .catchall {:try_start_70 .. :try_end_8a} :catchall_c4

    move/from16 v22, v6

    .end local v6    # "pulledEvents":I
    .local v22, "pulledEvents":I
    :try_start_8c
    iget v6, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2317
    invoke-static {v6}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v6

    .line 2315
    invoke-virtual {v13, v14, v15, v6}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result v6

    .line 2319
    .local v6, "currentPermissionFlags":I
    iget-object v13, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    iget v14, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    .line 2320
    invoke-virtual {v1, v13, v14, v9, v6}, Lcom/android/server/notification/PreferencesHelper;->isFsiPermissionUserSet(Ljava/lang/String;III)Z

    move-result v21

    .line 2323
    .local v21, "fsiIsUserSet":Z
    iget v15, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    iget v13, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    iget v14, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    const/16 v16, 0x2757

    move/from16 v18, v14

    move/from16 v14, v16

    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v19, v10

    move/from16 v20, v9

    invoke-static/range {v14 .. v21}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIIIIZIZ)Landroid/util/StatsEvent;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b9
    .catchall {:try_start_8c .. :try_end_b9} :catchall_c0

    .line 2284
    nop

    .end local v6    # "currentPermissionFlags":I
    .end local v7    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v8    # "requestedFSIPermission":Z
    .end local v9    # "fsiState":I
    .end local v10    # "importanceIsUserSet":Z
    .end local v11    # "importance":I
    .end local v12    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v21    # "fsiIsUserSet":Z
    add-int/lit8 v0, v0, 0x1

    move/from16 v6, v22

    goto/16 :goto_1a

    .line 2333
    .end local v0    # "i":I
    :catchall_c0
    move-exception v0

    move/from16 v6, v22

    goto :goto_11c

    .end local v22    # "pulledEvents":I
    .local v6, "pulledEvents":I
    :catchall_c4
    move-exception v0

    move/from16 v22, v6

    .end local v6    # "pulledEvents":I
    .restart local v22    # "pulledEvents":I
    goto :goto_11c

    .end local v22    # "pulledEvents":I
    .restart local v6    # "pulledEvents":I
    :cond_c8
    :goto_c8
    :try_start_c8
    monitor-exit v5
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_6d

    .line 2336
    if-eqz v3, :cond_11b

    .line 2337
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_cf
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_11b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    .line 2338
    .local v5, "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    if-le v6, v10, :cond_df

    .line 2339
    goto :goto_11b

    .line 2341
    :cond_df
    add-int/lit8 v6, v6, 0x1

    .line 2344
    iget-object v7, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    .line 2346
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 2347
    invoke-virtual {v3, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_fb

    .line 2348
    move v13, v9

    goto :goto_fc

    :cond_fb
    move v13, v8

    .line 2351
    :goto_fc
    invoke-virtual {v3, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    .line 2344
    const/16 v11, 0x2757

    const/16 v14, -0x3e8

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v11 .. v18}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIIIIZIZ)Landroid/util/StatsEvent;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2354
    .end local v5    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    goto :goto_cf

    .line 2356
    :cond_11b
    :goto_11b
    return-void

    .line 2333
    :goto_11c
    :try_start_11c
    monitor-exit v5
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_6d

    throw v0
.end method

.method public readXml(Lcom/android/modules/utils/TypedXmlPullParser;ZI)V
    .registers 23
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p2, "forRestore"    # Z
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getEventType()I

    move-result v0

    .line 256
    .local v0, "type":I
    const/4 v10, 0x2

    if-eq v0, v10, :cond_c

    return-void

    .line 257
    :cond_c
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 258
    .local v1, "tag":Ljava/lang/String;
    const-string/jumbo v2, "ranking"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    return-void

    .line 260
    :cond_1a
    const-string/jumbo v2, "version"

    const/4 v3, -0x1

    const/4 v11, 0x0

    invoke-interface {v9, v11, v2, v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v12

    .line 261
    .local v12, "xmlVersion":I
    const/4 v13, 0x0

    const/4 v14, 0x1

    if-ne v12, v14, :cond_29

    move v6, v14

    goto :goto_2a

    :cond_29
    move v6, v13

    .line 262
    .local v6, "upgradeForBubbles":Z
    :goto_2a
    const/4 v15, 0x3

    if-ge v12, v15, :cond_2f

    move v7, v14

    goto :goto_30

    :cond_2f
    move v7, v13

    .line 263
    .local v7, "migrateToPermission":Z
    :goto_30
    iget-boolean v2, v8, Lcom/android/server/notification/PreferencesHelper;->mShowReviewPermissionsNotification:Z

    if-eqz v2, :cond_43

    const/4 v2, 0x4

    if-ge v12, v2, :cond_43

    .line 268
    iget-object v2, v8, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "review_permissions_notification_state"

    invoke-static {v2, v3, v13}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 272
    :cond_43
    iget-object v4, v8, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v4

    move-object v2, v1

    move v1, v0

    .line 273
    .end local v0    # "type":I
    .local v1, "type":I
    .local v2, "tag":Ljava/lang/String;
    :goto_48
    :try_start_48
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_f8

    move v3, v0

    .end local v1    # "type":I
    .local v3, "type":I
    if-eq v0, v14, :cond_ee

    .line 274
    :try_start_4f
    invoke-interface/range {p1 .. p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_e6

    move-object v2, v0

    .line 275
    if-ne v3, v15, :cond_6b

    :try_start_56
    const-string/jumbo v0, "ranking"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_5d
    .catchall {:try_start_56 .. :try_end_5d} :catchall_65

    if-eqz v0, :cond_6b

    .line 276
    move/from16 v17, v3

    move-object/from16 v18, v4

    goto/16 :goto_f2

    .line 294
    :catchall_65
    move-exception v0

    move v1, v3

    move-object/from16 v18, v4

    goto/16 :goto_fb

    .line 278
    :cond_6b
    if-ne v3, v10, :cond_d8

    .line 279
    :try_start_6d
    const-string/jumbo v0, "silent_status_icons"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_c7

    if-eqz v0, :cond_92

    .line 280
    if-eqz p2, :cond_82

    if-eqz p3, :cond_82

    .line 281
    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    goto/16 :goto_de

    .line 283
    :cond_82
    :try_start_82
    const-string/jumbo v0, "hide_gentle"

    invoke-interface {v9, v11, v0, v13}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v8, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z
    :try_end_8b
    .catchall {:try_start_82 .. :try_end_8b} :catchall_65

    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    goto :goto_de

    .line 285
    :cond_92
    :try_start_92
    const-string/jumbo v0, "package"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 286
    const-string/jumbo v0, "name"

    invoke-interface {v9, v11, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 287
    .local v5, "name":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_a6
    .catchall {:try_start_92 .. :try_end_a6} :catchall_c7

    if-nez v0, :cond_c0

    .line 288
    move-object/from16 v1, p0

    move-object/from16 v16, v2

    .end local v2    # "tag":Ljava/lang/String;
    .local v16, "tag":Ljava/lang/String;
    move-object/from16 v2, p1

    move/from16 v17, v3

    .end local v3    # "type":I
    .local v17, "type":I
    move/from16 v3, p2

    move-object/from16 v18, v4

    move/from16 v4, p3

    :try_start_b6
    invoke-direct/range {v1 .. v7}, Lcom/android/server/notification/PreferencesHelper;->restorePackage(Lcom/android/modules/utils/TypedXmlPullParser;ZILjava/lang/String;ZZ)V
    :try_end_b9
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_ba

    goto :goto_c6

    .line 294
    .end local v5    # "name":Ljava/lang/String;
    :catchall_ba
    move-exception v0

    move-object/from16 v2, v16

    move/from16 v1, v17

    goto :goto_fb

    .line 287
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "type":I
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v3    # "type":I
    .restart local v5    # "name":Ljava/lang/String;
    :cond_c0
    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    .line 291
    .end local v2    # "tag":Ljava/lang/String;
    .end local v3    # "type":I
    .end local v5    # "name":Ljava/lang/String;
    .restart local v16    # "tag":Ljava/lang/String;
    .restart local v17    # "type":I
    :goto_c6
    goto :goto_de

    .line 294
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "type":I
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v3    # "type":I
    :catchall_c7
    move-exception v0

    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v1, v17

    .end local v2    # "tag":Ljava/lang/String;
    .end local v3    # "type":I
    .restart local v16    # "tag":Ljava/lang/String;
    .restart local v17    # "type":I
    goto :goto_fb

    .line 285
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "type":I
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v3    # "type":I
    :cond_d1
    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    .end local v2    # "tag":Ljava/lang/String;
    .end local v3    # "type":I
    .restart local v16    # "tag":Ljava/lang/String;
    .restart local v17    # "type":I
    goto :goto_de

    .line 278
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "type":I
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v3    # "type":I
    :cond_d8
    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    .line 273
    :goto_de
    move-object/from16 v2, v16

    move/from16 v1, v17

    move-object/from16 v4, v18

    .end local v2    # "tag":Ljava/lang/String;
    .end local v3    # "type":I
    .restart local v16    # "tag":Ljava/lang/String;
    .restart local v17    # "type":I
    goto/16 :goto_48

    .line 294
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "type":I
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v3    # "type":I
    :catchall_e6
    move-exception v0

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v1, v17

    .end local v3    # "type":I
    .restart local v17    # "type":I
    goto :goto_fb

    .line 273
    .end local v17    # "type":I
    .restart local v3    # "type":I
    :cond_ee
    move/from16 v17, v3

    move-object/from16 v18, v4

    .line 294
    .end local v3    # "type":I
    .restart local v17    # "type":I
    :goto_f2
    :try_start_f2
    monitor-exit v18
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f4

    .line 295
    return-void

    .line 294
    :catchall_f4
    move-exception v0

    move/from16 v1, v17

    goto :goto_fb

    .end local v17    # "type":I
    .restart local v1    # "type":I
    :catchall_f8
    move-exception v0

    move-object/from16 v18, v4

    :goto_fb
    :try_start_fb
    monitor-exit v18
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_fd

    throw v0

    :catchall_fd
    move-exception v0

    goto :goto_fb
.end method

.method public revokeNotificationDelegate(Ljava/lang/String;I)V
    .registers 7
    .param p1, "sourcePkg"    # Ljava/lang/String;
    .param p2, "sourceUid"    # I

    .line 2020
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2021
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getPackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 2022
    .local v1, "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz v1, :cond_15

    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    if-eqz v2, :cond_15

    .line 2023
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/server/notification/PreferencesHelper$Delegate;->mEnabled:Z

    goto :goto_15

    .line 2025
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_13
    move-exception v1

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit v0

    .line 2026
    return-void

    .line 2025
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_13

    throw v1
.end method

.method public setAppImportanceLocked(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1976
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1977
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1978
    .local v1, "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_11

    .line 1979
    monitor-exit v0

    return-void

    .line 1984
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_f
    move-exception v1

    goto :goto_1c

    .line 1982
    .restart local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_11
    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    or-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    .line 1984
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    .line 1985
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 1986
    return-void

    .line 1984
    :goto_1c
    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_f

    throw v1
.end method

.method public setBubblesAllowed(Ljava/lang/String;II)V
    .registers 8
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "bubblePreference"    # I

    .line 770
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 771
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 772
    .local v1, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    if-eq v2, p3, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    .line 773
    .local v2, "changed":Z
    :goto_e
    iput p3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    .line 774
    iget v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    or-int/lit8 v3, v3, 0x2

    iput v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    .line 775
    .end local v1    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1d

    .line 776
    if-eqz v2, :cond_1c

    .line 777
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 779
    :cond_1c
    return-void

    .line 775
    .end local v2    # "changed":Z
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method public setHideSilentStatusIcons(Z)V
    .registers 2
    .param p1, "hide"    # Z

    .line 1464
    iput-boolean p1, p0, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z

    .line 1465
    return-void
.end method

.method public setInvalidMessageSent(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 848
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 849
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 850
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    const/4 v3, 0x1

    if-nez v2, :cond_e

    move v2, v3

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 851
    .local v2, "valueChanged":Z
    :goto_f
    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    .line 853
    monitor-exit v0

    return v2

    .line 854
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "valueChanged":Z
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public setInvalidMsgAppDemoted(Ljava/lang/String;IZ)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "isDemoted"    # Z

    .line 841
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 842
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 843
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iput-boolean p3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userDemotedMsgApp:Z

    .line 844
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v0

    .line 845
    return-void

    .line 844
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public setNotificationDelegate(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 9
    .param p1, "sourcePkg"    # Ljava/lang/String;
    .param p2, "sourceUid"    # I
    .param p3, "delegatePkg"    # Ljava/lang/String;
    .param p4, "delegateUid"    # I

    .line 2010
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2011
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 2012
    .local v1, "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    new-instance v2, Lcom/android/server/notification/PreferencesHelper$Delegate;

    const/4 v3, 0x1

    invoke-direct {v2, p3, p4, v3}, Lcom/android/server/notification/PreferencesHelper$Delegate;-><init>(Ljava/lang/String;IZ)V

    iput-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    .line 2013
    .end local v1    # "prefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    monitor-exit v0

    .line 2014
    return-void

    .line 2013
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public setShowBadge(Ljava/lang/String;IZ)V
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "showBadge"    # Z

    .line 813
    const/4 v0, 0x0

    .line 814
    .local v0, "changed":Z
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 815
    :try_start_4
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v2

    .line 816
    .local v2, "pkgPrefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-boolean v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    if-eq v3, p3, :cond_12

    .line 817
    iput-boolean p3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    .line 818
    const/4 v0, 0x1

    goto :goto_12

    .line 820
    .end local v2    # "pkgPrefs":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_10
    move-exception v2

    goto :goto_19

    :cond_12
    :goto_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_10

    .line 821
    if-eqz v0, :cond_18

    .line 822
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 824
    :cond_18
    return-void

    .line 820
    :goto_19
    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_10

    throw v2
.end method

.method public setValidBubbleSent(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 893
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 894
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 895
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidBubble:Z

    const/4 v3, 0x1

    if-nez v2, :cond_e

    move v2, v3

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 896
    .local v2, "valueChanged":Z
    :goto_f
    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidBubble:Z

    .line 897
    monitor-exit v0

    return v2

    .line 898
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "valueChanged":Z
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public setValidMessageSent(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 858
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 859
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 860
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-boolean v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    const/4 v3, 0x1

    if-nez v2, :cond_e

    move v2, v3

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 861
    .local v2, "valueChanged":Z
    :goto_f
    iput-boolean v3, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    .line 863
    monitor-exit v0

    return v2

    .line 864
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "valueChanged":Z
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public shouldHideSilentStatusIcons()Z
    .registers 2

    .line 1460
    iget-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z

    return v0
.end method

.method syncChannelsBypassingDnd()V
    .registers 3

    .line 1889
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    invoke-virtual {v0}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    iget v0, v0, Landroid/app/NotificationManager$Policy;->state:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    move v0, v1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    iput-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    .line 1892
    const/16 v0, 0x3e8

    invoke-direct {p0, v0, v1}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    .line 1894
    return-void
.end method

.method public unlockAllNotificationChannels()V
    .registers 8

    .line 2926
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2927
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 2928
    .local v1, "numPackagePreferences":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_35

    .line 2929
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 2930
    .local v3, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_31

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 2931
    .local v5, "channel":Landroid/app/NotificationChannel;
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->unlockFields(I)V

    .line 2932
    .end local v5    # "channel":Landroid/app/NotificationChannel;
    goto :goto_1e

    .line 2934
    .end local v1    # "numPackagePreferences":I
    .end local v2    # "i":I
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_2f
    move-exception v1

    goto :goto_38

    .line 2930
    .restart local v1    # "numPackagePreferences":I
    .restart local v2    # "i":I
    .restart local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_31
    nop

    .line 2928
    .end local v3    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_35
    nop

    .line 2934
    .end local v1    # "numPackagePreferences":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 2935
    return-void

    .line 2934
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_2f

    throw v1
.end method

.method unlockNotificationChannelImportance(Ljava/lang/String;ILjava/lang/String;)V
    .registers 9
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "updatedChannelId"    # Ljava/lang/String;

    .line 1161
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1162
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1163
    :try_start_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v1

    .line 1164
    .local v1, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationChannel;

    .line 1165
    .local v2, "channel":Landroid/app/NotificationChannel;
    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v3

    if-nez v3, :cond_22

    .line 1168
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/app/NotificationChannel;->unlockFields(I)V

    .line 1169
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "channel":Landroid/app/NotificationChannel;
    monitor-exit v0

    .line 1170
    return-void

    .line 1169
    :catchall_20
    move-exception v1

    goto :goto_2a

    .line 1166
    .restart local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "channel":Landroid/app/NotificationChannel;
    :cond_22
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Channel does not exist"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "updatedChannelId":Ljava/lang/String;
    throw v3

    .line 1169
    .end local v1    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "channel":Landroid/app/NotificationChannel;
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "updatedChannelId":Ljava/lang/String;
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_20

    throw v1
.end method

.method public updateBadgingEnabled()V
    .registers 9

    .line 2802
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2803
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    .line 2805
    :cond_b
    const/4 v0, 0x0

    .line 2807
    .local v0, "changed":Z
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_d
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 2808
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v2

    .line 2809
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    .line 2810
    .local v3, "oldValue":Z
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "notification_badging"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_34

    move v4, v6

    goto :goto_35

    :cond_34
    move v4, v5

    .line 2813
    .local v4, "newValue":Z
    :goto_35
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mBadgingEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v7, v2, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2814
    if-eq v3, v4, :cond_3d

    goto :goto_3e

    :cond_3d
    move v6, v5

    :goto_3e
    or-int/2addr v0, v6

    .line 2807
    .end local v2    # "userId":I
    .end local v3    # "oldValue":Z
    .end local v4    # "newValue":Z
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_42
    nop

    .line 2816
    .end local v1    # "index":I
    if-eqz v0, :cond_48

    .line 2817
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2819
    :cond_48
    return-void
.end method

.method public updateBubblesEnabled()V
    .registers 9

    .line 2837
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2838
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    .line 2840
    :cond_b
    const/4 v0, 0x0

    .line 2842
    .local v0, "changed":Z
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_d
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 2843
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v2

    .line 2844
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    .line 2845
    .local v3, "oldValue":Z
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "notification_bubbles"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_34

    move v4, v6

    goto :goto_35

    :cond_34
    move v4, v5

    .line 2848
    .local v4, "newValue":Z
    :goto_35
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mBubblesEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v7, v2, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2849
    if-eq v3, v4, :cond_3d

    goto :goto_3e

    :cond_3d
    move v6, v5

    :goto_3e
    or-int/2addr v0, v6

    .line 2842
    .end local v2    # "userId":I
    .end local v3    # "oldValue":Z
    .end local v4    # "newValue":Z
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_42
    nop

    .line 2851
    .end local v1    # "index":I
    if-eqz v0, :cond_48

    .line 2852
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2854
    :cond_48
    return-void
.end method

.method public updateDefaultApps(ILandroid/util/ArraySet;Landroid/util/ArraySet;)V
    .registers 11
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/ArraySet<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 1490
    .local p2, "toRemove":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local p3, "toAdd":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1491
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 1492
    .local v2, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    if-ne p1, v3, :cond_4e

    .line 1493
    if-eqz p2, :cond_4e

    iget-object v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-virtual {p2, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 1494
    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    .line 1495
    iget-boolean v4, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    if-nez v4, :cond_4e

    .line 1496
    iget-object v4, v2, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationChannel;

    .line 1497
    .local v5, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v5, v3}, Landroid/app/NotificationChannel;->setImportanceLockedByCriticalDeviceFunction(Z)V

    .line 1498
    .end local v5    # "channel":Landroid/app/NotificationChannel;
    goto :goto_3c

    .line 1514
    .end local v2    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_4c
    move-exception v1

    goto :goto_92

    .line 1502
    :cond_4e
    goto :goto_d

    .line 1503
    :cond_4f
    if-eqz p3, :cond_90

    .line 1504
    invoke-virtual {p3}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_55
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_90

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 1505
    .local v2, "approvedApp":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    .line 1507
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1505
    invoke-direct {p0, v3, v4}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v3

    .line 1508
    .local v3, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->defaultAppLockedImportance:Z

    .line 1509
    iget-object v5, v3, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationChannel;

    .line 1510
    .local v6, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v6, v4}, Landroid/app/NotificationChannel;->setImportanceLockedByCriticalDeviceFunction(Z)V

    .line 1511
    .end local v6    # "channel":Landroid/app/NotificationChannel;
    goto :goto_7e

    .line 1509
    :cond_8e
    nop

    .line 1512
    .end local v2    # "approvedApp":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v3    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    goto :goto_55

    .line 1514
    :cond_90
    monitor-exit v0

    .line 1515
    return-void

    .line 1514
    :goto_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_3 .. :try_end_93} :catchall_4c

    throw v1
.end method

.method public updateFixedImportance(Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 1468
    .local p1, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/UserInfo;

    .line 1469
    .local v1, "user":Landroid/content/pm/UserInfo;
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 1470
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    .line 1469
    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(II)Ljava/util/List;

    move-result-object v2

    .line 1471
    .local v2, "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_74

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 1472
    .local v4, "pi":Landroid/content/pm/PackageInfo;
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    iget-object v6, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 1473
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v7

    .line 1472
    invoke-virtual {v5, v6, v7}, Lcom/android/server/notification/PermissionHelper;->isPermissionFixed(Ljava/lang/String;I)Z

    move-result v5

    .line 1474
    .local v5, "fixed":Z
    if-eqz v5, :cond_73

    .line 1475
    iget-object v6, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 1476
    :try_start_45
    iget-object v7, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v8, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-direct {p0, v7, v8}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v7

    .line 1478
    .local v7, "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    const/4 v8, 0x1

    iput-boolean v8, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->fixedImportance:Z

    .line 1479
    iget-object v9, v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v9}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    nop

    if-eqz v10, :cond_6f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/NotificationChannel;

    .line 1480
    .local v10, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v10, v8}, Landroid/app/NotificationChannel;->setImportanceLockedByCriticalDeviceFunction(Z)V

    .line 1481
    .end local v10    # "channel":Landroid/app/NotificationChannel;
    goto :goto_5c

    .line 1482
    .end local v7    # "p":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_6d
    move-exception v0

    goto :goto_71

    :cond_6f
    monitor-exit v6

    goto :goto_73

    :goto_71
    monitor-exit v6
    :try_end_72
    .catchall {:try_start_45 .. :try_end_72} :catchall_6d

    throw v0

    .line 1484
    .end local v4    # "pi":Landroid/content/pm/PackageInfo;
    .end local v5    # "fixed":Z
    :cond_73
    :goto_73
    goto :goto_23

    .line 1485
    .end local v1    # "user":Landroid/content/pm/UserInfo;
    .end local v2    # "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    :cond_74
    goto :goto_4

    .line 1486
    :cond_75
    return-void
.end method

.method public updateLockScreenPrivateNotifications()V
    .registers 9

    .line 2872
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2873
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    .line 2875
    :cond_b
    const/4 v0, 0x0

    .line 2877
    .local v0, "changed":Z
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_d
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 2878
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v2

    .line 2879
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    .line 2880
    .local v3, "oldValue":Z
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "lock_screen_allow_private_notifications"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_34

    move v4, v6

    goto :goto_35

    :cond_34
    move v4, v5

    .line 2882
    .local v4, "newValue":Z
    :goto_35
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenPrivateNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v7, v2, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2883
    if-eq v3, v4, :cond_3d

    goto :goto_3e

    :cond_3d
    move v6, v5

    :goto_3e
    or-int/2addr v0, v6

    .line 2877
    .end local v2    # "userId":I
    .end local v3    # "oldValue":Z
    .end local v4    # "newValue":Z
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_42
    nop

    .line 2885
    .end local v1    # "index":I
    if-eqz v0, :cond_48

    .line 2886
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2888
    :cond_48
    return-void
.end method

.method public updateLockScreenShowNotifications()V
    .registers 9

    .line 2891
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_b

    .line 2892
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    .line 2894
    :cond_b
    const/4 v0, 0x0

    .line 2896
    .local v0, "changed":Z
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_d
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 2897
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v2

    .line 2898
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    .line 2899
    .local v3, "oldValue":Z
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "lock_screen_show_notifications"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_34

    move v4, v6

    goto :goto_35

    :cond_34
    move v4, v5

    .line 2901
    .local v4, "newValue":Z
    :goto_35
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mLockScreenShowNotifications:Landroid/util/SparseBooleanArray;

    invoke-virtual {v7, v2, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2902
    if-eq v3, v4, :cond_3d

    goto :goto_3e

    :cond_3d
    move v6, v5

    :goto_3e
    or-int/2addr v0, v6

    .line 2896
    .end local v2    # "userId":I
    .end local v3    # "oldValue":Z
    .end local v4    # "newValue":Z
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_42
    nop

    .line 2904
    .end local v1    # "index":I
    if-eqz v0, :cond_48

    .line 2905
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2907
    :cond_48
    return-void
.end method

.method public updateMediaNotificationFilteringEnabled()V
    .registers 4

    .line 2786
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "qs_media_controls"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    nop

    if-lez v0, :cond_21

    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    .line 2788
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110202

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    const/4 v2, 0x0

    :goto_22
    move v0, v2

    .line 2790
    .local v0, "newValue":Z
    iget-boolean v1, p0, Lcom/android/server/notification/PreferencesHelper;->mIsMediaNotificationFilteringEnabled:Z

    if-eq v0, v1, :cond_2c

    .line 2791
    iput-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mIsMediaNotificationFilteringEnabled:Z

    .line 2792
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 2794
    :cond_2c
    return-void
.end method

.method public updateNotificationChannel(Ljava/lang/String;ILandroid/app/NotificationChannel;ZIZ)V
    .registers 21
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "updatedChannel"    # Landroid/app/NotificationChannel;
    .param p4, "fromUser"    # Z
    .param p5, "callingUid"    # I
    .param p6, "fromSystemOrSystemUi"    # Z

    .line 1176
    move-object v1, p0

    move-object/from16 v8, p3

    invoke-static/range {p3 .. p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1177
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1178
    const/4 v2, 0x0

    .line 1179
    .local v2, "changed":Z
    const/4 v9, 0x0

    .line 1180
    .local v9, "needsDndChange":Z
    iget-object v10, v1, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v10

    .line 1181
    :try_start_12
    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/PreferencesHelper;->getOrCreatePackagePreferencesLocked(Ljava/lang/String;I)Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    move-result-object v0

    .line 1182
    .local v0, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    iget-object v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannel;

    move-object v11, v3

    .line 1183
    .local v11, "channel":Landroid/app/NotificationChannel;
    if-eqz v11, :cond_10a

    invoke-virtual {v11}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v3

    if-nez v3, :cond_10a

    .line 1186
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_40

    .line 1187
    const/16 v3, -0x3e8

    invoke-virtual {v8, v3}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    goto :goto_40

    .line 1234
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v11    # "channel":Landroid/app/NotificationChannel;
    :catchall_38
    move-exception v0

    move-object v13, p1

    :goto_3a
    move/from16 v3, p5

    move/from16 v4, p6

    goto/16 :goto_118

    .line 1190
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v11    # "channel":Landroid/app/NotificationChannel;
    :cond_40
    :goto_40
    if-eqz p4, :cond_4d

    .line 1191
    invoke-virtual {v11}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/app/NotificationChannel;->lockFields(I)V

    .line 1192
    invoke-direct {p0, v11, v8}, Lcom/android/server/notification/PreferencesHelper;->lockFieldsForUpdateLocked(Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V

    goto :goto_54

    .line 1194
    :cond_4d
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getUserLockedFields()I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/app/NotificationChannel;->unlockFields(I)V

    .line 1197
    :goto_54
    invoke-virtual {v11}, Landroid/app/NotificationChannel;->isImportanceLockedByCriticalDeviceFunction()Z

    move-result v3

    if-eqz v3, :cond_6d

    .line 1198
    invoke-virtual {v11}, Landroid/app/NotificationChannel;->isBlockable()Z

    move-result v3

    if-nez v3, :cond_6d

    invoke-virtual {v11}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    if-eqz v3, :cond_6d

    .line 1199
    invoke-virtual {v11}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/app/NotificationChannel;->setImportance(I)V

    .line 1202
    :cond_6d
    iget-object v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1204
    invoke-virtual/range {p0 .. p2}, Lcom/android/server/notification/PreferencesHelper;->onlyHasDefaultChannel(Ljava/lang/String;I)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_97

    .line 1205
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v3

    if-eqz v3, :cond_85

    .line 1206
    const/4 v3, 0x2

    goto :goto_86

    :cond_85
    move v3, v5

    :goto_86
    iput v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    .line 1207
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getLockscreenVisibility()I

    move-result v3

    iput v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    .line 1208
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->canShowBadge()Z

    move-result v3

    iput-boolean v3, v0, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z
    :try_end_94
    .catchall {:try_start_12 .. :try_end_94} :catchall_38

    .line 1209
    const/4 v2, 0x1

    move v12, v2

    goto :goto_98

    .line 1204
    :cond_97
    move v12, v2

    .line 1212
    .end local v2    # "changed":Z
    .local v12, "changed":Z
    :goto_98
    :try_start_98
    invoke-virtual {v11, v8}, Landroid/app/NotificationChannel;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_9c
    .catchall {:try_start_98 .. :try_end_9c} :catchall_107

    if-nez v2, :cond_c7

    .line 1214
    move-object v13, p1

    :try_start_9f
    invoke-direct {p0, v8, p1}, Lcom/android/server/notification/PreferencesHelper;->getChannelLog(Landroid/app/NotificationChannel;Ljava/lang/String;)Landroid/metrics/LogMaker;

    move-result-object v2

    .line 1215
    if-eqz p4, :cond_a6

    goto :goto_a7

    .line 1216
    :cond_a6
    move v4, v5

    .line 1215
    :goto_a7
    invoke-virtual {v2, v4}, Landroid/metrics/LogMaker;->setSubtype(I)Landroid/metrics/LogMaker;

    move-result-object v2

    .line 1214
    invoke-static {v2}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 1217
    iget-object v2, v1, Lcom/android/server/notification/PreferencesHelper;->mNotificationChannelLogger:Lcom/android/server/notification/NotificationChannelLogger;

    .line 1218
    invoke-static {v11}, Lcom/android/server/notification/NotificationChannelLogger;->getLoggingImportance(Landroid/app/NotificationChannel;)I

    move-result v6

    .line 1217
    move-object/from16 v3, p3

    move/from16 v4, p2

    move-object v5, p1

    move/from16 v7, p4

    invoke-interface/range {v2 .. v7}, Lcom/android/server/notification/NotificationChannelLogger;->logNotificationChannelModified(Landroid/app/NotificationChannel;ILjava/lang/String;IZ)V
    :try_end_be
    .catchall {:try_start_9f .. :try_end_be} :catchall_c0

    .line 1219
    const/4 v2, 0x1

    .end local v12    # "changed":Z
    .restart local v2    # "changed":Z
    goto :goto_c9

    .line 1234
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v2    # "changed":Z
    .end local v11    # "channel":Landroid/app/NotificationChannel;
    .restart local v12    # "changed":Z
    :catchall_c0
    move-exception v0

    :goto_c1
    move/from16 v3, p5

    move/from16 v4, p6

    move v2, v12

    goto :goto_118

    .line 1212
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v11    # "channel":Landroid/app/NotificationChannel;
    :cond_c7
    move-object v13, p1

    move v2, v12

    .line 1222
    .end local v12    # "changed":Z
    .restart local v2    # "changed":Z
    :goto_c9
    if-eqz p4, :cond_de

    :try_start_cb
    invoke-static {}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags;->getResolver()Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    move-result-object v3

    sget-object v4, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->PROPAGATE_CHANNEL_UPDATES_TO_CONVERSATIONS:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    invoke-interface {v3, v4}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->isEnabled(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)Z

    move-result v3

    if-eqz v3, :cond_de

    .line 1224
    invoke-direct {p0, v0, v11, v8}, Lcom/android/server/notification/PreferencesHelper;->updateChildrenConversationChannels(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Landroid/app/NotificationChannel;Landroid/app/NotificationChannel;)V

    goto :goto_de

    .line 1234
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v11    # "channel":Landroid/app/NotificationChannel;
    :catchall_db
    move-exception v0

    goto/16 :goto_3a

    .line 1229
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v11    # "channel":Landroid/app/NotificationChannel;
    :cond_de
    :goto_de
    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->canBypassDnd()Z

    move-result v3

    iget-boolean v4, v1, Lcom/android/server/notification/PreferencesHelper;->mCurrentUserHasChannelsBypassingDnd:Z

    if-ne v3, v4, :cond_f0

    .line 1230
    invoke-virtual {v11}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    invoke-virtual/range {p3 .. p3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v4

    if-eq v3, v4, :cond_f2

    .line 1231
    :cond_f0
    const/4 v9, 0x1

    .line 1232
    const/4 v2, 0x1

    .line 1234
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v11    # "channel":Landroid/app/NotificationChannel;
    :cond_f2
    monitor-exit v10
    :try_end_f3
    .catchall {:try_start_cb .. :try_end_f3} :catchall_db

    .line 1235
    if-eqz v9, :cond_fd

    .line 1236
    move/from16 v3, p5

    move/from16 v4, p6

    invoke-direct {p0, v3, v4}, Lcom/android/server/notification/PreferencesHelper;->updateCurrentUserHasChannelsBypassingDnd(IZ)V

    goto :goto_101

    .line 1235
    :cond_fd
    move/from16 v3, p5

    move/from16 v4, p6

    .line 1238
    :goto_101
    if-eqz v2, :cond_106

    .line 1239
    invoke-direct {p0}, Lcom/android/server/notification/PreferencesHelper;->updateConfig()V

    .line 1241
    :cond_106
    return-void

    .line 1234
    .end local v2    # "changed":Z
    .restart local v12    # "changed":Z
    :catchall_107
    move-exception v0

    move-object v13, p1

    goto :goto_c1

    .line 1183
    .end local v12    # "changed":Z
    .restart local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .restart local v2    # "changed":Z
    .restart local v11    # "channel":Landroid/app/NotificationChannel;
    :cond_10a
    move-object v13, p1

    move/from16 v3, p5

    move/from16 v4, p6

    .line 1184
    :try_start_10f
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "Channel does not exist"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v2    # "changed":Z
    .end local v9    # "needsDndChange":Z
    .end local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "uid":I
    .end local p3    # "updatedChannel":Landroid/app/NotificationChannel;
    .end local p4    # "fromUser":Z
    .end local p5    # "callingUid":I
    .end local p6    # "fromSystemOrSystemUi":Z
    throw v5

    .line 1234
    .end local v0    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .end local v11    # "channel":Landroid/app/NotificationChannel;
    .restart local v2    # "changed":Z
    .restart local v9    # "needsDndChange":Z
    .restart local p0    # "this":Lcom/android/server/notification/PreferencesHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "uid":I
    .restart local p3    # "updatedChannel":Landroid/app/NotificationChannel;
    .restart local p4    # "fromUser":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "fromSystemOrSystemUi":Z
    :catchall_117
    move-exception v0

    :goto_118
    monitor-exit v10
    :try_end_119
    .catchall {:try_start_10f .. :try_end_119} :catchall_117

    throw v0
.end method

.method public updateZenPolicy(ZIZ)V
    .registers 14
    .param p1, "areChannelsBypassingDnd"    # Z
    .param p2, "callingUid"    # I
    .param p3, "fromSystemOrSystemUi"    # Z

    .line 1951
    iget-object v0, p0, Lcom/android/server/notification/PreferencesHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    invoke-virtual {v0}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    .line 1952
    .local v0, "policy":Landroid/app/NotificationManager$Policy;
    iget-object v1, p0, Lcom/android/server/notification/PreferencesHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    new-instance v9, Landroid/app/NotificationManager$Policy;

    iget v3, v0, Landroid/app/NotificationManager$Policy;->priorityCategories:I

    iget v4, v0, Landroid/app/NotificationManager$Policy;->priorityCallSenders:I

    iget v5, v0, Landroid/app/NotificationManager$Policy;->priorityMessageSenders:I

    iget v6, v0, Landroid/app/NotificationManager$Policy;->suppressedVisualEffects:I

    .line 1956
    if-eqz p1, :cond_17

    .line 1957
    const/4 v2, 0x1

    :goto_15
    move v7, v2

    goto :goto_19

    :cond_17
    const/4 v2, 0x0

    goto :goto_15

    :goto_19
    iget v8, v0, Landroid/app/NotificationManager$Policy;->priorityConversationSenders:I

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Landroid/app/NotificationManager$Policy;-><init>(IIIIII)V

    .line 1959
    if-eqz p3, :cond_23

    const/4 v2, 0x5

    goto :goto_24

    .line 1960
    :cond_23
    const/4 v2, 0x4

    .line 1952
    :goto_24
    invoke-virtual {v1, v9, v2, p2}, Lcom/android/server/notification/ZenModeHelper;->setNotificationPolicy(Landroid/app/NotificationManager$Policy;II)V

    .line 1962
    return-void
.end method

.method public writePackageXml(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Lcom/android/modules/utils/TypedXmlSerializer;Landroid/util/ArrayMap;Z)V
    .registers 13
    .param p1, "r"    # Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    .param p2, "out"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .param p4, "forBackup"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/notification/PreferencesHelper$PackagePreferences;",
            "Lcom/android/modules/utils/TypedXmlSerializer;",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 690
    .local p3, "notifPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    const/4 v0, 0x0

    const-string/jumbo v1, "package"

    invoke-interface {p2, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 691
    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    const-string/jumbo v3, "name"

    invoke-interface {p2, v0, v3, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 692
    invoke-virtual {p3}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    const/16 v4, -0x3e8

    const-string/jumbo v5, "importance"

    if-nez v2, :cond_44

    .line 693
    new-instance v2, Landroid/util/Pair;

    iget v6, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->pkg:Ljava/lang/String;

    invoke-direct {v2, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 694
    .local v2, "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    invoke-virtual {p3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    .line 695
    .local v6, "permission":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    nop

    .line 696
    if-eqz v6, :cond_3c

    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_3c

    const/4 v7, 0x3

    goto :goto_3d

    .line 697
    :cond_3c
    const/4 v7, 0x0

    .line 695
    :goto_3d
    invoke-interface {p2, v0, v5, v7}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 698
    invoke-virtual {p3, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    .end local v2    # "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v6    # "permission":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    goto :goto_4d

    .line 700
    :cond_44
    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    if-eq v2, v4, :cond_4d

    .line 701
    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->importance:I

    invoke-interface {p2, v0, v5, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 704
    :cond_4d
    :goto_4d
    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    if-eqz v2, :cond_59

    .line 705
    const-string/jumbo v2, "priority"

    iget v5, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->priority:I

    invoke-interface {p2, v0, v2, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 707
    :cond_59
    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    if-eq v2, v4, :cond_65

    .line 708
    const-string/jumbo v2, "visibility"

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->visibility:I

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 710
    :cond_65
    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    if-eqz v2, :cond_70

    .line 711
    const-string v2, "allow_bubble"

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->bubblePreference:I

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 713
    :cond_70
    const-string/jumbo v2, "show_badge"

    iget-boolean v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->showBadge:Z

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 714
    const-string v2, "app_user_locked_fields"

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->lockedAppFields:I

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 716
    const-string/jumbo v2, "sent_invalid_msg"

    iget-boolean v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentInvalidMessage:Z

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 718
    const-string/jumbo v2, "sent_valid_msg"

    iget-boolean v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidMessage:Z

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 720
    const-string/jumbo v2, "user_demote_msg_app"

    iget-boolean v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userDemotedMsgApp:Z

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 722
    const-string/jumbo v2, "sent_valid_bubble"

    iget-boolean v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->hasSentValidBubble:Z

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 724
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    iget v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    const/4 v4, -0x1

    if-ne v2, v4, :cond_b6

    .line 725
    const-string v2, "creation_time"

    iget-wide v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->creationTime:J

    invoke-interface {p2, v0, v2, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 726
    const-string/jumbo v2, "userid"

    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->userId:I

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 729
    :cond_b6
    const-string/jumbo v2, "uid"

    if-nez p4, :cond_c0

    .line 730
    iget v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-interface {p2, v0, v2, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 733
    :cond_c0
    iget-object v4, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    if-eqz v4, :cond_ea

    .line 734
    const-string v4, "delegate"

    invoke-interface {p2, v0, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 736
    iget-object v5, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget-object v5, v5, Lcom/android/server/notification/PreferencesHelper$Delegate;->mPkg:Ljava/lang/String;

    invoke-interface {p2, v0, v3, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 737
    iget-object v3, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget v3, v3, Lcom/android/server/notification/PreferencesHelper$Delegate;->mUid:I

    invoke-interface {p2, v0, v2, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 738
    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget-boolean v2, v2, Lcom/android/server/notification/PreferencesHelper$Delegate;->mEnabled:Z

    const/4 v3, 0x1

    if-eq v2, v3, :cond_e7

    .line 739
    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->delegate:Lcom/android/server/notification/PreferencesHelper$Delegate;

    iget-boolean v2, v2, Lcom/android/server/notification/PreferencesHelper$Delegate;->mEnabled:Z

    const-string v3, "enabled"

    invoke-interface {p2, v0, v3, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 741
    :cond_e7
    invoke-interface {p2, v0, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 744
    :cond_ea
    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->groups:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_104

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannelGroup;

    .line 745
    .local v3, "group":Landroid/app/NotificationChannelGroup;
    invoke-virtual {v3, p2}, Landroid/app/NotificationChannelGroup;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 746
    .end local v3    # "group":Landroid/app/NotificationChannelGroup;
    goto :goto_f4

    .line 748
    :cond_104
    iget-object v2, p1, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->channels:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationChannel;

    .line 749
    .local v3, "channel":Landroid/app/NotificationChannel;
    if-eqz p4, :cond_128

    .line 750
    invoke-virtual {v3}, Landroid/app/NotificationChannel;->isDeleted()Z

    move-result v4

    if-nez v4, :cond_12b

    .line 751
    iget-object v4, p0, Lcom/android/server/notification/PreferencesHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3, p2, v4}, Landroid/app/NotificationChannel;->writeXmlForBackup(Lorg/xmlpull/v1/XmlSerializer;Landroid/content/Context;)V

    goto :goto_12b

    .line 754
    :cond_128
    invoke-virtual {v3, p2}, Landroid/app/NotificationChannel;->writeXml(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 756
    .end local v3    # "channel":Landroid/app/NotificationChannel;
    :cond_12b
    :goto_12b
    goto :goto_10e

    .line 758
    :cond_12c
    invoke-interface {p2, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 759
    return-void
.end method

.method public writeXml(Lcom/android/modules/utils/TypedXmlSerializer;ZI)V
    .registers 12
    .param p1, "out"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .param p2, "forBackup"    # Z
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 643
    const-string/jumbo v0, "ranking"

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 644
    const-string/jumbo v0, "version"

    iget v2, p0, Lcom/android/server/notification/PreferencesHelper;->XML_VERSION:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 645
    iget-boolean v0, p0, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z

    if-eqz v0, :cond_27

    .line 646
    const-string/jumbo v0, "silent_status_icons"

    invoke-interface {p1, v1, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 647
    const-string/jumbo v0, "hide_gentle"

    iget-boolean v2, p0, Lcom/android/server/notification/PreferencesHelper;->mHideSilentStatusBarIcons:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 648
    const-string/jumbo v0, "silent_status_icons"

    invoke-interface {p1, v1, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 650
    :cond_27
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 651
    .local v0, "notifPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    if-eqz p2, :cond_34

    .line 652
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mPermissionHelper:Lcom/android/server/notification/PermissionHelper;

    invoke-virtual {v2, p3}, Lcom/android/server/notification/PermissionHelper;->getNotificationPermissionValues(I)Landroid/util/ArrayMap;

    move-result-object v0

    .line 655
    :cond_34
    iget-object v2, p0, Lcom/android/server/notification/PreferencesHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 656
    :try_start_37
    iget-object v3, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 657
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3e
    if-ge v4, v3, :cond_5c

    .line 658
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mPackagePreferences:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 659
    .local v5, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    if-eqz p2, :cond_56

    iget v6, v5, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;->uid:I

    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v6

    if-eq v6, p3, :cond_56

    .line 660
    goto :goto_59

    .line 672
    .end local v3    # "N":I
    .end local v4    # "i":I
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :catchall_53
    move-exception v1

    goto/16 :goto_cd

    .line 662
    .restart local v3    # "N":I
    .restart local v4    # "i":I
    .restart local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :cond_56
    invoke-virtual {p0, v5, p1, v0, p2}, Lcom/android/server/notification/PreferencesHelper;->writePackageXml(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Lcom/android/modules/utils/TypedXmlSerializer;Landroid/util/ArrayMap;Z)V

    .line 657
    .end local v5    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    :goto_59
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    :cond_5c
    nop

    .line 665
    .end local v4    # "i":I
    invoke-static {}, Lcom/android/server/notification/Flags;->persistIncompleteRestoreData()Z

    const/4 v4, 0x0

    if-nez p2, :cond_7a

    .line 666
    iget-object v5, p0, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    .line 667
    .local v5, "M":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_6a
    if-ge v6, v5, :cond_7a

    .line 668
    iget-object v7, p0, Lcom/android/server/notification/PreferencesHelper;->mRestoredWithoutUids:Landroid/util/ArrayMap;

    invoke-virtual {v7, v6}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/notification/PreferencesHelper$PackagePreferences;

    .line 669
    .local v7, "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    invoke-virtual {p0, v7, p1, v0, v4}, Lcom/android/server/notification/PreferencesHelper;->writePackageXml(Lcom/android/server/notification/PreferencesHelper$PackagePreferences;Lcom/android/modules/utils/TypedXmlSerializer;Landroid/util/ArrayMap;Z)V

    .line 667
    .end local v7    # "r":Lcom/android/server/notification/PreferencesHelper$PackagePreferences;
    add-int/lit8 v6, v6, 0x1

    goto :goto_6a

    .line 672
    .end local v3    # "N":I
    .end local v5    # "M":I
    .end local v6    # "i":I
    :cond_7a
    monitor-exit v2
    :try_end_7b
    .catchall {:try_start_37 .. :try_end_7b} :catchall_53

    .line 674
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c6

    .line 675
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_89
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_c6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 676
    .local v3, "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    const-string/jumbo v5, "package"

    invoke-interface {p1, v1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 677
    const-string/jumbo v5, "name"

    iget-object v6, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-interface {p1, v1, v5, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 678
    const-string/jumbo v5, "importance"

    .line 679
    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_bb

    const/4 v6, 0x3

    goto :goto_bc

    :cond_bb
    move v6, v4

    .line 678
    :goto_bc
    invoke-interface {p1, v1, v5, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 680
    const-string/jumbo v5, "package"

    invoke-interface {p1, v1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 681
    .end local v3    # "app":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    goto :goto_89

    .line 683
    :cond_c6
    const-string/jumbo v2, "ranking"

    invoke-interface {p1, v1, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 684
    return-void

    .line 672
    :goto_cd
    :try_start_cd
    monitor-exit v2
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_53

    throw v1
.end method
