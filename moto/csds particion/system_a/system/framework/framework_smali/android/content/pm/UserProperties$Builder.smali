.class public final Landroid/content/pm/UserProperties$Builder;
.super Ljava/lang/Object;
.source "UserProperties.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/pm/UserProperties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAllowStoppingUserWithDelayedLocking:Z

.field private blacklist mAlwaysVisible:Z

.field private blacklist mAuthAlwaysRequiredToDisableQuietMode:Z

.field private blacklist mCredentialShareableWithParent:Z

.field private blacklist mCrossProfileContentSharingStrategy:I

.field private blacklist mCrossProfileIntentFilterAccessControl:I

.field private blacklist mCrossProfileIntentResolutionStrategy:I

.field private blacklist mDeleteAppWithParent:Z

.field private blacklist mInheritDevicePolicy:I

.field private blacklist mItemsRestrictedOnHomeScreen:Z

.field private blacklist mMediaSharedWithParent:Z

.field private blacklist mProfileApiVisibility:I

.field private blacklist mShowInLauncher:I

.field private blacklist mShowInQuietMode:I

.field private blacklist mShowInSettings:I

.field private blacklist mShowInSharingSurfaces:I

.field private blacklist mStartWithParent:Z

.field private blacklist mUpdateCrossProfileIntentFiltersOnOTA:Z

.field private blacklist mUseParentsContacts:Z


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 1406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1375
    const/4 v0, 0x0

    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mShowInLauncher:I

    .line 1376
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mStartWithParent:Z

    .line 1377
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mShowInSettings:I

    .line 1378
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mShowInQuietMode:I

    .line 1380
    const/4 v1, 0x1

    iput v1, p0, Landroid/content/pm/UserProperties$Builder;->mShowInSharingSurfaces:I

    .line 1382
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mInheritDevicePolicy:I

    .line 1383
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mUseParentsContacts:Z

    .line 1384
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    .line 1385
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentFilterAccessControl:I

    .line 1388
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentResolutionStrategy:I

    .line 1390
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mMediaSharedWithParent:Z

    .line 1391
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mCredentialShareableWithParent:Z

    .line 1392
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mAuthAlwaysRequiredToDisableQuietMode:Z

    .line 1393
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mAllowStoppingUserWithDelayedLocking:Z

    .line 1394
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mDeleteAppWithParent:Z

    .line 1395
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mAlwaysVisible:Z

    .line 1396
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileContentSharingStrategy:I

    .line 1398
    iput v0, p0, Landroid/content/pm/UserProperties$Builder;->mProfileApiVisibility:I

    .line 1399
    iput-boolean v0, p0, Landroid/content/pm/UserProperties$Builder;->mItemsRestrictedOnHomeScreen:Z

    .line 1406
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/content/pm/UserProperties;
    .registers 25

    .line 1580
    move-object/from16 v0, p0

    new-instance v22, Landroid/content/pm/UserProperties;

    move-object/from16 v1, v22

    iget v2, v0, Landroid/content/pm/UserProperties$Builder;->mShowInLauncher:I

    iget-boolean v3, v0, Landroid/content/pm/UserProperties$Builder;->mStartWithParent:Z

    iget v4, v0, Landroid/content/pm/UserProperties$Builder;->mShowInSettings:I

    iget v5, v0, Landroid/content/pm/UserProperties$Builder;->mShowInQuietMode:I

    iget v6, v0, Landroid/content/pm/UserProperties$Builder;->mShowInSharingSurfaces:I

    iget v7, v0, Landroid/content/pm/UserProperties$Builder;->mInheritDevicePolicy:I

    iget-boolean v8, v0, Landroid/content/pm/UserProperties$Builder;->mUseParentsContacts:Z

    iget-boolean v9, v0, Landroid/content/pm/UserProperties$Builder;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    iget v10, v0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentFilterAccessControl:I

    iget v11, v0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentResolutionStrategy:I

    iget-boolean v12, v0, Landroid/content/pm/UserProperties$Builder;->mMediaSharedWithParent:Z

    iget-boolean v13, v0, Landroid/content/pm/UserProperties$Builder;->mCredentialShareableWithParent:Z

    iget-boolean v14, v0, Landroid/content/pm/UserProperties$Builder;->mAuthAlwaysRequiredToDisableQuietMode:Z

    iget-boolean v15, v0, Landroid/content/pm/UserProperties$Builder;->mAllowStoppingUserWithDelayedLocking:Z

    move-object/from16 v23, v1

    iget-boolean v1, v0, Landroid/content/pm/UserProperties$Builder;->mDeleteAppWithParent:Z

    move/from16 v16, v1

    iget-boolean v1, v0, Landroid/content/pm/UserProperties$Builder;->mAlwaysVisible:Z

    move/from16 v17, v1

    iget v1, v0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileContentSharingStrategy:I

    move/from16 v18, v1

    iget v1, v0, Landroid/content/pm/UserProperties$Builder;->mProfileApiVisibility:I

    move/from16 v19, v1

    iget-boolean v1, v0, Landroid/content/pm/UserProperties$Builder;->mItemsRestrictedOnHomeScreen:Z

    move/from16 v20, v1

    const/16 v21, 0x0

    move-object/from16 v1, v23

    invoke-direct/range {v1 .. v21}, Landroid/content/pm/UserProperties;-><init>(IZIIIIZZIIZZZZZZIIZLandroid/content/pm/UserProperties-IA;)V

    return-object v22
.end method

.method public blacklist setAllowStoppingUserWithDelayedLocking(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "allowStoppingUserWithDelayedLocking"    # Z

    .line 1520
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mAllowStoppingUserWithDelayedLocking:Z

    .line 1522
    return-object p0
.end method

.method public blacklist setAlwaysVisible(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "alwaysVisible"    # Z

    .line 1537
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mAlwaysVisible:Z

    .line 1538
    return-object p0
.end method

.method public blacklist setAuthAlwaysRequiredToDisableQuietMode(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "authAlwaysRequiredToDisableQuietMode"    # Z

    .line 1510
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mAuthAlwaysRequiredToDisableQuietMode:Z

    .line 1512
    return-object p0
.end method

.method public blacklist setCredentialShareableWithParent(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "credentialShareableWithParent"    # Z

    .line 1501
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mCredentialShareableWithParent:Z

    .line 1502
    return-object p0
.end method

.method public blacklist setCrossProfileContentSharingStrategy(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "crossProfileContentSharingStrategy"    # I

    .line 1550
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileContentSharingStrategy:I

    .line 1551
    return-object p0
.end method

.method public blacklist setCrossProfileIntentFilterAccessControl(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "crossProfileIntentFilterAccessControl"    # I

    .line 1480
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentFilterAccessControl:I

    .line 1481
    return-object p0
.end method

.method public blacklist setCrossProfileIntentResolutionStrategy(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "crossProfileIntentResolutionStrategy"    # I

    .line 1489
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mCrossProfileIntentResolutionStrategy:I

    .line 1490
    return-object p0
.end method

.method public blacklist setDeleteAppWithParent(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "deleteAppWithParent"    # Z

    .line 1529
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mDeleteAppWithParent:Z

    .line 1530
    return-object p0
.end method

.method public blacklist setInheritDevicePolicy(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "inheritRestrictionsDevicePolicy"    # I

    .line 1455
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mInheritDevicePolicy:I

    .line 1456
    return-object p0
.end method

.method public blacklist setItemsRestrictedOnHomeScreen(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "itemsRestrictedOnHomeScreen"    # Z

    .line 1569
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mItemsRestrictedOnHomeScreen:Z

    .line 1570
    return-object p0
.end method

.method public blacklist setMediaSharedWithParent(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "mediaSharedWithParent"    # Z

    .line 1495
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mMediaSharedWithParent:Z

    .line 1496
    return-object p0
.end method

.method public blacklist setProfileApiVisibility(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "profileApiVisibility"    # I

    .line 1560
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mProfileApiVisibility:I

    .line 1561
    return-object p0
.end method

.method public blacklist setShowInLauncher(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "showInLauncher"    # I

    .line 1410
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mShowInLauncher:I

    .line 1411
    return-object p0
.end method

.method public blacklist setShowInQuietMode(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "showInQuietMode"    # I

    .line 1435
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mShowInQuietMode:I

    .line 1436
    return-object p0
.end method

.method public blacklist setShowInSettings(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "showInSettings"    # I

    .line 1424
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mShowInSettings:I

    .line 1425
    return-object p0
.end method

.method public blacklist setShowInSharingSurfaces(I)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "showInSharingSurfaces"    # I

    .line 1446
    iput p1, p0, Landroid/content/pm/UserProperties$Builder;->mShowInSharingSurfaces:I

    .line 1447
    return-object p0
.end method

.method public blacklist setStartWithParent(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "startWithParent"    # Z

    .line 1416
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mStartWithParent:Z

    .line 1417
    return-object p0
.end method

.method public blacklist setUpdateCrossProfileIntentFiltersOnOTA(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "updateCrossProfileIntentFiltersOnOTA"    # Z

    .line 1470
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mUpdateCrossProfileIntentFiltersOnOTA:Z

    .line 1471
    return-object p0
.end method

.method public blacklist setUseParentsContacts(Z)Landroid/content/pm/UserProperties$Builder;
    .registers 2
    .param p1, "useParentsContacts"    # Z

    .line 1461
    iput-boolean p1, p0, Landroid/content/pm/UserProperties$Builder;->mUseParentsContacts:Z

    .line 1462
    return-object p0
.end method
