.class public Lcom/android/role/controller/model/Role;
.super Ljava/lang/Object;
.source "Role.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "Role"

.field private static final sExclusivityValues:Landroid/util/SparseBooleanArray;


# instance fields
.field private final mAllowBypassingQualification:Z

.field private final mAppOpPermissions:Ljava/util/List;

.field private final mAppOps:Ljava/util/List;

.field private final mBehavior:Lcom/android/role/controller/model/RoleBehavior;

.field private final mDefaultHoldersResourceName:Ljava/lang/String;

.field private final mDescriptionResource:I

.field private final mExclusivity:I

.field private final mFallBackToDefaultHolder:Z

.field private final mFeatureFlag:Ljava/util/function/Supplier;

.field private final mLabelResource:I

.field private final mMaxSdkVersion:I

.field private final mMinSdkVersion:I

.field private final mName:Ljava/lang/String;

.field private final mOnlyGrantWhenAdded:Z

.field private final mOverrideUserWhenGranting:Z

.field private final mPermissions:Ljava/util/List;

.field private final mPreferredActivities:Ljava/util/List;

.field private final mRequestDescriptionResource:I

.field private final mRequestTitleResource:I

.field private final mRequestable:Z

.field private final mRequirements:Ljava/util/List;

.field private final mSearchKeywordsResource:I

.field private final mShortLabelResource:I

.field private final mShowNone:Z

.field private final mStatic:Z

.field private final mSystemOnly:Z

.field private final mUiBehaviorName:Ljava/lang/String;

.field private final mVisible:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 111
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Role;->sExclusivityValues:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 113
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 114
    invoke-virtual {v0, v2, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    const/4 v1, 0x2

    .line 116
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v2

    .line 115
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLcom/android/role/controller/model/RoleBehavior;Ljava/lang/String;IIZLjava/util/function/Supplier;IIIZZIIZIIZZZZLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .registers 29

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 289
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    .line 290
    iput-boolean p2, p0, Lcom/android/role/controller/model/Role;->mAllowBypassingQualification:Z

    .line 291
    iput-object p3, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    .line 292
    iput-object p4, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    .line 293
    iput p5, p0, Lcom/android/role/controller/model/Role;->mDescriptionResource:I

    .line 294
    iput p6, p0, Lcom/android/role/controller/model/Role;->mExclusivity:I

    .line 295
    iput-boolean p7, p0, Lcom/android/role/controller/model/Role;->mFallBackToDefaultHolder:Z

    .line 296
    iput-object p8, p0, Lcom/android/role/controller/model/Role;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 297
    iput p9, p0, Lcom/android/role/controller/model/Role;->mLabelResource:I

    .line 298
    iput p10, p0, Lcom/android/role/controller/model/Role;->mMaxSdkVersion:I

    .line 299
    iput p11, p0, Lcom/android/role/controller/model/Role;->mMinSdkVersion:I

    .line 300
    iput-boolean p12, p0, Lcom/android/role/controller/model/Role;->mOnlyGrantWhenAdded:Z

    .line 301
    iput-boolean p13, p0, Lcom/android/role/controller/model/Role;->mOverrideUserWhenGranting:Z

    .line 302
    iput p14, p0, Lcom/android/role/controller/model/Role;->mRequestDescriptionResource:I

    .line 303
    iput p15, p0, Lcom/android/role/controller/model/Role;->mRequestTitleResource:I

    move/from16 p1, p16

    .line 304
    iput-boolean p1, p0, Lcom/android/role/controller/model/Role;->mRequestable:Z

    move/from16 p1, p17

    .line 305
    iput p1, p0, Lcom/android/role/controller/model/Role;->mSearchKeywordsResource:I

    move/from16 p1, p18

    .line 306
    iput p1, p0, Lcom/android/role/controller/model/Role;->mShortLabelResource:I

    move/from16 p1, p19

    .line 307
    iput-boolean p1, p0, Lcom/android/role/controller/model/Role;->mShowNone:Z

    move/from16 p1, p20

    .line 308
    iput-boolean p1, p0, Lcom/android/role/controller/model/Role;->mStatic:Z

    move/from16 p1, p21

    .line 309
    iput-boolean p1, p0, Lcom/android/role/controller/model/Role;->mSystemOnly:Z

    move/from16 p1, p22

    .line 310
    iput-boolean p1, p0, Lcom/android/role/controller/model/Role;->mVisible:Z

    move-object/from16 p1, p23

    .line 311
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    move-object/from16 p1, p24

    .line 312
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mPermissions:Ljava/util/List;

    move-object/from16 p1, p25

    .line 313
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mAppOpPermissions:Ljava/util/List;

    move-object/from16 p1, p26

    .line 314
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    move-object/from16 p1, p27

    .line 315
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mPreferredActivities:Ljava/util/List;

    move-object/from16 p1, p28

    .line 316
    iput-object p1, p0, Lcom/android/role/controller/model/Role;->mUiBehaviorName:Ljava/lang/String;

    return-void
.end method

.method private getPackageInfoAsUser(Ljava/lang/String;ZLandroid/util/ArrayMap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 7

    const/4 p0, 0x0

    if-eqz p3, :cond_a

    .line 873
    invoke-virtual {p3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    goto :goto_b

    :cond_a
    move-object v0, p0

    :goto_b
    if-nez v0, :cond_61

    if-eqz p2, :cond_12

    const/16 p2, 0x1000

    goto :goto_13

    :cond_12
    const/4 p2, 0x0

    .line 876
    :goto_13
    invoke-static {p1, p2, p4, p5}, Lcom/android/role/controller/util/PackageUtils;->getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p2

    .line 878
    const-string p5, ", user: "

    if-nez p2, :cond_39

    .line 879
    sget-object p2, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Cannot get PackageInfo for package: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 880
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 879
    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 883
    :cond_39
    iget-object v0, p2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v0, :cond_5b

    .line 884
    sget-object p2, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Cannot get ApplicationInfo for package: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 885
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 884
    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_5b
    if-eqz p3, :cond_60

    .line 889
    invoke-virtual {p3, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_60
    return-object p2

    :cond_61
    return-object v0
.end method

.method private hasRequiredUsesPermission()Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 698
    :goto_2
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_23

    .line 699
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/role/controller/model/Requirement;

    .line 701
    instance-of v3, v2, Lcom/android/role/controller/model/RequiredUsesPermission;

    if-eqz v3, :cond_20

    check-cast v2, Lcom/android/role/controller/model/RequiredUsesPermission;

    .line 702
    invoke-virtual {v2}, Lcom/android/role/controller/model/Requirement;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_23
    return v0
.end method

.method private isBypassingQualification(Landroid/content/Context;)Z
    .registers 3

    .line 635
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    .line 636
    invoke-virtual {p0, p1}, Lcom/android/role/controller/model/Role;->shouldAllowBypassingQualification(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 637
    invoke-static {v0}, Lcom/android/role/controller/util/RoleManagerCompat;->isBypassingRoleQualification(Landroid/app/role/RoleManager;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private isNonActiveUserForProfileGroupExclusiveRole(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 607
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 608
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 609
    invoke-static {p2, p1}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 610
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/role/RoleManager;

    .line 611
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Landroid/app/role/RoleManager;->getActiveUserForRole(Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method private isPackageMinimallyQualifiedAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 7

    .line 898
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 899
    const-string v1, "android"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 903
    :cond_c
    iget-boolean p0, p0, Lcom/android/role/controller/model/Role;->mSystemOnly:Z

    const/4 v1, 0x1

    if-eqz p0, :cond_17

    iget p0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr p0, v1

    if-nez p0, :cond_17

    return v2

    .line 907
    :cond_17
    iget-boolean p0, p1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez p0, :cond_1c

    return v2

    .line 911
    :cond_1c
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result p0

    if-eqz p0, :cond_23

    return v2

    .line 915
    :cond_23
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 916
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 917
    invoke-virtual {p0, v0, v2}, Landroid/content/pm/PackageManager;->getDeclaredSharedLibraries(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    .line 919
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    move p2, v2

    :goto_34
    if-ge p2, p1, :cond_46

    .line 921
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/pm/SharedLibraryInfo;

    .line 922
    invoke-virtual {p3}, Landroid/content/pm/SharedLibraryInfo;->getType()I

    move-result p3

    if-eq p3, v1, :cond_43

    return v2

    :cond_43
    add-int/lit8 p2, p2, 0x1

    goto :goto_34

    :cond_46
    return v1
.end method

.method private killAppAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 1054
    invoke-static {p1, p2, p3}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-nez p0, :cond_1a

    .line 1057
    sget-object p0, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot get ApplicationInfo for package: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1060
    :cond_1a
    const-class p1, Landroid/app/ActivityManager;

    invoke-virtual {p3, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 1061
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string p2, "Permission or app op changed"

    invoke-virtual {p1, p0, p2}, Landroid/app/ActivityManager;->killUid(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getBehavior()Lcom/android/role/controller/model/RoleBehavior;
    .registers 1

    .line 326
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    return-object p0
.end method

.method public getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 7

    .line 535
    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/model/Role;->isNonActiveUserForProfileGroupExclusiveRole(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 536
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 539
    :cond_9
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_14

    .line 540
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_14

    return-object v0

    .line 546
    :cond_14
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    if-nez v0, :cond_1b

    .line 547
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 550
    :cond_1b
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 551
    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    const-string v2, "string"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_43

    .line 553
    sget-object p1, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find resource for default holder: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 560
    :cond_43
    :try_start_43
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_47
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_43 .. :try_end_47} :catch_64

    .line 566
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 567
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 570
    :cond_50
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->isExclusive()Z

    move-result p0

    if-eqz p0, :cond_5f

    .line 572
    invoke-static {v0, p1, p2}, Lcom/android/role/controller/util/SignedPackageUtils;->getPackageNameAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 571
    invoke-static {p0}, Lcom/android/role/controller/util/CollectionUtils;->singletonOrEmpty(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 574
    :cond_5f
    invoke-static {v0, p1, p2}, Lcom/android/role/controller/util/SignedPackageUtils;->getPackageNamesAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :catch_64
    move-exception p1

    .line 562
    sget-object p2, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot get resource for default holder: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 564
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public getExclusivity()I
    .registers 5

    .line 340
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_62

    .line 341
    invoke-interface {v0}, Lcom/android/role/controller/model/RoleBehavior;->getExclusivity()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 343
    sget-object v1, Lcom/android/role/controller/model/Role;->sExclusivityValues:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    const-string v2, "Role "

    if-eqz v1, :cond_5a

    .line 348
    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mShowNone:Z

    if-eqz v1, :cond_2c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_2c

    .line 349
    :cond_23
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    const-string v1, " cannot be non-exclusive when showNone is true: "

    invoke-static {v2, p0, v1, v0}, Lcom/android/role/controller/model/Role$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2a
    const/4 p0, 0x0

    return p0

    .line 353
    :cond_2c
    :goto_2c
    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mPreferredActivities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_55

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3c

    goto :goto_55

    .line 354
    :cond_3c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot have preferred activities when exclusivity is profileGroup"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 358
    :cond_55
    :goto_55
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 344
    :cond_5a
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    const-string v1, " has invalid exclusivity: "

    invoke-static {v2, p0, v1, v0}, Lcom/android/role/controller/model/Role$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2a

    .line 361
    :cond_62
    iget p0, p0, Lcom/android/role/controller/model/Role;->mExclusivity:I

    return p0
.end method

.method public getFallbackHolderAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 589
    invoke-static {p0, p1, p2}, Lcom/android/role/controller/util/RoleManagerCompat;->isRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 593
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/model/Role;->isNonActiveUserForProfileGroupExclusiveRole(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-object v1

    .line 596
    :cond_f
    iget-boolean v0, p0, Lcom/android/role/controller/model/Role;->mFallBackToDefaultHolder:Z

    if-eqz v0, :cond_1e

    .line 597
    invoke-virtual {p0, p1, p2}, Lcom/android/role/controller/model/Role;->getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/role/controller/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 599
    :cond_1e
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_27

    .line 600
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    return-object v1
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 321
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getQualifyingPackagesAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    .line 724
    iget-object v1, v0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    .line 725
    invoke-interface {v1, v0, v4, v5}, Lcom/android/role/controller/model/RoleBehavior;->getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    goto :goto_11

    :cond_10
    move-object v1, v2

    .line 728
    :goto_11
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    const/4 v6, 0x1

    if-nez v1, :cond_11f

    .line 738
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 742
    iget-object v1, v0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x0

    move v1, v9

    move v10, v1

    move v11, v10

    :goto_28
    if-ge v1, v8, :cond_9b

    .line 745
    iget-object v12, v0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v12, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/role/controller/model/Requirement;

    .line 747
    invoke-virtual {v12}, Lcom/android/role/controller/model/Requirement;->isAvailable()Z

    move-result v13

    if-nez v13, :cond_3b

    move/from16 v17, v6

    goto :goto_96

    .line 751
    :cond_3b
    invoke-static {v12, v9}, Lcom/android/role/controller/model/Role$$ExternalSyntheticTypeSwitchClass1;->switchDispatch(Ljava/lang/Object;I)I

    move-result v13

    if-eqz v13, :cond_90

    if-ne v13, v6, :cond_7c

    .line 755
    check-cast v12, Lcom/android/role/controller/model/RequiredComponent;

    .line 759
    invoke-virtual {v12, v4, v5}, Lcom/android/role/controller/model/RequiredComponent;->getQualifyingComponentsAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    .line 760
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v13

    move v14, v9

    :goto_4e
    if-ge v14, v13, :cond_77

    .line 764
    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/ComponentName;

    .line 767
    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v15

    .line 769
    invoke-virtual {v7, v15}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/util/ArraySet;

    move/from16 v17, v6

    if-nez v16, :cond_6d

    .line 771
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 772
    invoke-virtual {v7, v15, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6f

    :cond_6d
    move-object/from16 v6, v16

    .line 775
    :goto_6f
    invoke-virtual {v6, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move/from16 v6, v17

    goto :goto_4e

    :cond_77
    move/from16 v17, v6

    move/from16 v10, v17

    goto :goto_96

    .line 780
    :cond_7c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown requirement: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_90
    move/from16 v17, v6

    .line 752
    check-cast v12, Lcom/android/role/controller/model/RequiredUsesPermission;

    move/from16 v11, v17

    :goto_96
    add-int/lit8 v1, v1, 0x1

    move/from16 v6, v17

    goto :goto_28

    :cond_9b
    move/from16 v17, v6

    if-nez v10, :cond_c6

    if-eqz v11, :cond_c6

    const/16 v1, 0x1000

    .line 788
    invoke-static {v1, v4, v5}, Lcom/android/role/controller/util/PackageUtils;->getInstalledPackagesAsUser(ILandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 790
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    move v10, v9

    :goto_ac
    if-ge v10, v6, :cond_c6

    .line 793
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PackageInfo;

    .line 795
    iget-object v13, v12, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v13, :cond_b9

    goto :goto_c3

    .line 799
    :cond_b9
    iget-object v13, v12, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v13, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    iget-object v12, v12, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v12, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_c3
    add-int/lit8 v10, v10, 0x1

    goto :goto_ac

    .line 804
    :cond_c6
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 805
    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v10

    move v12, v9

    :goto_d0
    if-ge v12, v10, :cond_122

    .line 809
    invoke-virtual {v7, v12}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 812
    invoke-virtual {v7, v12}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/util/ArraySet;

    move v2, v11

    .line 814
    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/model/Role;->getPackageInfoAsUser(Ljava/lang/String;ZLandroid/util/ArrayMap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v11

    if-nez v11, :cond_e7

    goto :goto_118

    .line 819
    :cond_e7
    iget-object v14, v11, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    move v15, v9

    :goto_ea
    if-ge v15, v8, :cond_115

    .line 824
    iget-object v9, v0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/role/controller/model/Requirement;

    .line 826
    invoke-virtual {v9, v14}, Lcom/android/role/controller/model/Requirement;->isRequired(Landroid/content/pm/ApplicationInfo;)Z

    move-result v18

    if-nez v18, :cond_fb

    goto :goto_10f

    .line 830
    :cond_fb
    instance-of v0, v9, Lcom/android/role/controller/model/RequiredComponent;

    if-eqz v0, :cond_108

    check-cast v9, Lcom/android/role/controller/model/RequiredComponent;

    .line 831
    invoke-static {v13, v9}, Lcom/android/role/controller/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10f

    goto :goto_118

    .line 837
    :cond_108
    invoke-virtual {v9, v11, v4, v5}, Lcom/android/role/controller/model/Requirement;->isQualifiedAsUser(Landroid/content/pm/PackageInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10f

    goto :goto_118

    :cond_10f
    :goto_10f
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x0

    move-object/from16 v0, p0

    goto :goto_ea

    .line 845
    :cond_115
    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_118
    add-int/lit8 v12, v12, 0x1

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move v11, v2

    goto :goto_d0

    :cond_11f
    move/from16 v17, v6

    move-object v6, v1

    .line 850
    :cond_122
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v7, v0

    :goto_129
    if-ltz v7, :cond_14d

    .line 851
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    move-object/from16 v0, p0

    .line 853
    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/model/Role;->getPackageInfoAsUser(Ljava/lang/String;ZLandroid/util/ArrayMap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-nez v1, :cond_13f

    .line 856
    invoke-interface {v6, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_14a

    .line 859
    :cond_13f
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 861
    invoke-direct {v0, v1, v4, v5}, Lcom/android/role/controller/model/Role;->isPackageMinimallyQualifiedAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_14a

    .line 862
    invoke-interface {v6, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_14a
    :goto_14a
    add-int/lit8 v7, v7, -0x1

    goto :goto_129

    :cond_14d
    return-object v6
.end method

.method public getRequirements()Ljava/util/List;
    .registers 1

    .line 425
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    return-object p0
.end method

.method public grantAsUser(Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)V
    .registers 16

    move-object v8, p5

    .line 941
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mPermissions:Ljava/util/List;

    .line 942
    invoke-static {v0, p4, p5}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 943
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v9, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/android/role/controller/model/Role;->mSystemOnly:Z

    if-nez v0, :cond_14

    goto :goto_15

    :cond_14
    move v2, v9

    :cond_15
    :goto_15
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x1

    move-object v0, p1

    move v3, p3

    move-object v7, p4

    .line 941
    invoke-static/range {v0 .. v8}, Lcom/android/role/controller/model/Permissions;->grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    .line 946
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mAppOpPermissions:Ljava/util/List;

    .line 947
    invoke-static {v2, p4, p5}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 948
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    move v4, v9

    :goto_2a
    if-ge v4, v3, :cond_38

    .line 950
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 951
    invoke-static {p1, v5, p3, p4, p5}, Lcom/android/role/controller/model/AppOpPermissions;->grantAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    .line 954
    :cond_38
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move v3, v9

    :goto_3f
    if-ge v3, v2, :cond_4f

    .line 956
    iget-object v4, p0, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/AppOp;

    .line 957
    invoke-virtual {v4, p1, p4, p5}, Lcom/android/role/controller/model/AppOp;->grantAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    .line 960
    :cond_4f
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mPreferredActivities:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    :goto_55
    if-ge v9, v2, :cond_65

    .line 962
    iget-object v3, p0, Lcom/android/role/controller/model/Role;->mPreferredActivities:Ljava/util/List;

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/model/PreferredActivity;

    .line 963
    invoke-virtual {v3, p1, p4, p5}, Lcom/android/role/controller/model/PreferredActivity;->configureAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_55

    .line 966
    :cond_65
    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v2, :cond_6c

    .line 967
    invoke-interface {v2, p0, p1, p4, p5}, Lcom/android/role/controller/model/RoleBehavior;->grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_6c
    if-nez p2, :cond_79

    if-eqz v1, :cond_79

    .line 971
    invoke-static {p1, p4, p5}, Lcom/android/role/controller/model/Permissions;->isRuntimePermissionsSupportedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_79

    .line 972
    invoke-direct {p0, p1, p4, p5}, Lcom/android/role/controller/model/Role;->killAppAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_79
    return-void
.end method

.method public isApplicationVisibleAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 1165
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getBehavior()Lcom/android/role/controller/model/RoleBehavior;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 1169
    :cond_8
    invoke-interface {v0, p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 6

    .line 474
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->isAvailableByFeatureFlagAndSdkVersion()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 477
    :cond_8
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_27

    .line 478
    invoke-static {p1, p2}, Lcom/android/role/controller/util/UserUtils;->isPrivateProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    return v1

    .line 484
    :cond_16
    invoke-static {p1, p2}, Lcom/android/role/controller/util/UserUtils;->getProfileParentOrSelf(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v0

    .line 485
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 486
    invoke-virtual {p0, v0, p2}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_27

    return v1

    .line 490
    :cond_27
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_30

    .line 491
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_30
    const/4 p0, 0x1

    return p0
.end method

.method public isAvailableByFeatureFlagAndSdkVersion()Z
    .registers 5

    .line 503
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mFeatureFlag:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 506
    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget v2, p0, Lcom/android/role/controller/model/Role;->mMinSdkVersion:I

    if-ge v0, v2, :cond_22

    const/16 v3, 0x24

    if-ne v2, v3, :cond_28

    .line 508
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v2

    if-eqz v2, :cond_28

    :cond_22
    iget p0, p0, Lcom/android/role/controller/model/Role;->mMaxSdkVersion:I

    if-gt v0, p0, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    return v1
.end method

.method public isExclusive()Z
    .registers 1

    .line 335
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 12

    .line 652
    invoke-direct {p0, p3}, Lcom/android/role/controller/model/Role;->isBypassingQualification(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 656
    :cond_8
    invoke-direct {p0}, Lcom/android/role/controller/model/Role;->hasRequiredUsesPermission()Z

    move-result v4

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/role/controller/model/Role;->getPackageInfoAsUser(Ljava/lang/String;ZLandroid/util/ArrayMap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_19

    return p1

    .line 661
    :cond_19
    iget-object p2, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 663
    invoke-direct {v2, p2, v6, v7}, Lcom/android/role/controller/model/Role;->isPackageMinimallyQualifiedAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_22

    return p1

    .line 667
    :cond_22
    iget-object p3, v2, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz p3, :cond_31

    .line 668
    invoke-interface {p3, v2, v3, v6, v7}, Lcom/android/role/controller/model/RoleBehavior;->isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p3

    if-eqz p3, :cond_31

    .line 671
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 675
    :cond_31
    iget-object p3, v2, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    move v0, p1

    :goto_38
    if-ge v0, p3, :cond_76

    .line 677
    iget-object v4, v2, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/Requirement;

    .line 679
    invoke-virtual {v4, p2}, Lcom/android/role/controller/model/Requirement;->isRequired(Landroid/content/pm/ApplicationInfo;)Z

    move-result v5

    if-nez v5, :cond_49

    goto :goto_73

    .line 683
    :cond_49
    invoke-virtual {v4, p0, v6, v7}, Lcom/android/role/controller/model/Requirement;->isQualifiedAsUser(Landroid/content/pm/PackageInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_73

    .line 684
    sget-object p0, Lcom/android/role/controller/model/Role;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " not qualified for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, v2, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " due to missing "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    :cond_73
    :goto_73
    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    .line 690
    :cond_76
    iget-boolean p0, v2, Lcom/android/role/controller/model/Role;->mStatic:Z

    if-eqz p0, :cond_85

    invoke-virtual {v2, v6, v7}, Lcom/android/role/controller/model/Role;->getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_85

    return p1

    :cond_85
    return v1
.end method

.method public isStatic(Landroid/content/Context;)Z
    .registers 3

    .line 519
    iget-boolean v0, p0, Lcom/android/role/controller/model/Role;->mStatic:Z

    if-eqz v0, :cond_c

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/Role;->isBypassingQualification(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public isVisible()Z
    .registers 1

    .line 420
    iget-boolean p0, p0, Lcom/android/role/controller/model/Role;->mVisible:Z

    return p0
.end method

.method public isVisibleAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 1135
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_59

    .line 1136
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_59

    .line 1138
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2b

    iget-boolean p2, p0, Lcom/android/role/controller/model/Role;->mStatic:Z

    if-nez p2, :cond_15

    goto :goto_2b

    .line 1139
    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "static=\"true\" is invalid for a visible role: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1142
    :cond_2b
    :goto_2b
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_54

    iget p2, p0, Lcom/android/role/controller/model/Role;->mDescriptionResource:I

    if-eqz p2, :cond_3e

    iget p2, p0, Lcom/android/role/controller/model/Role;->mLabelResource:I

    if-eqz p2, :cond_3e

    iget p2, p0, Lcom/android/role/controller/model/Role;->mShortLabelResource:I

    if-eqz p2, :cond_3e

    goto :goto_54

    .line 1145
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "description, label, and shortLabel are required for a visible role: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1148
    :cond_54
    :goto_54
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 1151
    :cond_59
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->isVisible()Z

    move-result p0

    return p0
.end method

.method public onHolderAddedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 6

    .line 1073
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_16

    .line 1075
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_16

    .line 1076
    invoke-static {p2, p3}, Lcom/android/role/controller/util/UserUtils;->getProfileParentOrSelf(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object p1

    .line 1077
    invoke-static {p0, v0, p1, p3}, Lcom/android/role/controller/util/RoleManagerCompat;->setRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    return-void

    .line 1079
    :cond_16
    invoke-static {p0, v0, p2, p3}, Lcom/android/role/controller/util/RoleManagerCompat;->setRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public onHolderChangedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 1106
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_7

    .line 1107
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_7
    return-void
.end method

.method public onNoneHolderSelectedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 6

    const/4 v0, 0x0

    .line 1118
    invoke-static {p0, v0, p1, p2}, Lcom/android/role/controller/util/RoleManagerCompat;->setRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    .line 1119
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 1120
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1e

    .line 1121
    const-class v1, Landroid/app/role/RoleManager;

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/role/RoleManager;

    .line 1122
    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    invoke-virtual {p2, p0, p1, v0}, Landroid/app/role/RoleManager;->setActiveUserForRole(Ljava/lang/String;Landroid/os/UserHandle;I)V

    :cond_1e
    return-void
.end method

.method public onRoleAddedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 460
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_7

    .line 461
    invoke-interface {v0, p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_7
    return-void
.end method

.method public revokeAsUser(Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)V
    .registers 17

    move-object/from16 v6, p5

    .line 988
    invoke-static {v6, p4}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    .line 989
    const-class v1, Landroid/app/role/RoleManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    .line 990
    invoke-virtual {v0, p1}, Landroid/app/role/RoleManager;->getHeldRolesFromController(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 991
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    invoke-interface {v7, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 993
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mPermissions:Ljava/util/List;

    .line 994
    invoke-static {v0, p4, v6}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 995
    invoke-static {v6}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v8

    .line 996
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x0

    move v0, v10

    :goto_27
    if-ge v0, v9, :cond_41

    .line 998
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 999
    invoke-virtual {v8, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/role/controller/model/Role;

    .line 1000
    iget-object v2, v2, Lcom/android/role/controller/model/Role;->mPermissions:Ljava/util/List;

    .line 1001
    invoke-static {v2, p4, v6}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 1000
    invoke-interface {v1, v2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_41
    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v0, p1

    move v4, p3

    move-object v5, p4

    .line 1004
    invoke-static/range {v0 .. v6}, Lcom/android/role/controller/model/Permissions;->revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p3

    .line 1007
    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mAppOpPermissions:Ljava/util/List;

    invoke-static {v1, p4, v6}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    move v2, v10

    :goto_51
    if-ge v2, v9, :cond_6b

    .line 1010
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1011
    invoke-virtual {v8, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/model/Role;

    .line 1012
    iget-object v3, v3, Lcom/android/role/controller/model/Role;->mAppOpPermissions:Ljava/util/List;

    .line 1013
    invoke-static {v3, p4, v6}, Lcom/android/role/controller/model/Permissions;->filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 1012
    invoke-interface {v1, v3}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_51

    .line 1015
    :cond_6b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    move v3, v10

    :goto_70
    if-ge v3, v2, :cond_7e

    .line 1017
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1018
    invoke-static {p1, v4, p4, v6}, Lcom/android/role/controller/model/AppOpPermissions;->revokeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    .line 1021
    :cond_7e
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move v2, v10

    :goto_86
    if-ge v2, v9, :cond_9c

    .line 1023
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1024
    invoke-virtual {v8, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/model/Role;

    .line 1025
    iget-object v3, v3, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_86

    .line 1027
    :cond_9c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    :goto_a0
    if-ge v10, v2, :cond_ae

    .line 1029
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/model/AppOp;

    .line 1030
    invoke-virtual {v3, p1, p4, v6}, Lcom/android/role/controller/model/AppOp;->revokeAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_a0

    .line 1038
    :cond_ae
    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v1, :cond_b5

    .line 1039
    invoke-interface {v1, p0, p1, p4, v6}, Lcom/android/role/controller/model/RoleBehavior;->revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_b5
    if-nez p2, :cond_bc

    if-eqz p3, :cond_bc

    .line 1043
    invoke-direct {p0, p1, p4, v6}, Lcom/android/role/controller/model/Role;->killAppAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_bc
    return-void
.end method

.method public shouldAllowBypassingQualification(Landroid/content/Context;)Z
    .registers 3

    .line 624
    iget-object v0, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    if-eqz v0, :cond_f

    .line 625
    invoke-interface {v0, p0, p1}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 628
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 631
    :cond_f
    iget-boolean p0, p0, Lcom/android/role/controller/model/Role;->mAllowBypassingQualification:Z

    return p0
.end method

.method public shouldOnlyGrantWhenAdded()Z
    .registers 1

    .line 402
    iget-boolean p0, p0, Lcom/android/role/controller/model/Role;->mOnlyGrantWhenAdded:Z

    return p0
.end method

.method public shouldOverrideUserWhenGranting()Z
    .registers 1

    .line 409
    iget-boolean p0, p0, Lcom/android/role/controller/model/Role;->mOverrideUserWhenGranting:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1269
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Role{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mAllowBypassingQualification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mAllowBypassingQualification:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mBehavior="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mBehavior:Lcom/android/role/controller/model/RoleBehavior;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDefaultHoldersResourceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mDefaultHoldersResourceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDescriptionResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mDescriptionResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mExclusivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mExclusivity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFallBackToDefaultHolder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mFallBackToDefaultHolder:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFeatureFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mFeatureFlag:Ljava/util/function/Supplier;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLabelResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mLabelResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mMaxSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMinSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mMinSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mOnlyGrantWhenAdded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mOnlyGrantWhenAdded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mOverrideUserWhenGranting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mOverrideUserWhenGranting:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestDescriptionResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mRequestDescriptionResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestTitleResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mRequestTitleResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mRequestable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSearchKeywordsResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mSearchKeywordsResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mShortLabelResource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Role;->mShortLabelResource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mShowNone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mShowNone:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mStatic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mStatic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSystemOnly="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mSystemOnly:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mVisible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/role/controller/model/Role;->mVisible:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRequirements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mRequirements:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPermissions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mPermissions:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAppOpPermissions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mAppOpPermissions:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAppOps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mAppOps:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredActivities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Role;->mPreferredActivities:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUiBehaviorName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/model/Role;->mUiBehaviorName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
