.class public abstract Lcom/android/safetycenter/SafetyCenterFlags;
.super Ljava/lang/Object;
.source "SafetyCenterFlags.java"


# static fields
.field private static final FGS_ALLOWLIST_DEFAULT_DURATION:Ljava/time/Duration;

.field private static final NOTIFICATIONS_MIN_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

.field private static final REFRESH_SOURCES_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

.field private static final RESOLVING_ACTION_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

.field private static final RESURFACE_ISSUE_DELAYS_DEFAULT_DURATION:Ljava/time/Duration;

.field private static final TEMP_HIDDEN_ISSUE_RESURFACE_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

.field private static volatile sActionsToOverrideWithDefaultIntentDefault:Ljava/lang/String;

.field private static final sAllowedNotificationSources:Landroid/util/ArraySet;

.field private static final sAllowedNotificationSourcesUPlus:Landroid/util/ArraySet;

.field private static volatile sBackgroundRefreshDenyDefault:Ljava/lang/String;

.field private static volatile sGenerateSummarySafetySourcesGroupsIds:Landroid/util/ArraySet;

.field private static volatile sIssueCategoryAllowlistDefault:Ljava/lang/String;

.field private static volatile sRefreshOnPageOpenSourcesDefault:Ljava/lang/String;

.field private static volatile sUntrackedSourcesDefault:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide/16 v0, 0x14

    .line 104
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->FGS_ALLOWLIST_DEFAULT_DURATION:Ljava/time/Duration;

    const-wide/16 v0, 0xa

    .line 113
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->RESOLVING_ACTION_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

    const-wide/16 v0, 0xb4

    .line 115
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/safetycenter/SafetyCenterFlags;->NOTIFICATIONS_MIN_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

    const-wide/16 v2, 0xf

    .line 119
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/safetycenter/SafetyCenterFlags;->REFRESH_SOURCES_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

    .line 125
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->RESURFACE_ISSUE_DELAYS_DEFAULT_DURATION:Ljava/time/Duration;

    .line 127
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "GoogleAppProtectionService"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sAllowedNotificationSources:Landroid/util/ArraySet;

    .line 129
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "GoogleBackupAndRestore"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sAllowedNotificationSourcesUPlus:Landroid/util/ArraySet;

    .line 132
    const-string v0, "AndroidAccessibility,AndroidBackgroundLocation,AndroidNotificationListener,AndroidPermissionAutoRevoke"

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sUntrackedSourcesDefault:Ljava/lang/String;

    .line 136
    const-string v0, ""

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sBackgroundRefreshDenyDefault:Ljava/lang/String;

    .line 138
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sIssueCategoryAllowlistDefault:Ljava/lang/String;

    .line 140
    const-string v1, "AndroidBiometrics"

    sput-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sRefreshOnPageOpenSourcesDefault:Ljava/lang/String;

    .line 142
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sActionsToOverrideWithDefaultIntentDefault:Ljava/lang/String;

    .line 144
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "AndroidLockScreenSources"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sGenerateSummarySafetySourcesGroupsIds:Landroid/util/ArraySet;

    const-wide/16 v0, 0x2

    .line 187
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->TEMP_HIDDEN_ISSUE_RESURFACE_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

    return-void
.end method

.method static dump(Ljava/io/PrintWriter;)V
    .registers 3

    .line 191
    const-string v0, "FLAGS"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 192
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "safety_center_is_enabled"

    invoke-static {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 193
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "safety_center_notifications_enabled"

    invoke-static {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 194
    const-string v0, "safety_center_notifications_allowed_sources"

    .line 197
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsAllowedSourceIdsFlag()Landroid/util/ArraySet;

    move-result-object v1

    .line 194
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 198
    const-string v0, "safety_center_notifications_min_delay"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsMinDelay()Ljava/time/Duration;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/time/Duration;)V

    .line 199
    const-string v0, "safety_center_notifications_immediate_behavior_issues"

    .line 202
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getImmediateNotificationBehaviorIssues()Landroid/util/ArraySet;

    move-result-object v1

    .line 199
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 203
    const-string v0, "safety_center_notification_resurface_interval"

    .line 204
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationResurfaceInterval()Ljava/time/Duration;

    move-result-object v1

    .line 203
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/time/Duration;)V

    .line 205
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getReplaceLockScreenIconAction()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "safety_center_replace_lock_screen_icon_action"

    invoke-static {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 206
    const-string v0, "safety_center_resolve_action_timeout_millis"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResolvingActionTimeout()Ljava/time/Duration;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/time/Duration;)V

    .line 207
    const-string v0, "safety_center_refresh_fgs_allowlist_duration_millis"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getFgsAllowlistDuration()Ljava/time/Duration;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/time/Duration;)V

    .line 208
    const-string v0, "safety_center_untracked_sources"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getUntrackedSourceIds()Landroid/util/ArraySet;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 209
    const-string v0, "safety_center_resurface_issue_max_counts"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueMaxCounts()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 210
    const-string v0, "safety_center_resurface_issue_delays_millis"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueDelaysMillis()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 211
    const-string v0, "safety_center_background_refresh_denied_sources"

    .line 214
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getBackgroundRefreshDeniedSourceIds()Landroid/util/ArraySet;

    move-result-object v1

    .line 211
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 215
    const-string v0, "safety_center_refresh_sources_timeouts_millis"

    .line 216
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getRefreshSourcesTimeoutsMillis()Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 217
    const-string v0, "safety_center_issue_category_allowlists"

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getIssueCategoryAllowlists()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 218
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "safety_center_allow_statsd_logging"

    invoke-static {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 219
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getShowSubpages()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "safety_center_show_subpages"

    invoke-static {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 220
    const-string v0, "safety_center_override_refresh_on_page_open_sources"

    .line 223
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getOverrideRefreshOnPageOpenSourceIds()Landroid/util/ArraySet;

    move-result-object v1

    .line 220
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 224
    const-string v0, "safety_center_additional_allow_package_certs"

    .line 227
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAdditionalAllowedPackageCertsString()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    .line 228
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method private static getActionsToOverrideWithDefaultIntent()Ljava/lang/String;
    .registers 2

    .line 456
    const-string v0, "safety_center_actions_to_override_with_default_intent"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sActionsToOverrideWithDefaultIntentDefault:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getActionsToOverrideWithDefaultIntentForSource(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 523
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getActionsToOverrideWithDefaultIntent()Ljava/lang/String;

    move-result-object v0

    .line 522
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringListValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getAdditionalAllowedPackageCerts(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 482
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAdditionalAllowedPackageCertsString()Ljava/lang/String;

    move-result-object v0

    .line 483
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_10

    .line 485
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    return-object p0

    .line 487
    :cond_10
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method private static getAdditionalAllowedPackageCertsString()Ljava/lang/String;
    .registers 2

    .line 500
    const-string v0, "safety_center_additional_allow_package_certs"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAllowStatsdLogging()Z
    .registers 2

    .line 505
    const-string v0, "safety_center_allow_statsd_logging"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static getBackgroundRefreshDeniedSourceIds()Landroid/util/ArraySet;
    .registers 2

    .line 373
    const-string v0, "safety_center_background_refresh_denied_sources"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sBackgroundRefreshDenyDefault:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method

.method private static getBoolean(Ljava/lang/String;Z)Z
    .registers 5

    .line 549
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 551
    :try_start_4
    const-string v2, "privacy"

    invoke-static {v2, p0, p1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 553
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 554
    throw p0
.end method

.method private static getCommaSeparatedStrings(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 2

    .line 568
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method private static getCommaSeparatedStrings(Ljava/lang/String;Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 572
    new-instance v0, Landroid/util/ArraySet;

    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method private static getDuration(Ljava/lang/String;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 4

    .line 544
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method static getFgsAllowlistDuration()Ljava/time/Duration;
    .registers 2

    .line 357
    const-string v0, "safety_center_refresh_fgs_allowlist_duration_millis"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->FGS_ALLOWLIST_DEFAULT_DURATION:Ljava/time/Duration;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getDuration(Ljava/lang/String;Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method public static getGenerateSummarySafetySourcesGroupIds()Landroid/util/ArraySet;
    .registers 1

    .line 513
    sget-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sGenerateSummarySafetySourcesGroupsIds:Landroid/util/ArraySet;

    return-object v0
.end method

.method public static getImmediateNotificationBehaviorIssues()Landroid/util/ArraySet;
    .registers 1

    .line 309
    const-string v0, "safety_center_notifications_immediate_behavior_issues"

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method

.method private static getIssueCategoryAllowlists()Ljava/lang/String;
    .registers 2

    .line 496
    const-string v0, "safety_center_issue_category_allowlists"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sIssueCategoryAllowlistDefault:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getLong(Ljava/lang/String;J)J
    .registers 6

    .line 559
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 561
    :try_start_4
    const-string v2, "privacy"

    invoke-static {v2, p0, p1, p2}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 563
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-wide p0

    :catchall_e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 564
    throw p0
.end method

.method private static getLongValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/Long;
    .registers 5

    .line 591
    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 596
    :cond_8
    :try_start_8
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_10} :catch_11

    return-object p0

    :catch_11
    move-exception p1

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Badly formatted string mapping: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SafetyCenterFlags"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public static getNotificationResurfaceInterval()Ljava/time/Duration;
    .registers 4

    .line 325
    const-string v0, "safety_center_notification_resurface_interval"

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Lcom/android/safetycenter/SafetyCenterFlags;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_10

    const/4 v0, 0x0

    return-object v0

    .line 329
    :cond_10
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method public static getNotificationsAllowedSourceIds()Landroid/util/ArraySet;
    .registers 2

    .line 269
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsAllowedSourceIdsFlag()Landroid/util/ArraySet;

    move-result-object v0

    .line 276
    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sAllowedNotificationSources:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    .line 278
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 279
    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sAllowedNotificationSourcesUPlus:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    :cond_14
    return-object v0
.end method

.method private static getNotificationsAllowedSourceIdsFlag()Landroid/util/ArraySet;
    .registers 1

    .line 285
    const-string v0, "safety_center_notifications_allowed_sources"

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method

.method public static getNotificationsEnabled()Z
    .registers 2

    .line 253
    const-string v0, "safety_center_notifications_enabled"

    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getNotificationsMinDelay()Ljava/time/Duration;
    .registers 2

    .line 295
    const-string v0, "safety_center_notifications_min_delay"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->NOTIFICATIONS_MIN_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getDuration(Ljava/lang/String;Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method static getOverrideRefreshOnPageOpenSourceIds()Landroid/util/ArraySet;
    .registers 2

    .line 539
    const-string v0, "safety_center_override_refresh_on_page_open_sources"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sRefreshOnPageOpenSourcesDefault:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method

.method static getRefreshSourcesTimeout(I)Ljava/time/Duration;
    .registers 3

    .line 383
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getRefreshSourcesTimeoutsMillis()Ljava/lang/String;

    move-result-object v0

    .line 384
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getLongValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 386
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 388
    :cond_13
    sget-object p0, Lcom/android/safetycenter/SafetyCenterFlags;->REFRESH_SOURCES_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

    return-object p0
.end method

.method private static getRefreshSourcesTimeoutsMillis()Ljava/lang/String;
    .registers 2

    .line 397
    const-string v0, "safety_center_refresh_sources_timeouts_millis"

    const-string v1, "100:15000,200:60000,300:30000,400:30000,500:30000,600:3600000"

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getReplaceLockScreenIconAction()Z
    .registers 2

    .line 338
    const-string v0, "safety_center_replace_lock_screen_icon_action"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static getResolvingActionTimeout()Ljava/time/Duration;
    .registers 2

    .line 346
    const-string v0, "safety_center_resolve_action_timeout_millis"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->RESOLVING_ACTION_TIMEOUT_DEFAULT_DURATION:Ljava/time/Duration;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getDuration(Ljava/lang/String;Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method public static getResurfaceIssueDelay(I)Ljava/time/Duration;
    .registers 3

    .line 431
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueDelaysMillis()Ljava/lang/String;

    move-result-object v0

    .line 432
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getLongValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 434
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 436
    :cond_13
    sget-object p0, Lcom/android/safetycenter/SafetyCenterFlags;->RESURFACE_ISSUE_DELAYS_DEFAULT_DURATION:Ljava/time/Duration;

    return-object p0
.end method

.method private static getResurfaceIssueDelaysMillis()Ljava/lang/String;
    .registers 2

    .line 447
    const-string v0, "safety_center_resurface_issue_delays_millis"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getResurfaceIssueMaxCount(I)J
    .registers 3

    .line 406
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueMaxCounts()Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getLongValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 409
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static getResurfaceIssueMaxCounts()Ljava/lang/String;
    .registers 2

    .line 420
    const-string v0, "safety_center_resurface_issue_max_counts"

    const-string v1, "200:0,300:1,400:1"

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSafetyCenterEnabled()Z
    .registers 2

    .line 245
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    .line 248
    :cond_8
    const-string v0, "safety_center_is_enabled"

    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static getShowSubpages()Z
    .registers 2

    .line 531
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "safety_center_show_subpages"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method private static getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 577
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 579
    :try_start_4
    const-string v2, "privacy"

    invoke-static {v2, p0, p1}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 581
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 582
    throw p0
.end method

.method private static getStringListValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 636
    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9

    .line 638
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 641
    :cond_9
    const-string p1, "\\|"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getStringValueFromStringMapping(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    .line 609
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getStringValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 618
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 621
    :cond_8
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    .line 622
    :goto_10
    array-length v4, v0

    if-ge v3, v4, :cond_3b

    .line 623
    aget-object v4, v0, v3

    const-string v5, ":"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 624
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_2c

    .line 625
    const-string v4, "Badly formatted string mapping: "

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "SafetyCenterFlags"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_38

    .line 628
    :cond_2c
    aget-object v5, v4, v2

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    const/4 p0, 0x1

    .line 629
    aget-object p0, v4, p0

    return-object p0

    :cond_38
    :goto_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_3b
    return-object v1
.end method

.method public static getTemporarilyHiddenIssueResurfaceDelay()Ljava/time/Duration;
    .registers 2

    .line 463
    const-string v0, "safety_center_temp_hidden_issue_resurface_delay_millis"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->TEMP_HIDDEN_ISSUE_RESURFACE_DELAY_DEFAULT_DURATION:Ljava/time/Duration;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getDuration(Ljava/lang/String;Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method static getUntrackedSourceIds()Landroid/util/ArraySet;
    .registers 2

    .line 365
    const-string v0, "safety_center_untracked_sources"

    sget-object v1, Lcom/android/safetycenter/SafetyCenterFlags;->sUntrackedSourcesDefault:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetyCenterFlags;->getCommaSeparatedStrings(Ljava/lang/String;Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method

.method static init(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V
    .registers 3

    .line 148
    const-string v0, "config_defaultUntrackedSources"

    .line 149
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 151
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sUntrackedSourcesDefault:Ljava/lang/String;

    .line 153
    :cond_a
    const-string v0, "config_defaultBackgroundRefreshDeny"

    .line 154
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 157
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sBackgroundRefreshDenyDefault:Ljava/lang/String;

    .line 159
    :cond_14
    const-string v0, "config_defaultIssueCategoryAllowlist"

    .line 160
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 163
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sIssueCategoryAllowlistDefault:Ljava/lang/String;

    .line 165
    :cond_1e
    const-string v0, "config_defaultRefreshOnPageOpenSources"

    .line 166
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 169
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sRefreshOnPageOpenSourcesDefault:Ljava/lang/String;

    .line 171
    :cond_28
    const-string v0, "config_defaultActionsToOverrideWithDefaultIntent"

    .line 172
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 175
    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sActionsToOverrideWithDefaultIntentDefault:Ljava/lang/String;

    .line 177
    :cond_32
    const-string v0, "config_generateSummarySafetySourceGroupIds"

    .line 178
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_47

    .line 181
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, ","

    .line 182
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/android/safetycenter/SafetyCenterFlags;->sGenerateSummarySafetySourcesGroupsIds:Landroid/util/ArraySet;

    :cond_47
    return-void
.end method

.method public static isIssueCategoryAllowedForSource(ILjava/lang/String;)Z
    .registers 3

    .line 476
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getIssueCategoryAllowlists()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 475
    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getStringListValueFromStringMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 477
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method private static printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/time/Duration;)V
    .registers 6

    if-nez p2, :cond_8

    .line 233
    const-string p2, "null"

    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 235
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterFlags;->printFlag(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
