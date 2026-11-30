.class public final Landroid/app/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/app/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public greylist apiRichOngoing()Z
    .registers 2

    .line 10
    const/4 v0, 0x0

    return v0
.end method

.method public greylist apiTvextender()Z
    .registers 2

    .line 17
    const/4 v0, 0x1

    return v0
.end method

.method public greylist appRestrictionsApi()Z
    .registers 2

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method public greylist appStartInfo()Z
    .registers 2

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public greylist appStartInfoTimestamps()Z
    .registers 2

    .line 38
    const/4 v0, 0x1

    return v0
.end method

.method public greylist bicClient()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public greylist categoryVoicemail()Z
    .registers 2

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public greylist checkAutogroupBeforePost()Z
    .registers 2

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public greylist cleanUpSpansAndNewLines()Z
    .registers 2

    .line 66
    const/4 v0, 0x0

    return v0
.end method

.method public greylist clearDnsCacheOnNetworkRulesUpdate()Z
    .registers 2

    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method public greylist compactHeadsUpNotification()Z
    .registers 2

    .line 80
    const/4 v0, 0x0

    return v0
.end method

.method public greylist compactHeadsUpNotificationReply()Z
    .registers 2

    .line 87
    const/4 v0, 0x0

    return v0
.end method

.method public greylist enableFgsTimeoutCrashBehavior()Z
    .registers 2

    .line 94
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableNightModeBinderCache()Z
    .registers 2

    .line 101
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enablePipUiStateCallbackOnEntering()Z
    .registers 2

    .line 108
    const/4 v0, 0x1

    return v0
.end method

.method public greylist evenlyDividedCallStyleActionLayout()Z
    .registers 2

    .line 115
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gateFgsTimeoutAnrBehavior()Z
    .registers 2

    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public greylist getBindingUidImportance()Z
    .registers 2

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public greylist introduceNewServiceOntimeoutCallback()Z
    .registers 2

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public greylist keyguardPrivateNotifications()Z
    .registers 2

    .line 143
    const/4 v0, 0x1

    return v0
.end method

.method public greylist lifetimeExtensionRefactor()Z
    .registers 2

    .line 150
    const/4 v0, 0x0

    return v0
.end method

.method public greylist modesApi()Z
    .registers 2

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public greylist modesUi()Z
    .registers 2

    .line 164
    const/4 v0, 0x0

    return v0
.end method

.method public greylist notificationChannelVibrationEffectApi()Z
    .registers 2

    .line 171
    const/4 v0, 0x1

    return v0
.end method

.method public greylist notificationExpansionOptional()Z
    .registers 2

    .line 178
    const/4 v0, 0x0

    return v0
.end method

.method public greylist notificationsUseAppIcon()Z
    .registers 2

    .line 185
    const/4 v0, 0x0

    return v0
.end method

.method public greylist notificationsUseAppIconInRow()Z
    .registers 2

    .line 192
    const/4 v0, 0x0

    return v0
.end method

.method public greylist notificationsUseMonochromeAppIcon()Z
    .registers 2

    .line 199
    const/4 v0, 0x0

    return v0
.end method

.method public greylist pinnerServiceClientApi()Z
    .registers 2

    .line 206
    const/4 v0, 0x1

    return v0
.end method

.method public greylist redactSensitiveContentNotificationsOnLockscreen()Z
    .registers 2

    .line 213
    const/4 v0, 0x0

    return v0
.end method

.method public greylist removeRemoteViews()Z
    .registers 2

    .line 220
    const/4 v0, 0x0

    return v0
.end method

.method public greylist restrictAudioAttributesAlarm()Z
    .registers 2

    .line 227
    const/4 v0, 0x0

    return v0
.end method

.method public greylist restrictAudioAttributesCall()Z
    .registers 2

    .line 234
    const/4 v0, 0x0

    return v0
.end method

.method public greylist restrictAudioAttributesMedia()Z
    .registers 2

    .line 241
    const/4 v0, 0x0

    return v0
.end method

.method public greylist secureAllowlistToken()Z
    .registers 2

    .line 248
    const/4 v0, 0x0

    return v0
.end method

.method public greylist skipBgMemTrimOnFgApp()Z
    .registers 2

    .line 255
    const/4 v0, 0x0

    return v0
.end method

.method public greylist sortSectionByTime()Z
    .registers 2

    .line 262
    const/4 v0, 0x0

    return v0
.end method

.method public greylist systemTermsOfAddressEnabled()Z
    .registers 2

    .line 269
    const/4 v0, 0x1

    return v0
.end method

.method public greylist uidImportanceListenerForUids()Z
    .registers 2

    .line 276
    const/4 v0, 0x0

    return v0
.end method

.method public greylist updateRankingTime()Z
    .registers 2

    .line 283
    const/4 v0, 0x0

    return v0
.end method

.method public greylist visitPersonUri()Z
    .registers 2

    .line 290
    const/4 v0, 0x0

    return v0
.end method
