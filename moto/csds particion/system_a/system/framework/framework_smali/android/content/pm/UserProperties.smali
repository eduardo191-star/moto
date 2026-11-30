.class public final Landroid/content/pm/UserProperties;
.super Ljava/lang/Object;
.source "UserProperties.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/content/pm/UserProperties$Builder;,
        Landroid/content/pm/UserProperties$ProfileApiVisibility;,
        Landroid/content/pm/UserProperties$CrossProfileContentSharingStrategy;,
        Landroid/content/pm/UserProperties$ShowInSharingSurfaces;,
        Landroid/content/pm/UserProperties$ShowInQuietMode;,
        Landroid/content/pm/UserProperties$CrossProfileIntentResolutionStrategy;,
        Landroid/content/pm/UserProperties$CrossProfileIntentFilterAccessControlLevel;,
        Landroid/content/pm/UserProperties$InheritDevicePolicy;,
        Landroid/content/pm/UserProperties$ShowInSettings;,
        Landroid/content/pm/UserProperties$ShowInLauncher;,
        Landroid/content/pm/UserProperties$PropertyIndex;
    }
.end annotation


# static fields
.field private static final blacklist ATTR_ALLOW_STOPPING_USER_WITH_DELAYED_LOCKING:Ljava/lang/String; = "allowStoppingUserWithDelayedLocking"

.field private static final blacklist ATTR_ALWAYS_VISIBLE:Ljava/lang/String; = "alwaysVisible"

.field private static final blacklist ATTR_AUTH_ALWAYS_REQUIRED_TO_DISABLE_QUIET_MODE:Ljava/lang/String; = "authAlwaysRequiredToDisableQuietMode"

.field private static final blacklist ATTR_CREDENTIAL_SHAREABLE_WITH_PARENT:Ljava/lang/String; = "credentialShareableWithParent"

.field private static final blacklist ATTR_CROSS_PROFILE_CONTENT_SHARING_STRATEGY:Ljava/lang/String; = "crossProfileContentSharingStrategy"

.field private static final blacklist ATTR_CROSS_PROFILE_INTENT_FILTER_ACCESS_CONTROL:Ljava/lang/String; = "crossProfileIntentFilterAccessControl"

.field private static final blacklist ATTR_CROSS_PROFILE_INTENT_RESOLUTION_STRATEGY:Ljava/lang/String; = "crossProfileIntentResolutionStrategy"

.field private static final blacklist ATTR_DELETE_APP_WITH_PARENT:Ljava/lang/String; = "deleteAppWithParent"

.field private static final blacklist ATTR_INHERIT_DEVICE_POLICY:Ljava/lang/String; = "inheritDevicePolicy"

.field private static final blacklist ATTR_MEDIA_SHARED_WITH_PARENT:Ljava/lang/String; = "mediaSharedWithParent"

.field private static final blacklist ATTR_PROFILE_API_VISIBILITY:Ljava/lang/String; = "profileApiVisibility"

.field private static final blacklist ATTR_SHOW_IN_LAUNCHER:Ljava/lang/String; = "showInLauncher"

.field private static final blacklist ATTR_SHOW_IN_QUIET_MODE:Ljava/lang/String; = "showInQuietMode"

.field private static final blacklist ATTR_SHOW_IN_SETTINGS:Ljava/lang/String; = "showInSettings"

.field private static final blacklist ATTR_SHOW_IN_SHARING_SURFACES:Ljava/lang/String; = "showInSharingSurfaces"

.field private static final blacklist ATTR_START_WITH_PARENT:Ljava/lang/String; = "startWithParent"

.field private static final blacklist ATTR_UPDATE_CROSS_PROFILE_INTENT_FILTERS_ON_OTA:Ljava/lang/String; = "updateCrossProfileIntentFiltersOnOTA"

.field private static final blacklist ATTR_USE_PARENTS_CONTACTS:Ljava/lang/String; = "useParentsContacts"

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/content/pm/UserProperties;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist CROSS_PROFILE_CONTENT_SHARING_DELEGATE_FROM_PARENT:I = 0x1

.field public static final whitelist CROSS_PROFILE_CONTENT_SHARING_NO_DELEGATION:I = 0x0

.field public static final whitelist CROSS_PROFILE_CONTENT_SHARING_UNKNOWN:I = -0x1

.field public static final blacklist CROSS_PROFILE_INTENT_FILTER_ACCESS_LEVEL_ALL:I = 0x0

.field public static final blacklist CROSS_PROFILE_INTENT_FILTER_ACCESS_LEVEL_SYSTEM:I = 0xa

.field public static final blacklist CROSS_PROFILE_INTENT_FILTER_ACCESS_LEVEL_SYSTEM_ADD_ONLY:I = 0x14

.field public static final blacklist CROSS_PROFILE_INTENT_RESOLUTION_STRATEGY_DEFAULT:I = 0x0

.field public static final blacklist CROSS_PROFILE_INTENT_RESOLUTION_STRATEGY_NO_FILTERING:I = 0x1

.field private static final blacklist INDEX_ALLOW_STOPPING_USER_WITH_DELAYED_LOCKING:I = 0x10

.field private static final blacklist INDEX_ALWAYS_VISIBLE:I = 0xb

.field private static final blacklist INDEX_AUTH_ALWAYS_REQUIRED_TO_DISABLE_QUIET_MODE:I = 0xd

.field private static final blacklist INDEX_CREDENTIAL_SHAREABLE_WITH_PARENT:I = 0x9

.field private static final blacklist INDEX_CROSS_PROFILE_CONTENT_SHARING_STRATEGY:I = 0xf

.field private static final blacklist INDEX_CROSS_PROFILE_INTENT_FILTER_ACCESS_CONTROL:I = 0x6

.field private static final blacklist INDEX_CROSS_PROFILE_INTENT_RESOLUTION_STRATEGY:I = 0x7

.field private static final blacklist INDEX_DELETE_APP_WITH_PARENT:I = 0xa

.field private static final blacklist INDEX_INHERIT_DEVICE_POLICY:I = 0x3

.field private static final blacklist INDEX_ITEMS_RESTRICTED_ON_HOME_SCREEN:I = 0x12

.field private static final blacklist INDEX_MEDIA_SHARED_WITH_PARENT:I = 0x8

.field private static final blacklist INDEX_PROFILE_API_VISIBILITY:I = 0x11

.field private static final blacklist INDEX_SHOW_IN_LAUNCHER:I = 0x0

.field private static final blacklist INDEX_SHOW_IN_QUIET_MODE:I = 0xc

.field private static final blacklist INDEX_SHOW_IN_SETTINGS:I = 0x2

.field private static final blacklist INDEX_SHOW_IN_SHARING_SURFACES:I = 0xe

.field private static final blacklist INDEX_START_WITH_PARENT:I = 0x1

.field private static final blacklist INDEX_UPDATE_CROSS_PROFILE_INTENT_FILTERS_ON_OTA:I = 0x5

.field private static final blacklist INDEX_USE_PARENTS_CONTACTS:I = 0x4

.field public static final blacklist INHERIT_DEVICE_POLICY_FROM_PARENT:I = 0x1

.field public static final blacklist INHERIT_DEVICE_POLICY_NO:I = 0x0

.field private static final blacklist ITEMS_RESTRICTED_ON_HOME_SCREEN:Ljava/lang/String; = "itemsRestrictedOnHomeScreen"

.field private static final blacklist LOG_TAG:Ljava/lang/String;

.field public static final blacklist PROFILE_API_VISIBILITY_HIDDEN:I = 0x1

.field public static final blacklist PROFILE_API_VISIBILITY_UNKNOWN:I = -0x1

.field public static final blacklist PROFILE_API_VISIBILITY_VISIBLE:I = 0x0

.field public static final blacklist SHOW_IN_LAUNCHER_NO:I = 0x2

.field public static final blacklist SHOW_IN_LAUNCHER_SEPARATE:I = 0x1

.field public static final blacklist SHOW_IN_LAUNCHER_UNKNOWN:I = -0x1

.field public static final blacklist SHOW_IN_LAUNCHER_WITH_PARENT:I = 0x0

.field public static final whitelist SHOW_IN_QUIET_MODE_DEFAULT:I = 0x2

.field public static final whitelist SHOW_IN_QUIET_MODE_HIDDEN:I = 0x1

.field public static final whitelist SHOW_IN_QUIET_MODE_PAUSED:I = 0x0

.field public static final whitelist SHOW_IN_QUIET_MODE_UNKNOWN:I = -0x1

.field public static final blacklist SHOW_IN_SETTINGS_NO:I = 0x2

.field public static final blacklist SHOW_IN_SETTINGS_SEPARATE:I = 0x1

.field public static final blacklist SHOW_IN_SETTINGS_UNKNOWN:I = -0x1

.field public static final blacklist SHOW_IN_SETTINGS_WITH_PARENT:I = 0x0

.field public static final whitelist SHOW_IN_SHARING_SURFACES_NO:I = 0x2

.field public static final whitelist SHOW_IN_SHARING_SURFACES_SEPARATE:I = 0x1

.field public static final whitelist SHOW_IN_SHARING_SURFACES_UNKNOWN:I = -0x1

.field public static final whitelist SHOW_IN_SHARING_SURFACES_WITH_PARENT:I


# instance fields
.field private blacklist mAllowStoppingUserWithDelayedLocking:Z

.field private blacklist mAlwaysVisible:Z

.field private blacklist mAuthAlwaysRequiredToDisableQuietMode:Z

.field private blacklist mCredentialShareableWithParent:Z

.field private blacklist mCrossProfileContentSharingStrategy:I

.field private blacklist mCrossProfileIntentFilterAccessControl:I

.field private blacklist mCrossProfileIntentResolutionStrategy:I

.field private final blacklist mDefaultProperties:Landroid/content/pm/UserProperties;

.field private blacklist mDeleteAppWithParent:Z

.field private blacklist mInheritDevicePolicy:I

.field private blacklist mItemsRestrictedOnHomeScreen:Z

.field private blacklist mMediaSharedWithParent:Z

.field private blacklist mProfileApiVisibility:I

.field private blacklist mPropertiesPresent:J

.field private blacklist mShowInLauncher:I

.field private blacklist mShowInQuietMode:I

.field private blacklist mShowInSettings:I

.field private blacklist mShowInSharingSurfaces:I

.field private blacklist mStartWithParent:Z

.field private blacklist mUpdateCrossProfileIntentFiltersOnOTA:Z

.field private blacklist mUseParentsContacts:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    const-class v0, Landroid/content/pm/UserProperties;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/content/pm/UserProperties;->LOG_TAG:Ljava/lang/String;

    .line 1356
    new-instance v0, Landroid/content/pm/UserProperties$1;

    invoke-direct {v0}, Landroid/content/pm/UserProperties$1;-><init>()V

    sput-object v0, Landroid/content/pm/UserProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IZIIIIZZIIZZZZZZIIZ)V
    .registers 36
    .param p1, "showInLauncher"    # I
    .param p2, "startWithParent"    # Z
    .param p3, "showInSettings"    # I
    .param p4, "showInQuietMode"    # I
    .param p5, "showInSharingSurfaces"    # I
    .param p6, "inheritDevicePolicy"    # I
    .param p7, "useParentsContacts"    # Z
    .param p8, "updateCrossProfileIntentFiltersOnOTA"    # Z
    .param p9, "crossProfileIntentFilterAccessControl"    # I
    .param p10, "crossProfileIntentResolutionStrategy"    # I
    .param p11, "mediaSharedWithParent"    # Z
    .param p12, "credentialShareableWithParent"    # Z
    .param p13, "authAlwaysRequiredToDisableQuietMode"    # Z
    .param p14, "allowStoppingUserWithDelayedLocking"    # Z
    .param p15, "deleteAppWithParent"    # Z
    .param p16, "alwaysVisible"    # Z
    .param p17, "crossProfileContentSharingStrategy"    # I
    .param p18, "profileApiVisibility"    # I
    .param p19, "itemsRestrictedOnHomeScreen"    # Z

    .line 1622
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 1623
    const/4 v1, 0x0

    iput-object v1, v0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    .line 1624
    invoke-virtual/range {p0 .. p1}, Landroid/content/pm/UserProperties;->setShowInLauncher(I)V

    .line 1625
    move/from16 v1, p2

    invoke-virtual {v0, v1}, Landroid/content/pm/UserProperties;->setStartWithParent(Z)V

    .line 1626
    move/from16 v2, p3

    invoke-virtual {v0, v2}, Landroid/content/pm/UserProperties;->setShowInSettings(I)V

    .line 1627
    move/from16 v3, p4

    invoke-virtual {v0, v3}, Landroid/content/pm/UserProperties;->setShowInQuietMode(I)V

    .line 1628
    move/from16 v4, p5

    invoke-virtual {v0, v4}, Landroid/content/pm/UserProperties;->setShowInSharingSurfaces(I)V

    .line 1629
    move/from16 v5, p6

    invoke-virtual {v0, v5}, Landroid/content/pm/UserProperties;->setInheritDevicePolicy(I)V

    .line 1630
    move/from16 v6, p7

    invoke-virtual {v0, v6}, Landroid/content/pm/UserProperties;->setUseParentsContacts(Z)V

    .line 1631
    move/from16 v7, p8

    invoke-virtual {v0, v7}, Landroid/content/pm/UserProperties;->setUpdateCrossProfileIntentFiltersOnOTA(Z)V

    .line 1632
    move/from16 v8, p9

    invoke-virtual {v0, v8}, Landroid/content/pm/UserProperties;->setCrossProfileIntentFilterAccessControl(I)V

    .line 1633
    move/from16 v9, p10

    invoke-virtual {v0, v9}, Landroid/content/pm/UserProperties;->setCrossProfileIntentResolutionStrategy(I)V

    .line 1634
    move/from16 v10, p11

    invoke-virtual {v0, v10}, Landroid/content/pm/UserProperties;->setMediaSharedWithParent(Z)V

    .line 1635
    move/from16 v11, p12

    invoke-virtual {v0, v11}, Landroid/content/pm/UserProperties;->setCredentialShareableWithParent(Z)V

    .line 1636
    move/from16 v12, p13

    invoke-virtual {v0, v12}, Landroid/content/pm/UserProperties;->setAuthAlwaysRequiredToDisableQuietMode(Z)V

    .line 1638
    move/from16 v13, p14

    invoke-virtual {v0, v13}, Landroid/content/pm/UserProperties;->setAllowStoppingUserWithDelayedLocking(Z)V

    .line 1639
    move/from16 v14, p15

    invoke-virtual {v0, v14}, Landroid/content/pm/UserProperties;->setDeleteAppWithParent(Z)V

    .line 1640
    move/from16 v15, p16

    invoke-virtual {v0, v15}, Landroid/content/pm/UserProperties;->setAlwaysVisible(Z)V

    .line 1641
    move/from16 v1, p17

    invoke-virtual {v0, v1}, Landroid/content/pm/UserProperties;->setCrossProfileContentSharingStrategy(I)V

    .line 1642
    move/from16 v1, p18

    invoke-virtual {v0, v1}, Landroid/content/pm/UserProperties;->setProfileApiVisibility(I)V

    .line 1643
    move/from16 v1, p19

    invoke-virtual {v0, v1}, Landroid/content/pm/UserProperties;->setItemsRestrictedOnHomeScreen(Z)V

    .line 1644
    return-void
.end method

.method synthetic constructor blacklist <init>(IZIIIIZZIIZZZZZZIIZLandroid/content/pm/UserProperties-IA;)V
    .registers 21

    invoke-direct/range {p0 .. p19}, Landroid/content/pm/UserProperties;-><init>(IZIIIIZZIIZZZZZZIIZ)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/pm/UserProperties;)V
    .registers 4
    .param p1, "defaultProperties"    # Landroid/content/pm/UserProperties;

    .line 504
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 505
    iput-object p1, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    .line 506
    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 507
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/pm/UserProperties;ZZZ)V
    .registers 7
    .param p1, "orig"    # Landroid/content/pm/UserProperties;
    .param p2, "exposeAllFields"    # Z
    .param p3, "hasManagePermission"    # Z
    .param p4, "hasQueryOrManagePermission"    # Z

    .line 519
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 521
    iget-object v0, p1, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_9b

    .line 525
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    .line 529
    if-eqz p2, :cond_49

    .line 531
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getStartWithParent()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setStartWithParent(Z)V

    .line 532
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getInheritDevicePolicy()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setInheritDevicePolicy(I)V

    .line 533
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getUpdateCrossProfileIntentFiltersOnOTA()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setUpdateCrossProfileIntentFiltersOnOTA(Z)V

    .line 534
    nop

    .line 535
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getCrossProfileIntentFilterAccessControl()I

    move-result v0

    .line 534
    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setCrossProfileIntentFilterAccessControl(I)V

    .line 536
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getCrossProfileIntentResolutionStrategy()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setCrossProfileIntentResolutionStrategy(I)V

    .line 537
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getDeleteAppWithParent()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setDeleteAppWithParent(Z)V

    .line 538
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getAlwaysVisible()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setAlwaysVisible(Z)V

    .line 539
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getAllowStoppingUserWithDelayedLocking()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setAllowStoppingUserWithDelayedLocking(Z)V

    .line 541
    :cond_49
    if-eqz p3, :cond_61

    .line 543
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getShowInSettings()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setShowInSettings(I)V

    .line 544
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getUseParentsContacts()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setUseParentsContacts(Z)V

    .line 545
    nop

    .line 546
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->isAuthAlwaysRequiredToDisableQuietMode()Z

    move-result v0

    .line 545
    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setAuthAlwaysRequiredToDisableQuietMode(Z)V

    .line 548
    :cond_61
    nop

    .line 552
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getShowInLauncher()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setShowInLauncher(I)V

    .line 553
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->isMediaSharedWithParent()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setMediaSharedWithParent(Z)V

    .line 554
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->isCredentialShareableWithParent()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setCredentialShareableWithParent(Z)V

    .line 555
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getShowInQuietMode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setShowInQuietMode(I)V

    .line 556
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getShowInSharingSurfaces()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setShowInSharingSurfaces(I)V

    .line 557
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getCrossProfileContentSharingStrategy()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setCrossProfileContentSharingStrategy(I)V

    .line 558
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->getProfileApiVisibility()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setProfileApiVisibility(I)V

    .line 559
    invoke-virtual {p1}, Landroid/content/pm/UserProperties;->areItemsRestrictedOnHomeScreen()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/pm/UserProperties;->setItemsRestrictedOnHomeScreen(Z)V

    .line 560
    return-void

    .line 522
    :cond_9b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Attempting to copy a non-original UserProperties."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "source"    # Landroid/os/Parcel;

    .line 1326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 1327
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    .line 1329
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 1330
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    .line 1331
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    .line 1332
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    .line 1333
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    .line 1334
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    .line 1335
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    .line 1336
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    .line 1337
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    .line 1338
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    .line 1339
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    .line 1340
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    .line 1341
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    .line 1342
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    .line 1343
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    .line 1344
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    .line 1345
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    .line 1346
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    .line 1347
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    .line 1348
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    .line 1349
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/content/pm/UserProperties-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/content/pm/UserProperties;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/modules/utils/TypedXmlPullParser;Landroid/content/pm/UserProperties;)V
    .registers 3
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p2, "defaultUserPropertiesReference"    # Landroid/content/pm/UserProperties;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1131
    invoke-direct {p0, p2}, Landroid/content/pm/UserProperties;-><init>(Landroid/content/pm/UserProperties;)V

    .line 1132
    invoke-virtual {p0, p1}, Landroid/content/pm/UserProperties;->updateFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)V

    .line 1133
    return-void
.end method

.method private blacklist isPresent(J)Z
    .registers 8
    .param p1, "index"    # J

    .line 569
    iget-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    const-wide/16 v2, 0x1

    long-to-int v4, p1

    shl-long/2addr v2, v4

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method private blacklist setPresent(J)V
    .registers 8
    .param p1, "index"    # J

    .line 574
    iget-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    const-wide/16 v2, 0x1

    long-to-int v4, p1

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 575
    return-void
.end method


# virtual methods
.method public blacklist areItemsRestrictedOnHomeScreen()Z
    .registers 3

    .line 1037
    const-wide/16 v0, 0x12

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1038
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    return v0

    .line 1040
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 1041
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    return v0

    .line 1043
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query mItemsRestrictedOnHomeScreen"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 1353
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAllowStoppingUserWithDelayedLocking()Z
    .registers 3

    .line 900
    const-wide/16 v0, 0x10

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 901
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    return v0

    .line 903
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 904
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    return v0

    .line 906
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query allowStoppingUserWithDelayedLocking"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getAlwaysVisible()Z
    .registers 3

    .line 732
    const-wide/16 v0, 0xb

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    return v0

    .line 733
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    return v0

    .line 734
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query alwaysVisible"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getCrossProfileContentSharingStrategy()I
    .registers 3

    .line 983
    const-wide/16 v0, 0xf

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 984
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    return v0

    .line 986
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 987
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    return v0

    .line 989
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query crossProfileContentSharingStrategy"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getCrossProfileIntentFilterAccessControl()I
    .registers 3

    .line 922
    const-wide/16 v0, 0x6

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 923
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    return v0

    .line 925
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 926
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    return v0

    .line 928
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query crossProfileIntentFilterAccessControl"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getCrossProfileIntentResolutionStrategy()I
    .registers 3

    .line 950
    const-wide/16 v0, 0x7

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 951
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    return v0

    .line 953
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 954
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    return v0

    .line 956
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query crossProfileIntentResolutionStrategy"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getDeleteAppWithParent()Z
    .registers 3

    .line 714
    const-wide/16 v0, 0xa

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    return v0

    .line 715
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    return v0

    .line 716
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query deleteAppWithParent"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getInheritDevicePolicy()I
    .registers 3

    .line 753
    const-wide/16 v0, 0x3

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    return v0

    .line 754
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    return v0

    .line 755
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query inheritDevicePolicy"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getProfileApiVisibility()I
    .registers 3

    .line 1009
    const-wide/16 v0, 0x11

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    return v0

    .line 1010
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    return v0

    .line 1011
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query profileApiVisibility"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getPropertiesPresent()J
    .registers 3

    .line 580
    iget-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    return-wide v0
.end method

.method public blacklist getShowInLauncher()I
    .registers 3

    .line 597
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    return v0

    .line 598
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    return v0

    .line 599
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query showInLauncher"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getShowInQuietMode()I
    .registers 3

    .line 654
    const-wide/16 v0, 0xc

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    return v0

    .line 655
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    return v0

    .line 656
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query ShowInQuietMode"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getShowInSettings()I
    .registers 3

    .line 624
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    return v0

    .line 625
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    return v0

    .line 626
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query mShowInSettings"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getShowInSharingSurfaces()I
    .registers 3

    .line 678
    const-wide/16 v0, 0xe

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    return v0

    .line 679
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget v0, v0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    return v0

    .line 680
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query ShowInSharingSurfaces"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getStartWithParent()Z
    .registers 3

    .line 696
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    return v0

    .line 697
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    return v0

    .line 698
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query startWithParent"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUpdateCrossProfileIntentFiltersOnOTA()Z
    .registers 3

    .line 803
    const-wide/16 v0, 0x5

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 804
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    return v0

    .line 806
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 807
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    return v0

    .line 809
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query updateCrossProfileIntentFiltersOnOTA"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUseParentsContacts()Z
    .registers 3

    .line 781
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    return v0

    .line 782
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    return v0

    .line 783
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query useParentsContacts"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isAuthAlwaysRequiredToDisableQuietMode()Z
    .registers 3

    .line 867
    const-wide/16 v0, 0xd

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 868
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    return v0

    .line 870
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    .line 871
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    return v0

    .line 873
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query authAlwaysRequiredToDisableQuietMode"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist isCredentialShareableWithParent()Z
    .registers 3

    .line 844
    const-wide/16 v0, 0x9

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 845
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    return v0

    .line 847
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    return v0

    .line 848
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query credentialShareableWithParent"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist isMediaSharedWithParent()Z
    .registers 3

    .line 828
    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    return v0

    .line 829
    :cond_b
    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/content/pm/UserProperties;->mDefaultProperties:Landroid/content/pm/UserProperties;

    iget-boolean v0, v0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    return v0

    .line 830
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You don\'t have permission to query mediaSharedWithParent"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist println(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1089
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "UserProperties:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mPropertiesPresent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1091
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mShowInLauncher="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getShowInLauncher()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1092
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mStartWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getStartWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1093
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mShowInSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getShowInSettings()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1094
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mInheritDevicePolicy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getInheritDevicePolicy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1095
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mUseParentsContacts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getUseParentsContacts()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mUpdateCrossProfileIntentFiltersOnOTA="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1097
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getUpdateCrossProfileIntentFiltersOnOTA()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1096
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1098
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mCrossProfileIntentFilterAccessControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1099
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileIntentFilterAccessControl()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1098
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mCrossProfileIntentResolutionStrategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1101
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileIntentResolutionStrategy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1100
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mMediaSharedWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isMediaSharedWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mCredentialShareableWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1104
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isCredentialShareableWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1103
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mAuthAlwaysRequiredToDisableQuietMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1106
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isAuthAlwaysRequiredToDisableQuietMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1105
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mAllowStoppingUserWithDelayedLocking="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1108
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getAllowStoppingUserWithDelayedLocking()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1107
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mDeleteAppWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getDeleteAppWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mAlwaysVisible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getAlwaysVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mCrossProfileContentSharingStrategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1112
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileContentSharingStrategy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1111
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mProfileApiVisibility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getProfileApiVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    mItemsRestrictedOnHomeScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->areItemsRestrictedOnHomeScreen()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1115
    return-void
.end method

.method public blacklist setAllowStoppingUserWithDelayedLocking(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 911
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    .line 912
    const-wide/16 v0, 0x10

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 913
    return-void
.end method

.method public blacklist setAlwaysVisible(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 738
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    .line 739
    const-wide/16 v0, 0xb

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 740
    return-void
.end method

.method public blacklist setAuthAlwaysRequiredToDisableQuietMode(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 878
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    .line 879
    const-wide/16 v0, 0xd

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 880
    return-void
.end method

.method public blacklist setCredentialShareableWithParent(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 853
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    .line 854
    const-wide/16 v0, 0x9

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 855
    return-void
.end method

.method public blacklist setCrossProfileContentSharingStrategy(I)V
    .registers 4
    .param p1, "val"    # I

    .line 996
    iput p1, p0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    .line 997
    const-wide/16 v0, 0xf

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 998
    return-void
.end method

.method public blacklist setCrossProfileIntentFilterAccessControl(I)V
    .registers 4
    .param p1, "val"    # I

    .line 938
    iput p1, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    .line 939
    const-wide/16 v0, 0x6

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 940
    return-void
.end method

.method public blacklist setCrossProfileIntentResolutionStrategy(I)V
    .registers 4
    .param p1, "val"    # I

    .line 963
    iput p1, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    .line 964
    const-wide/16 v0, 0x7

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 965
    return-void
.end method

.method public blacklist setDeleteAppWithParent(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 720
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    .line 721
    const-wide/16 v0, 0xa

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 722
    return-void
.end method

.method public blacklist setInheritDevicePolicy(I)V
    .registers 4
    .param p1, "val"    # I

    .line 759
    iput p1, p0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    .line 760
    const-wide/16 v0, 0x3

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 761
    return-void
.end method

.method public blacklist setItemsRestrictedOnHomeScreen(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 1048
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    .line 1049
    const-wide/16 v0, 0x12

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 1050
    return-void
.end method

.method public blacklist setMediaSharedWithParent(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 834
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    .line 835
    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 836
    return-void
.end method

.method public blacklist setProfileApiVisibility(I)V
    .registers 4
    .param p1, "profileApiVisibility"    # I

    .line 1016
    iput p1, p0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    .line 1017
    const-wide/16 v0, 0x11

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 1018
    return-void
.end method

.method public blacklist setShowInLauncher(I)V
    .registers 4
    .param p1, "val"    # I

    .line 603
    iput p1, p0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    .line 604
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 605
    return-void
.end method

.method public blacklist setShowInQuietMode(I)V
    .registers 4
    .param p1, "showInQuietMode"    # I

    .line 661
    iput p1, p0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    .line 662
    const-wide/16 v0, 0xc

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 663
    return-void
.end method

.method public blacklist setShowInSettings(I)V
    .registers 4
    .param p1, "val"    # I

    .line 630
    iput p1, p0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    .line 631
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 632
    return-void
.end method

.method public blacklist setShowInSharingSurfaces(I)V
    .registers 4
    .param p1, "showInSharingSurfaces"    # I

    .line 685
    iput p1, p0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    .line 686
    const-wide/16 v0, 0xe

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 687
    return-void
.end method

.method public blacklist setStartWithParent(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 702
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    .line 703
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 704
    return-void
.end method

.method public blacklist setUpdateCrossProfileIntentFiltersOnOTA(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 814
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    .line 815
    const-wide/16 v0, 0x5

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 816
    return-void
.end method

.method public blacklist setUseParentsContacts(Z)V
    .registers 4
    .param p1, "val"    # Z

    .line 787
    iput-boolean p1, p0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    .line 788
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->setPresent(J)V

    .line 789
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 1056
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserProperties{mPropertiesPresent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    .line 1057
    invoke-static {v1, v2}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mShowInLauncher="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1058
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getShowInLauncher()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mStartWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1059
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getStartWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mShowInSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1060
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getShowInSettings()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mInheritDevicePolicy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1061
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getInheritDevicePolicy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUseParentsContacts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1062
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getUseParentsContacts()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUpdateCrossProfileIntentFiltersOnOTA="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1064
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getUpdateCrossProfileIntentFiltersOnOTA()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCrossProfileIntentFilterAccessControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1066
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileIntentFilterAccessControl()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCrossProfileIntentResolutionStrategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1068
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileIntentResolutionStrategy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMediaSharedWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1069
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isMediaSharedWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCredentialShareableWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1070
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isCredentialShareableWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAuthAlwaysRequiredToDisableQuietMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1072
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->isAuthAlwaysRequiredToDisableQuietMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAllowStoppingUserWithDelayedLocking="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1074
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getAllowStoppingUserWithDelayedLocking()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDeleteAppWithParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1075
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getDeleteAppWithParent()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAlwaysVisible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1076
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getAlwaysVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCrossProfileContentSharingStrategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1077
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getCrossProfileContentSharingStrategy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mProfileApiVisibility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1078
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->getProfileApiVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mItemsRestrictedOnHomeScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1079
    invoke-virtual {p0}, Landroid/content/pm/UserProperties;->areItemsRestrictedOnHomeScreen()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1056
    return-object v0
.end method

.method public blacklist updateFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)V
    .registers 8
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1144
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeCount()I

    move-result v0

    .line 1145
    .local v0, "attributeCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_1b1

    .line 1146
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 1147
    .local v2, "attributeName":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_1b2

    :cond_12
    goto/16 :goto_f1

    :sswitch_14
    const-string v3, "crossProfileIntentResolutionStrategy"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x9

    goto/16 :goto_f2

    :sswitch_20
    const-string/jumbo v3, "showInQuietMode"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x3

    goto/16 :goto_f2

    :sswitch_2c
    const-string/jumbo v3, "itemsRestrictedOnHomeScreen"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x12

    goto/16 :goto_f2

    :sswitch_39
    const-string/jumbo v3, "showInSharingSurfaces"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x4

    goto/16 :goto_f2

    :sswitch_45
    const-string v3, "authAlwaysRequiredToDisableQuietMode"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xc

    goto/16 :goto_f2

    :sswitch_51
    const-string/jumbo v3, "useParentsContacts"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x6

    goto/16 :goto_f2

    :sswitch_5d
    const-string v3, "inheritDevicePolicy"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x5

    goto/16 :goto_f2

    :sswitch_68
    const-string v3, "credentialShareableWithParent"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xb

    goto/16 :goto_f2

    :sswitch_74
    const-string/jumbo v3, "showInLauncher"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x0

    goto/16 :goto_f2

    :sswitch_80
    const-string/jumbo v3, "startWithParent"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    goto/16 :goto_f2

    :sswitch_8c
    const-string v3, "allowStoppingUserWithDelayedLocking"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xd

    goto :goto_f2

    :sswitch_97
    const-string/jumbo v3, "mediaSharedWithParent"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xa

    goto :goto_f2

    :sswitch_a3
    const-string v3, "crossProfileIntentFilterAccessControl"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x8

    goto :goto_f2

    :sswitch_ae
    const-string/jumbo v3, "updateCrossProfileIntentFiltersOnOTA"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x7

    goto :goto_f2

    :sswitch_b9
    const-string v3, "deleteAppWithParent"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xe

    goto :goto_f2

    :sswitch_c4
    const-string/jumbo v3, "profileApiVisibility"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x11

    goto :goto_f2

    :sswitch_d0
    const-string v3, "alwaysVisible"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0xf

    goto :goto_f2

    :sswitch_db
    const-string/jumbo v3, "showInSettings"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x2

    goto :goto_f2

    :sswitch_e6
    const-string v3, "crossProfileContentSharingStrategy"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x10

    goto :goto_f2

    :goto_f1
    const/4 v3, -0x1

    :goto_f2
    packed-switch v3, :pswitch_data_200

    .line 1206
    sget-object v3, Landroid/content/pm/UserProperties;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skipping unknown property "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1ad

    .line 1203
    :pswitch_10f
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setItemsRestrictedOnHomeScreen(Z)V

    .line 1204
    goto/16 :goto_1ad

    .line 1200
    :pswitch_118
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setProfileApiVisibility(I)V

    .line 1201
    goto/16 :goto_1ad

    .line 1197
    :pswitch_121
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setCrossProfileContentSharingStrategy(I)V

    .line 1198
    goto/16 :goto_1ad

    .line 1194
    :pswitch_12a
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setAlwaysVisible(Z)V

    .line 1195
    goto/16 :goto_1ad

    .line 1191
    :pswitch_133
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setDeleteAppWithParent(Z)V

    .line 1192
    goto/16 :goto_1ad

    .line 1188
    :pswitch_13c
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setAllowStoppingUserWithDelayedLocking(Z)V

    .line 1189
    goto/16 :goto_1ad

    .line 1185
    :pswitch_145
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setAuthAlwaysRequiredToDisableQuietMode(Z)V

    .line 1186
    goto :goto_1ad

    .line 1182
    :pswitch_14d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setCredentialShareableWithParent(Z)V

    .line 1183
    goto :goto_1ad

    .line 1179
    :pswitch_155
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setMediaSharedWithParent(Z)V

    .line 1180
    goto :goto_1ad

    .line 1176
    :pswitch_15d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setCrossProfileIntentResolutionStrategy(I)V

    .line 1177
    goto :goto_1ad

    .line 1173
    :pswitch_165
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setCrossProfileIntentFilterAccessControl(I)V

    .line 1174
    goto :goto_1ad

    .line 1170
    :pswitch_16d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setUpdateCrossProfileIntentFiltersOnOTA(Z)V

    .line 1171
    goto :goto_1ad

    .line 1167
    :pswitch_175
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setUseParentsContacts(Z)V

    .line 1168
    goto :goto_1ad

    .line 1164
    :pswitch_17d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setInheritDevicePolicy(I)V

    .line 1165
    goto :goto_1ad

    .line 1161
    :pswitch_185
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setShowInSharingSurfaces(I)V

    .line 1162
    goto :goto_1ad

    .line 1158
    :pswitch_18d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setShowInQuietMode(I)V

    .line 1159
    goto :goto_1ad

    .line 1155
    :pswitch_195
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setShowInSettings(I)V

    .line 1156
    goto :goto_1ad

    .line 1152
    :pswitch_19d
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(I)Z

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setStartWithParent(Z)V

    .line 1153
    goto :goto_1ad

    .line 1149
    :pswitch_1a5
    invoke-interface {p1, v1}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/pm/UserProperties;->setShowInLauncher(I)V

    .line 1150
    nop

    .line 1145
    .end local v2    # "attributeName":Ljava/lang/String;
    :goto_1ad
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5

    .line 1209
    .end local v1    # "i":I
    :cond_1b1
    return-void

    :sswitch_data_1b2
    .sparse-switch
        -0x67c160a1 -> :sswitch_e6
        -0x6017e8bb -> :sswitch_db
        -0x5dbba89d -> :sswitch_d0
        -0x412b3e5d -> :sswitch_c4
        -0x3e0e2dda -> :sswitch_b9
        -0x37ba4d70 -> :sswitch_ae
        -0x323422c4 -> :sswitch_a3
        -0x25610ca7 -> :sswitch_97
        -0x20ec981d -> :sswitch_8c
        -0x12e678ee -> :sswitch_80
        -0x97b953e -> :sswitch_74
        0x198cd9d2 -> :sswitch_68
        0x1d3e5bc3 -> :sswitch_5d
        0x22e30bf5 -> :sswitch_51
        0x378721c0 -> :sswitch_45
        0x41b49d00 -> :sswitch_39
        0x4d618d45 -> :sswitch_2c
        0x53b3a315 -> :sswitch_20
        0x7c24f264 -> :sswitch_14
    .end sparse-switch

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_1a5
        :pswitch_19d
        :pswitch_195
        :pswitch_18d
        :pswitch_185
        :pswitch_17d
        :pswitch_175
        :pswitch_16d
        :pswitch_165
        :pswitch_15d
        :pswitch_155
        :pswitch_14d
        :pswitch_145
        :pswitch_13c
        :pswitch_133
        :pswitch_12a
        :pswitch_121
        :pswitch_118
        :pswitch_10f
    .end packed-switch
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "parcelableFlags"    # I

    .line 1300
    iget-wide v0, p0, Landroid/content/pm/UserProperties;->mPropertiesPresent:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1301
    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1302
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1303
    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1304
    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1305
    iget v0, p0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1306
    iget v0, p0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1307
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1308
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1309
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1310
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1311
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1312
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1313
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1314
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1315
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1316
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1317
    iget v0, p0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1318
    iget v0, p0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1319
    iget-boolean v0, p0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1320
    return-void
.end method

.method public blacklist writeToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    .registers 6
    .param p1, "serializer"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1222
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 1223
    const-string/jumbo v0, "showInLauncher"

    iget v2, p0, Landroid/content/pm/UserProperties;->mShowInLauncher:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1225
    :cond_11
    const-wide/16 v2, 0x1

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1226
    const-string/jumbo v0, "startWithParent"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mStartWithParent:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1228
    :cond_21
    const-wide/16 v2, 0x2

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1229
    const-string/jumbo v0, "showInSettings"

    iget v2, p0, Landroid/content/pm/UserProperties;->mShowInSettings:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1231
    :cond_31
    const-wide/16 v2, 0xc

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1232
    const-string/jumbo v0, "showInQuietMode"

    iget v2, p0, Landroid/content/pm/UserProperties;->mShowInQuietMode:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1235
    :cond_41
    const-wide/16 v2, 0xe

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 1236
    const-string/jumbo v0, "showInSharingSurfaces"

    iget v2, p0, Landroid/content/pm/UserProperties;->mShowInSharingSurfaces:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1238
    :cond_51
    const-wide/16 v2, 0x3

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 1239
    const-string v0, "inheritDevicePolicy"

    iget v2, p0, Landroid/content/pm/UserProperties;->mInheritDevicePolicy:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1242
    :cond_60
    const-wide/16 v2, 0x4

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 1243
    const-string/jumbo v0, "useParentsContacts"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mUseParentsContacts:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1246
    :cond_70
    const-wide/16 v2, 0x5

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 1247
    const-string/jumbo v0, "updateCrossProfileIntentFiltersOnOTA"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1251
    :cond_80
    const-wide/16 v2, 0x6

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 1252
    const-string v0, "crossProfileIntentFilterAccessControl"

    iget v2, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentFilterAccessControl:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1255
    :cond_8f
    const-wide/16 v2, 0x7

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 1256
    const-string v0, "crossProfileIntentResolutionStrategy"

    iget v2, p0, Landroid/content/pm/UserProperties;->mCrossProfileIntentResolutionStrategy:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1259
    :cond_9e
    const-wide/16 v2, 0x8

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 1260
    const-string/jumbo v0, "mediaSharedWithParent"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mMediaSharedWithParent:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1263
    :cond_ae
    const-wide/16 v2, 0x9

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 1264
    const-string v0, "credentialShareableWithParent"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mCredentialShareableWithParent:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1267
    :cond_bd
    const-wide/16 v2, 0xd

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_cc

    .line 1268
    const-string v0, "authAlwaysRequiredToDisableQuietMode"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mAuthAlwaysRequiredToDisableQuietMode:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1271
    :cond_cc
    const-wide/16 v2, 0x10

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 1272
    const-string v0, "allowStoppingUserWithDelayedLocking"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mAllowStoppingUserWithDelayedLocking:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1275
    :cond_db
    const-wide/16 v2, 0xa

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 1276
    const-string v0, "deleteAppWithParent"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mDeleteAppWithParent:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1279
    :cond_ea
    const-wide/16 v2, 0xb

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 1280
    const-string v0, "alwaysVisible"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mAlwaysVisible:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1283
    :cond_f9
    const-wide/16 v2, 0xf

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_108

    .line 1284
    const-string v0, "crossProfileContentSharingStrategy"

    iget v2, p0, Landroid/content/pm/UserProperties;->mCrossProfileContentSharingStrategy:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1287
    :cond_108
    const-wide/16 v2, 0x11

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_118

    .line 1288
    const-string/jumbo v0, "profileApiVisibility"

    iget v2, p0, Landroid/content/pm/UserProperties;->mProfileApiVisibility:I

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 1291
    :cond_118
    const-wide/16 v2, 0x12

    invoke-direct {p0, v2, v3}, Landroid/content/pm/UserProperties;->isPresent(J)Z

    move-result v0

    if-eqz v0, :cond_128

    .line 1292
    const-string/jumbo v0, "itemsRestrictedOnHomeScreen"

    iget-boolean v2, p0, Landroid/content/pm/UserProperties;->mItemsRestrictedOnHomeScreen:Z

    invoke-interface {p1, v1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 1295
    :cond_128
    return-void
.end method
