.class public Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
.super Ljava/lang/Object;
.source "ParsingPackageUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;,
        Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$ParseFlags;
    }
.end annotation


# static fields
.field public static final blacklist ANDROID_MANIFEST_FILENAME:Ljava/lang/String; = "AndroidManifest.xml"

.field public static final blacklist ASPECT_RATIO_NOT_SET:F = -1.0f

.field public static final blacklist DEBUG_BACKUP:Z = false

.field public static final blacklist DEBUG_JAR:Z = false

.field public static final blacklist DEFAULT_PRE_O_MAX_ASPECT_RATIO:F = 1.86f

.field public static final blacklist METADATA_ACTIVITY_LAUNCH_MODE:Ljava/lang/String; = "android.activity.launch_mode"

.field public static final blacklist METADATA_ACTIVITY_WINDOW_LAYOUT_AFFINITY:Ljava/lang/String; = "android.activity_window_layout_affinity"

.field public static final blacklist METADATA_CAN_DISPLAY_ON_REMOTE_DEVICES:Ljava/lang/String; = "android.can_display_on_remote_devices"

.field public static final blacklist METADATA_MAX_ASPECT_RATIO:Ljava/lang/String; = "android.max_aspect"

.field public static final blacklist METADATA_SUPPORTS_SIZE_CHANGES:Ljava/lang/String; = "android.supports_size_changes"

.field public static final blacklist MNT_EXPAND:Ljava/lang/String; = "/mnt/expand/"

.field public static final blacklist PARSE_APEX:I = 0x400

.field public static final blacklist PARSE_APK_IN_APEX:I = 0x200

.field public static final blacklist PARSE_CHATTY:I = -0x80000000

.field public static final blacklist PARSE_COLLECT_CERTIFICATES:I = 0x20

.field public static final blacklist PARSE_DEFAULT_INSTALL_LOCATION:I = -0x1

.field public static final blacklist PARSE_DEFAULT_TARGET_SANDBOX:I = 0x1

.field public static final blacklist PARSE_ENFORCE_CODE:I = 0x40

.field public static final blacklist PARSE_EXTERNAL_STORAGE:I = 0x8

.field public static final blacklist PARSE_IGNORE_OVERLAY_REQUIRED_SYSTEM_PROPERTY:I = 0x80

.field public static final blacklist PARSE_IGNORE_PROCESSES:I = 0x2

.field public static final blacklist PARSE_IS_SYSTEM_DIR:I = 0x10

.field public static final blacklist PARSE_MUST_BE_APK:I = 0x1

.field public static final blacklist RIGID_PARSER:Z = false

.field public static final blacklist SDK_CODENAMES:[Ljava/lang/String;

.field public static final blacklist SDK_VERSION:I

.field private static final blacklist TAG:Ljava/lang/String; = "PackageParsing"

.field public static final blacklist TAG_ADOPT_PERMISSIONS:Ljava/lang/String; = "adopt-permissions"

.field public static final blacklist TAG_APPLICATION:Ljava/lang/String; = "application"

.field public static final blacklist TAG_ATTRIBUTION:Ljava/lang/String; = "attribution"

.field public static final blacklist TAG_COMPATIBLE_SCREENS:Ljava/lang/String; = "compatible-screens"

.field public static final blacklist TAG_EAT_COMMENT:Ljava/lang/String; = "eat-comment"

.field public static final blacklist TAG_FEATURE_GROUP:Ljava/lang/String; = "feature-group"

.field public static final blacklist TAG_INSTALL_CONSTRAINTS:Ljava/lang/String; = "install-constraints"

.field public static final blacklist TAG_INSTRUMENTATION:Ljava/lang/String; = "instrumentation"

.field public static final blacklist TAG_KEY_SETS:Ljava/lang/String; = "key-sets"

.field public static final blacklist TAG_MANIFEST:Ljava/lang/String; = "manifest"

.field public static final blacklist TAG_ORIGINAL_PACKAGE:Ljava/lang/String; = "original-package"

.field public static final blacklist TAG_OVERLAY:Ljava/lang/String; = "overlay"

.field public static final blacklist TAG_PACKAGE:Ljava/lang/String; = "package"

.field public static final blacklist TAG_PACKAGE_VERIFIER:Ljava/lang/String; = "package-verifier"

.field public static final blacklist TAG_PERMISSION:Ljava/lang/String; = "permission"

.field public static final blacklist TAG_PERMISSION_GROUP:Ljava/lang/String; = "permission-group"

.field public static final blacklist TAG_PERMISSION_TREE:Ljava/lang/String; = "permission-tree"

.field public static final blacklist TAG_PROFILEABLE:Ljava/lang/String; = "profileable"

.field public static final blacklist TAG_PROTECTED_BROADCAST:Ljava/lang/String; = "protected-broadcast"

.field public static final blacklist TAG_QUERIES:Ljava/lang/String; = "queries"

.field public static final blacklist TAG_RECEIVER:Ljava/lang/String; = "receiver"

.field public static final blacklist TAG_RESTRICT_UPDATE:Ljava/lang/String; = "restrict-update"

.field public static final blacklist TAG_SUPPORTS_INPUT:Ljava/lang/String; = "supports-input"

.field public static final blacklist TAG_SUPPORT_SCREENS:Ljava/lang/String; = "supports-screens"

.field public static final blacklist TAG_USES_CONFIGURATION:Ljava/lang/String; = "uses-configuration"

.field public static final blacklist TAG_USES_FEATURE:Ljava/lang/String; = "uses-feature"

.field public static final blacklist TAG_USES_GL_TEXTURE:Ljava/lang/String; = "uses-gl-texture"

.field public static final blacklist TAG_USES_PERMISSION:Ljava/lang/String; = "uses-permission"

.field public static final blacklist TAG_USES_PERMISSION_SDK_23:Ljava/lang/String; = "uses-permission-sdk-23"

.field public static final blacklist TAG_USES_PERMISSION_SDK_M:Ljava/lang/String; = "uses-permission-sdk-m"

.field public static final blacklist TAG_USES_SDK:Ljava/lang/String; = "uses-sdk"

.field public static final blacklist TAG_USES_SPLIT:Ljava/lang/String; = "uses-split"

.field private static final blacklist sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

.field public static blacklist sCompatibilityModeEnabled:Z

.field public static blacklist sUseRoundIcon:Z


# instance fields
.field private final blacklist mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

.field private final blacklist mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private final blacklist mSeparateProcesses:[Ljava/lang/String;

.field private final blacklist mSplitPermissionInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/permission/PermissionManager$SplitPermissionInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 213
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    sput v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_VERSION:I

    .line 214
    sget-object v0, Landroid/os/Build$VERSION;->ACTIVE_CODENAMES:[Ljava/lang/String;

    sput-object v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_CODENAMES:[Ljava/lang/String;

    .line 216
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sCompatibilityModeEnabled:Z

    .line 217
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 296
    new-instance v0, Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-direct {v0}, Lcom/android/internal/pm/pkg/component/AconfigFlags;-><init>()V

    sput-object v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    return-void
.end method

.method public constructor blacklist <init>([Ljava/lang/String;Landroid/util/DisplayMetrics;Ljava/util/List;Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V
    .registers 5
    .param p1, "separateProcesses"    # [Ljava/lang/String;
    .param p2, "displayMetrics"    # Landroid/util/DisplayMetrics;
    .param p4, "callback"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Landroid/util/DisplayMetrics;",
            "Ljava/util/List<",
            "Landroid/permission/PermissionManager$SplitPermissionInfo;",
            ">;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;",
            ")V"
        }
    .end annotation

    .line 300
    .local p3, "splitPermissions":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 301
    iput-object p1, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    .line 302
    iput-object p2, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    .line 303
    iput-object p3, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSplitPermissionInfos:Ljava/util/List;

    .line 304
    iput-object p4, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 305
    return-void
.end method

.method private static blacklist aFloat(FILandroid/content/res/TypedArray;)F
    .registers 4
    .param p0, "defaultValue"    # F
    .param p1, "attribute"    # I
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 3371
    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    return v0
.end method

.method private static blacklist aFloat(ILandroid/content/res/TypedArray;)F
    .registers 3
    .param p0, "attribute"    # I
    .param p1, "sa"    # Landroid/content/res/TypedArray;

    .line 3375
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    return v0
.end method

.method private static blacklist adjustPackageToBeUnresizeableAndUnpipable(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 7
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3124
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getActivities()Ljava/util/List;

    move-result-object v0

    .line 3125
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 3126
    .local v1, "activitiesSize":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_9
    if-ge v2, v1, :cond_24

    .line 3127
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 3128
    .local v3, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setResizeMode(Lcom/android/internal/pm/pkg/component/ParsedActivity;I)V

    .line 3129
    nop

    .line 3130
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getFlags()I

    move-result v4

    const v5, -0x400001

    and-int/2addr v4, v5

    .line 3129
    invoke-static {v3, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setExactFlags(Lcom/android/internal/pm/pkg/component/ParsedComponent;I)V

    .line 3126
    .end local v3    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 3132
    .end local v2    # "index":I
    :cond_24
    return-void
.end method

.method private blacklist afterParseBaseApplication(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 3
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2339
    invoke-static {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->setMaxAspectRatio(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 2340
    invoke-direct {p0, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->setMinAspectRatio(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 2341
    invoke-direct {p0, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->setSupportsSizeChanges(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 2343
    invoke-static {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->hasDomainURLs(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setHasDomainUrls(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2344
    return-void
.end method

.method private static blacklist anInt(IILandroid/content/res/TypedArray;)I
    .registers 4
    .param p0, "defaultValue"    # I
    .param p1, "attribute"    # I
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 3379
    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    return v0
.end method

.method private static blacklist anInt(ILandroid/content/res/TypedArray;)I
    .registers 3
    .param p0, "attribute"    # I
    .param p1, "sa"    # Landroid/content/res/TypedArray;

    .line 3387
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    return v0
.end method

.method private static blacklist anInteger(IILandroid/content/res/TypedArray;)I
    .registers 4
    .param p0, "defaultValue"    # I
    .param p1, "attribute"    # I
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 3383
    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    return v0
.end method

.method private static blacklist bool(ZILandroid/content/res/TypedArray;)Z
    .registers 4
    .param p0, "defaultValue"    # Z
    .param p1, "attribute"    # I
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 3367
    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    return v0
.end method

.method private static blacklist convertCompatPermissions(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 6
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3087
    const/4 v0, 0x0

    .local v0, "i":I
    sget-object v1, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->COMPAT_PERMS:[Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;

    array-length v1, v1

    .local v1, "size":I
    :goto_4
    if-ge v0, v1, :cond_2d

    .line 3088
    sget-object v2, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->COMPAT_PERMS:[Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;

    aget-object v2, v2, v0

    .line 3089
    .local v2, "info":Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v3

    invoke-virtual {v2}, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->getSdkVersion()I

    move-result v4

    if-lt v3, v4, :cond_15

    .line 3090
    goto :goto_2d

    .line 3092
    :cond_15
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2}, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    .line 3093
    invoke-virtual {v2}, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addImplicitPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3087
    .end local v2    # "info":Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;
    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 3096
    .end local v0    # "i":I
    .end local v1    # "size":I
    :cond_2d
    :goto_2d
    return-void
.end method

.method private blacklist convertSplitPermissions(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 10
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3099
    iget-object v0, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSplitPermissionInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 3100
    .local v0, "listSize":I
    const/4 v1, 0x0

    .local v1, "is":I
    :goto_7
    if-ge v1, v0, :cond_4a

    .line 3101
    iget-object v2, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSplitPermissionInfos:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/permission/PermissionManager$SplitPermissionInfo;

    .line 3102
    .local v2, "spi":Landroid/permission/PermissionManager$SplitPermissionInfo;
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    .line 3103
    .local v3, "requestedPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v4

    invoke-virtual {v2}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getTargetSdk()I

    move-result v5

    if-ge v4, v5, :cond_47

    .line 3104
    invoke-virtual {v2}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getSplitPermission()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    .line 3105
    goto :goto_47

    .line 3107
    :cond_2a
    invoke-virtual {v2}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getNewPermissions()Ljava/util/List;

    move-result-object v4

    .line 3108
    .local v4, "newPerms":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v5, 0x0

    .local v5, "in":I
    :goto_2f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_47

    .line 3109
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 3110
    .local v6, "perm":Ljava/lang/String;
    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_44

    .line 3111
    invoke-interface {p1, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addImplicitPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3108
    .end local v6    # "perm":Ljava/lang/String;
    :cond_44
    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    .line 3100
    .end local v2    # "spi":Landroid/permission/PermissionManager$SplitPermissionInfo;
    .end local v3    # "requestedPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v4    # "newPerms":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "in":I
    :cond_47
    :goto_47
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 3115
    .end local v1    # "is":I
    :cond_4a
    return-void
.end method

.method private static blacklist exactSizedCopyOfSparseArray(Landroid/util/SparseIntArray;)Landroid/util/SparseIntArray;
    .registers 5
    .param p0, "input"    # Landroid/util/SparseIntArray;

    .line 1760
    if-nez p0, :cond_4

    .line 1761
    const/4 v0, 0x0

    return-object v0

    .line 1763
    :cond_4
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    .line 1764
    .local v0, "output":Landroid/util/SparseIntArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1765
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1764
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 1767
    .end local v1    # "i":I
    :cond_22
    return-object v0
.end method

.method private static blacklist generateAppDetailsHiddenActivity(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 8
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedActivity;",
            ">;"
        }
    .end annotation

    .line 2835
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2836
    .local v0, "packageName":Ljava/lang/String;
    const-string v1, ":app_details"

    invoke-static {v0, v0, v1, p0}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->buildTaskAffinityName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2838
    .local v1, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 2839
    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 2842
    :cond_15
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2845
    .local v2, "taskAffinity":Ljava/lang/String;
    nop

    .line 2846
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUiOptions()I

    move-result v4

    .line 2847
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isHardwareAccelerated()Z

    move-result v5

    .line 2845
    invoke-static {v0, v3, v4, v2, v5}, Lcom/android/internal/pm/pkg/component/ParsedActivityImpl;->makeAppDetailsActivity(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/android/internal/pm/pkg/component/ParsedActivityImpl;

    move-result-object v3

    invoke-interface {p0, v3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method

.method public static blacklist getAconfigFlags()Lcom/android/internal/pm/pkg/component/AconfigFlags;
    .registers 1

    .line 3489
    sget-object v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    return-object v0
.end method

.method public static blacklist getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Z)Landroid/content/pm/parsing/result/ParseResult;
    .registers 9
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p2, "skipVerify"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/parsing/pkg/ParsedPackage;",
            "Z)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/content/pm/SigningDetails;",
            ">;"
        }
    .end annotation

    .line 3204
    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v2

    .line 3205
    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v3

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v4

    .line 3204
    move-object v0, p0

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZI[Ljava/lang/String;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Z)Landroid/content/pm/parsing/result/ParseResult;
    .registers 9
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "skipVerify"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Z)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/content/pm/SigningDetails;",
            ">;"
        }
    .end annotation

    .line 3211
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isStaticSharedLibrary()Z

    move-result v2

    .line 3212
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v3

    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v4

    .line 3211
    move-object v0, p0

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZI[Ljava/lang/String;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZI[Ljava/lang/String;Z)Landroid/content/pm/parsing/result/ParseResult;
    .registers 21
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "baseApkPath"    # Ljava/lang/String;
    .param p2, "isStaticSharedLibrary"    # Z
    .param p3, "targetSdkVersion"    # I
    .param p4, "splitCodePaths"    # [Ljava/lang/String;
    .param p5, "skipVerify"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/lang/String;",
            "ZI[",
            "Ljava/lang/String;",
            "Z)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/content/pm/SigningDetails;",
            ">;"
        }
    .end annotation

    .line 3227
    move-object v7, p0

    move-object/from16 v8, p4

    sget-object v9, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    .line 3229
    .local v9, "signingDetails":Landroid/content/pm/SigningDetails;
    const-string v0, "collectCertificates"

    const-wide/32 v10, 0x40000

    invoke-static {v10, v11, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3231
    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p5

    move/from16 v4, p2

    move-object v5, v9

    move/from16 v6, p3

    :try_start_17
    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZZLandroid/content/pm/SigningDetails;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 3239
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 3240
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_25
    .catchall {:try_start_17 .. :try_end_25} :catchall_7f

    .line 3265
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 3240
    return-object v1

    .line 3243
    :cond_29
    :try_start_29
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/content/pm/SigningDetails;
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_7f

    .line 3244
    .end local v9    # "signingDetails":Landroid/content/pm/SigningDetails;
    .local v5, "signingDetails":Landroid/content/pm/SigningDetails;
    :try_start_30
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "framework/framework-res.apk"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v1

    .line 3246
    .local v9, "frameworkRes":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1
    :try_end_40
    .catchall {:try_start_30 .. :try_end_40} :catchall_7a

    .line 3247
    move-object/from16 v12, p1

    :try_start_42
    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    move v13, v1

    .line 3248
    .local v13, "isFrameworkResSplit":Z
    invoke-static/range {p4 .. p4}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_73

    if-nez v13, :cond_73

    .line 3249
    const/4 v1, 0x0

    move v14, v1

    .local v14, "i":I
    :goto_51
    array-length v1, v8

    if-ge v14, v1, :cond_73

    .line 3250
    aget-object v2, v8, v14

    move-object v1, p0

    move/from16 v3, p5

    move/from16 v4, p2

    move/from16 v6, p3

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZZLandroid/content/pm/SigningDetails;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    move-object v0, v1

    .line 3258
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_70

    .line 3259
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_6c
    .catchall {:try_start_42 .. :try_end_6c} :catchall_78

    .line 3265
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 3259
    return-object v1

    .line 3249
    :cond_70
    add-int/lit8 v14, v14, 0x1

    goto :goto_51

    .line 3263
    .end local v14    # "i":I
    :cond_73
    nop

    .line 3265
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 3263
    return-object v0

    .line 3265
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    .end local v9    # "frameworkRes":Ljava/io/File;
    .end local v13    # "isFrameworkResSplit":Z
    :catchall_78
    move-exception v0

    goto :goto_7d

    :catchall_7a
    move-exception v0

    move-object/from16 v12, p1

    :goto_7d
    move-object v9, v5

    goto :goto_82

    .end local v5    # "signingDetails":Landroid/content/pm/SigningDetails;
    .local v9, "signingDetails":Landroid/content/pm/SigningDetails;
    :catchall_7f
    move-exception v0

    move-object/from16 v12, p1

    :goto_82
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 3266
    throw v0
.end method

.method public static blacklist getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZZLandroid/content/pm/SigningDetails;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 10
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "baseCodePath"    # Ljava/lang/String;
    .param p2, "skipVerify"    # Z
    .param p3, "isStaticSharedLibrary"    # Z
    .param p4, "existingSigningDetails"    # Landroid/content/pm/SigningDetails;
    .param p5, "targetSdk"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/lang/String;",
            "ZZ",
            "Landroid/content/pm/SigningDetails;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/content/pm/SigningDetails;",
            ">;"
        }
    .end annotation

    .line 3273
    invoke-static {p5}, Landroid/util/apk/ApkSignatureVerifier;->getMinimumSignatureSchemeVersionForTargetSdk(I)I

    move-result v0

    .line 3275
    .local v0, "minSignatureScheme":I
    if-eqz p3, :cond_7

    .line 3277
    const/4 v0, 0x2

    .line 3280
    :cond_7
    if-eqz p2, :cond_e

    .line 3282
    invoke-static {p0, p1, v0}, Landroid/util/apk/ApkSignatureVerifier;->unsafeGetCertsWithoutVerification(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .local v1, "verified":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    goto :goto_12

    .line 3285
    .end local v1    # "verified":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    :cond_e
    invoke-static {p0, p1, v0}, Landroid/util/apk/ApkSignatureVerifier;->verify(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 3288
    .restart local v1    # "verified":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    :goto_12
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 3289
    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 3295
    :cond_1d
    sget-object v2, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    if-ne p4, v2, :cond_22

    .line 3296
    return-object v1

    .line 3298
    :cond_22
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/SigningDetails;

    invoke-static {p4, v2}, Landroid/content/pm/Signature;->areExactMatch(Landroid/content/pm/SigningDetails;Landroid/content/pm/SigningDetails;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 3299
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " has mismatched certificates"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x68

    invoke-interface {p0, v3, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 3303
    :cond_48
    invoke-interface {p0, p4}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "apkPath"    # Ljava/lang/String;

    .line 557
    const/4 v0, 0x0

    .line 558
    .local v0, "volumeUuid":Ljava/lang/String;
    const-string v1, "/mnt/expand/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 559
    const/16 v2, 0x2f

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 560
    .local v2, "end":I
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 562
    .end local v2    # "end":I
    :cond_1b
    return-object v0
.end method

.method private static blacklist hasDomainURLs(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)Z
    .registers 11
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2858
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getActivities()Ljava/util/List;

    move-result-object v0

    .line 2859
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 2860
    .local v1, "activitiesSize":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_9
    if-ge v2, v1, :cond_4f

    .line 2861
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2862
    .local v3, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getIntents()Ljava/util/List;

    move-result-object v4

    .line 2863
    .local v4, "filters":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 2864
    .local v5, "filtersSize":I
    const/4 v6, 0x0

    .local v6, "filtersIndex":I
    :goto_1a
    if-ge v6, v5, :cond_4c

    .line 2865
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;

    invoke-interface {v7}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v7

    .line 2866
    .local v7, "aii":Landroid/content/IntentFilter;
    const-string v8, "android.intent.action.VIEW"

    invoke-virtual {v7, v8}, Landroid/content/IntentFilter;->hasAction(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2f

    goto :goto_47

    .line 2867
    :cond_2f
    invoke-virtual {v7, v8}, Landroid/content/IntentFilter;->hasAction(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_36

    goto :goto_47

    .line 2868
    :cond_36
    const-string v8, "http"

    invoke-virtual {v7, v8}, Landroid/content/IntentFilter;->hasDataScheme(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4a

    .line 2869
    const-string v8, "https"

    invoke-virtual {v7, v8}, Landroid/content/IntentFilter;->hasDataScheme(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_47

    goto :goto_4a

    .line 2864
    .end local v7    # "aii":Landroid/content/IntentFilter;
    :cond_47
    :goto_47
    add-int/lit8 v6, v6, 0x1

    goto :goto_1a

    .line 2870
    .restart local v7    # "aii":Landroid/content/IntentFilter;
    :cond_4a
    :goto_4a
    const/4 v8, 0x1

    return v8

    .line 2860
    .end local v3    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    .end local v4    # "filters":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;>;"
    .end local v5    # "filtersSize":I
    .end local v6    # "filtersIndex":I
    .end local v7    # "aii":Landroid/content/IntentFilter;
    :cond_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 2874
    .end local v2    # "index":I
    :cond_4f
    const/4 v2, 0x0

    return v2
.end method

.method private static blacklist nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;
    .registers 4
    .param p0, "allowedChangingConfigs"    # I
    .param p1, "attribute"    # I
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 3401
    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist nonResString(ILandroid/content/res/TypedArray;)Ljava/lang/String;
    .registers 3
    .param p0, "index"    # I
    .param p1, "sa"    # Landroid/content/res/TypedArray;

    .line 3405
    invoke-virtual {p1, p0}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist parseAdditionalCertificates(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 11
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2787
    sget-object v0, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    .line 2788
    .local v0, "certSha256Digests":[Ljava/lang/String;
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    .line 2790
    .local v1, "depth":I
    :goto_6
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v2

    move v3, v2

    .local v3, "type":I
    const/4 v4, 0x1

    if-eq v2, v4, :cond_7c

    const/4 v2, 0x3

    if-ne v3, v2, :cond_17

    .line 2792
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    if-le v2, v1, :cond_7c

    .line 2793
    :cond_17
    const/4 v2, 0x2

    if-eq v3, v2, :cond_1b

    .line 2794
    goto :goto_6

    .line 2796
    :cond_1b
    sget-object v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v2, p2}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 2797
    goto :goto_6

    .line 2800
    :cond_24
    invoke-interface {p2}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2801
    .local v2, "nodeName":Ljava/lang/String;
    const-string v4, "additional-certificate"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 2802
    sget-object v4, Lcom/android/internal/R$styleable;->AndroidManifestAdditionalCertificate:[I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 2805
    .local v4, "sa":Landroid/content/res/TypedArray;
    const/4 v5, 0x0

    :try_start_37
    invoke-virtual {v4, v5}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v5

    .line 2808
    .local v5, "certSha256Digest":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5c

    .line 2809
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Bad additional-certificate declaration with empty certDigest:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6
    :try_end_58
    .catchall {:try_start_37 .. :try_end_58} :catchall_76

    .line 2820
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 2809
    return-object v6

    .line 2816
    :cond_5c
    :try_start_5c
    const-string v6, ":"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 2817
    const-class v6, Ljava/lang/String;

    invoke-static {v6, v0, v5}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;
    :try_end_71
    .catchall {:try_start_5c .. :try_end_71} :catchall_76

    move-object v0, v6

    .line 2820
    .end local v5    # "certSha256Digest":Ljava/lang/String;
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 2821
    goto :goto_7b

    .line 2820
    :catchall_76
    move-exception v5

    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 2821
    throw v5

    .line 2823
    .end local v2    # "nodeName":Ljava/lang/String;
    .end local v4    # "sa":Landroid/content/res/TypedArray;
    :cond_7b
    :goto_7b
    goto :goto_6

    .line 2825
    :cond_7c
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist parseAdoptPermissions(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 3074
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestOriginalPackage:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 3076
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-static {v1, v1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v1

    .line 3077
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_10

    .line 3078
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addAdoptPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3080
    :cond_10
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    .line 3082
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3080
    return-object v2

    .line 3082
    .end local v1    # "name":Ljava/lang/String;
    :catchall_18
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3083
    throw v1
.end method

.method private static blacklist parseAttribution(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 6
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1312
    invoke-static {p2, p3, p0}, Lcom/android/internal/pm/pkg/component/ParsedAttributionUtils;->parseAttribution(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1314
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedAttribution;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1315
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1317
    :cond_f
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedAttribution;

    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addAttribution(Lcom/android/internal/pm/pkg/component/ParsedAttribution;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private blacklist parseBaseApk(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;Ljava/lang/String;Lcom/android/internal/pm/split/SplitAssetLoader;IZ)Landroid/content/pm/parsing/result/ParseResult;
    .registers 28
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "apkFile"    # Ljava/io/File;
    .param p3, "codePath"    # Ljava/lang/String;
    .param p4, "assetLoader"    # Lcom/android/internal/pm/split/SplitAssetLoader;
    .param p5, "flags"    # I
    .param p6, "shouldSkipComponents"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/split/SplitAssetLoader;",
            "IZ)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 568
    move-object/from16 v9, p1

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    .line 570
    .local v10, "apkPath":Ljava/lang/String;
    invoke-static {v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 576
    .local v11, "volumeUuid":Ljava/lang/String;
    :try_start_a
    invoke-interface/range {p4 .. p4}, Lcom/android/internal/pm/split/SplitAssetLoader;->getBaseAssetManager()Landroid/content/res/AssetManager;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_e} :catch_199

    move-object v12, v0

    .line 580
    .local v12, "assets":Landroid/content/res/AssetManager;
    nop

    .line 581
    invoke-virtual {v12, v10}, Landroid/content/res/AssetManager;->findCookieForPath(Ljava/lang/String;)I

    move-result v13

    .line 582
    .local v13, "cookie":I
    if-nez v13, :cond_30

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed adding asset path: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x65

    invoke-interface {v9, v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 587
    :cond_30
    :try_start_30
    const-string v0, "AndroidManifest.xml"

    invoke-virtual {v12, v13, v0}, Landroid/content/res/AssetManager;->openXmlResourceParser(ILjava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_36} :catch_17c

    move-object v14, v0

    .line 589
    .local v14, "parser":Landroid/content/res/XmlResourceParser;
    :try_start_37
    new-instance v5, Landroid/content/res/Resources;
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_16a

    move-object/from16 v15, p0

    :try_start_3b
    iget-object v0, v15, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    const/4 v1, 0x0

    invoke-direct {v5, v12, v0, v1}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    .line 591
    .local v5, "res":Landroid/content/res/Resources;
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v4, p3

    move-object v6, v14

    move/from16 v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApk(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object v1, v0

    .line 593
    .local v1, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 594
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getErrorCode()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 595
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 596
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 594
    invoke-interface {v9, v0, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_89
    .catchall {:try_start_3b .. :try_end_89} :catchall_168

    .line 648
    if-eqz v14, :cond_8e

    :try_start_8b
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_8e} :catch_17a

    .line 594
    :cond_8e
    return-object v0

    .line 599
    :cond_8f
    :try_start_8f
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-object v2, v0

    .line 600
    .local v2, "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    invoke-virtual {v12}, Landroid/content/res/AssetManager;->containsAllocatedTable()Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 601
    const-string v0, "Targeting R+ (version 30 and above) requires the resources.arsc of installed APKs to be stored uncompressed and aligned on a 4-byte boundary"

    const-wide/32 v3, 0x7e97bf3

    invoke-interface {v9, v0, v3, v4}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 606
    .local v0, "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v3

    if-eqz v3, :cond_bc

    .line 607
    nop

    .line 608
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    .line 607
    const/16 v4, -0x7c

    invoke-interface {v9, v4, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_b6
    .catchall {:try_start_8f .. :try_end_b6} :catchall_168

    .line 648
    if-eqz v14, :cond_bb

    :try_start_b8
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_bb} :catch_17a

    .line 607
    :cond_bb
    return-object v3

    .line 612
    .end local v0    # "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_bc
    :try_start_bc
    invoke-interface/range {p4 .. p4}, Lcom/android/internal/pm/split/SplitAssetLoader;->getBaseApkAssets()Landroid/content/res/ApkAssets;

    move-result-object v0
    :try_end_c0
    .catchall {:try_start_bc .. :try_end_c0} :catchall_168

    move-object v3, v0

    .line 613
    .local v3, "apkAssets":Landroid/content/res/ApkAssets;
    const/4 v4, 0x0

    .line 615
    .local v4, "definesOverlayable":Z
    :try_start_c2
    invoke-virtual {v3}, Landroid/content/res/ApkAssets;->definesOverlayable()Z

    move-result v0
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_c6} :catch_c8
    .catchall {:try_start_c2 .. :try_end_c6} :catchall_168

    move v4, v0

    .line 618
    goto :goto_c9

    .line 616
    :catch_c8
    move-exception v0

    .line 620
    :goto_c9
    if-eqz v4, :cond_12f

    .line 621
    :try_start_cb
    invoke-virtual {v12}, Landroid/content/res/AssetManager;->getAssignedPackageIdentifiers()Landroid/util/SparseArray;

    move-result-object v0

    .line 622
    .local v0, "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v6

    .line 623
    .local v6, "size":I
    const/4 v7, 0x0

    .local v7, "index":I
    :goto_d4
    if-ge v7, v6, :cond_12a

    .line 624
    invoke-virtual {v0, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 625
    .local v8, "packageName":Ljava/lang/String;
    invoke-virtual {v12, v8}, Landroid/content/res/AssetManager;->getOverlayableMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v16

    move-object/from16 v17, v16

    .line 626
    .local v17, "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v16, v0

    move-object/from16 v0, v17

    .end local v17    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v0, "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v16, "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    if-eqz v0, :cond_11f

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_11f

    .line 627
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_f6
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_11a

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/String;

    move-object/from16 v19, v18

    .line 628
    .local v19, "overlayable":Ljava/lang/String;
    move-object/from16 v18, v1

    move-object/from16 v1, v19

    .end local v19    # "overlayable":Ljava/lang/String;
    .local v1, "overlayable":Ljava/lang/String;
    .local v18, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v0

    .end local v0    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v20, "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/String;

    invoke-interface {v2, v1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addOverlayable(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 629
    move-object/from16 v1, v18

    move-object/from16 v0, v20

    .end local v1    # "overlayable":Ljava/lang/String;
    goto :goto_f6

    .line 627
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v20    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v0    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v1, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :cond_11a
    move-object/from16 v20, v0

    move-object/from16 v18, v1

    .end local v0    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .restart local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .restart local v20    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_123

    .line 626
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v20    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v0    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :cond_11f
    move-object/from16 v20, v0

    move-object/from16 v18, v1

    .line 623
    .end local v0    # "overlayableToActor":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v8    # "packageName":Ljava/lang/String;
    .restart local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :goto_123
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    goto :goto_d4

    .end local v16    # "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .local v0, "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :cond_12a
    move-object/from16 v16, v0

    move-object/from16 v18, v1

    .end local v0    # "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .restart local v16    # "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    goto :goto_131

    .line 620
    .end local v6    # "size":I
    .end local v7    # "index":I
    .end local v16    # "packageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .restart local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :cond_12f
    move-object/from16 v18, v1

    .line 634
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .restart local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :goto_131
    invoke-interface {v2, v11}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 636
    and-int/lit8 v0, p5, 0x20

    if-eqz v0, :cond_159

    .line 637
    nop

    .line 638
    const/4 v0, 0x0

    invoke-static {v9, v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 639
    .local v0, "ret":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_14e

    .line 640
    invoke-interface {v9, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_148
    .catchall {:try_start_cb .. :try_end_148} :catchall_168

    .line 648
    if-eqz v14, :cond_14d

    :try_start_14a
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_14d
    .catch Ljava/lang/Exception; {:try_start_14a .. :try_end_14d} :catch_17a

    .line 640
    :cond_14d
    return-object v1

    .line 642
    :cond_14e
    :try_start_14e
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/SigningDetails;

    invoke-interface {v2, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 643
    nop

    .end local v0    # "ret":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    goto :goto_15e

    .line 644
    :cond_159
    sget-object v0, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    invoke-interface {v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 647
    :goto_15e
    invoke-interface {v9, v2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_162
    .catchall {:try_start_14e .. :try_end_162} :catchall_168

    .line 648
    if-eqz v14, :cond_167

    :try_start_164
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_167
    .catch Ljava/lang/Exception; {:try_start_164 .. :try_end_167} :catch_17a

    .line 647
    :cond_167
    return-object v0

    .line 587
    .end local v2    # "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .end local v3    # "apkAssets":Landroid/content/res/ApkAssets;
    .end local v4    # "definesOverlayable":Z
    .end local v5    # "res":Landroid/content/res/Resources;
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    :catchall_168
    move-exception v0

    goto :goto_16d

    :catchall_16a
    move-exception v0

    move-object/from16 v15, p0

    :goto_16d
    move-object v1, v0

    if-eqz v14, :cond_179

    :try_start_170
    invoke-interface {v14}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_173
    .catchall {:try_start_170 .. :try_end_173} :catchall_174

    goto :goto_179

    :catchall_174
    move-exception v0

    move-object v2, v0

    :try_start_176
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v10    # "apkPath":Ljava/lang/String;
    .end local v11    # "volumeUuid":Ljava/lang/String;
    .end local v12    # "assets":Landroid/content/res/AssetManager;
    .end local v13    # "cookie":I
    .end local p0    # "this":Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
    .end local p1    # "input":Landroid/content/pm/parsing/result/ParseInput;
    .end local p2    # "apkFile":Ljava/io/File;
    .end local p3    # "codePath":Ljava/lang/String;
    .end local p4    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local p5    # "flags":I
    .end local p6    # "shouldSkipComponents":Z
    :cond_179
    :goto_179
    throw v1
    :try_end_17a
    .catch Ljava/lang/Exception; {:try_start_176 .. :try_end_17a} :catch_17a

    .line 648
    .end local v14    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "apkPath":Ljava/lang/String;
    .restart local v11    # "volumeUuid":Ljava/lang/String;
    .restart local v12    # "assets":Landroid/content/res/AssetManager;
    .restart local v13    # "cookie":I
    .restart local p0    # "this":Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
    .restart local p1    # "input":Landroid/content/pm/parsing/result/ParseInput;
    .restart local p2    # "apkFile":Ljava/io/File;
    .restart local p3    # "codePath":Ljava/lang/String;
    .restart local p4    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local p5    # "flags":I
    .restart local p6    # "shouldSkipComponents":Z
    :catch_17a
    move-exception v0

    goto :goto_17f

    :catch_17c
    move-exception v0

    move-object/from16 v15, p0

    .line 649
    .local v0, "e":Ljava/lang/Exception;
    :goto_17f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to read manifest from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0x66

    invoke-interface {v9, v2, v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;Ljava/lang/Exception;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 577
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v12    # "assets":Landroid/content/res/AssetManager;
    .end local v13    # "cookie":I
    :catch_199
    move-exception v0

    move-object/from16 v15, p0

    move-object v1, v0

    move-object v0, v1

    .line 578
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_1a8

    const/4 v1, -0x2

    goto :goto_1aa

    .line 579
    :cond_1a8
    const/16 v1, -0x64

    :goto_1aa
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 578
    invoke-interface {v9, v1, v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;Ljava/lang/Exception;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private blacklist parseBaseApk(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;
    .registers 29
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "apkPath"    # Ljava/lang/String;
    .param p3, "codePath"    # Ljava/lang/String;
    .param p4, "res"    # Landroid/content/res/Resources;
    .param p5, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p6, "flags"    # I
    .param p7, "shouldSkipComponents"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "IZ)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 702
    move-object/from16 v9, p1

    move-object/from16 v10, p5

    .line 703
    invoke-static {v9, v10}, Landroid/content/pm/parsing/ApkLiteParseUtils;->parsePackageSplitNames(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v11

    .line 704
    .local v11, "packageSplitResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v11}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 705
    invoke-interface {v9, v11}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 708
    :cond_13
    invoke-interface {v11}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/util/Pair;

    .line 709
    .local v12, "packageSplit":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/String;

    .line 710
    .local v19, "pkgName":Ljava/lang/String;
    iget-object v0, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .line 712
    .local v8, "splitName":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Expected base APK, but found split "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x6a

    invoke-interface {v9, v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 719
    :cond_45
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifest:[I

    move-object/from16 v7, p4

    invoke-virtual {v7, v10, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v20

    .line 721
    .local v20, "manifestArray":Landroid/content/res/TypedArray;
    :try_start_4d
    const-string v0, "coreApp"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v10, v2, v0, v1}, Landroid/content/res/XmlResourceParser;->getAttributeBooleanValue(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v18

    .line 723
    .local v18, "isCoreApp":Z
    move-object/from16 v6, p0

    iget-object v13, v6, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    move-object/from16 v14, v19

    move-object/from16 v15, p2

    move-object/from16 v16, p3

    move-object/from16 v17, v20

    invoke-interface/range {v13 .. v18}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->startParsingPackage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0
    :try_end_65
    .catchall {:try_start_4d .. :try_end_65} :catchall_8f

    .line 725
    .local v0, "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    nop

    .line 726
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v0

    move-object/from16 v4, v20

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object v13, v8

    .end local v8    # "splitName":Ljava/lang/String;
    .local v13, "splitName":Ljava/lang/String;
    move/from16 v8, p7

    :try_start_76
    invoke-direct/range {v1 .. v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApkTags(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 728
    .local v1, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2
    :try_end_7e
    .catchall {:try_start_76 .. :try_end_7e} :catchall_8d

    if-eqz v2, :cond_85

    .line 729
    nop

    .line 734
    invoke-virtual/range {v20 .. v20}, Landroid/content/res/TypedArray;->recycle()V

    .line 729
    return-object v1

    .line 732
    :cond_85
    :try_start_85
    invoke-interface {v9, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_89
    .catchall {:try_start_85 .. :try_end_89} :catchall_8d

    .line 734
    invoke-virtual/range {v20 .. v20}, Landroid/content/res/TypedArray;->recycle()V

    .line 732
    return-object v2

    .line 734
    .end local v0    # "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v18    # "isCoreApp":Z
    :catchall_8d
    move-exception v0

    goto :goto_91

    .end local v13    # "splitName":Ljava/lang/String;
    .restart local v8    # "splitName":Ljava/lang/String;
    :catchall_8f
    move-exception v0

    move-object v13, v8

    .end local v8    # "splitName":Ljava/lang/String;
    .restart local v13    # "splitName":Ljava/lang/String;
    :goto_91
    invoke-virtual/range {v20 .. v20}, Landroid/content/res/TypedArray;->recycle()V

    .line 735
    throw v0
.end method

.method private blacklist parseBaseApkTag(Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 8
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p3, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p4, "res"    # Landroid/content/res/Resources;
    .param p5, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p6, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1082
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1a8

    :cond_7
    goto/16 :goto_12f

    :sswitch_9
    const-string v0, "compatible-screens"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x14

    goto/16 :goto_130

    :sswitch_15
    const-string v0, "uses-feature"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xb

    goto/16 :goto_130

    :sswitch_21
    const-string v0, "uses-permission-sdk-m"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    goto/16 :goto_130

    :sswitch_2d
    const-string v0, "feature-group"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    goto/16 :goto_130

    :sswitch_39
    const-string v0, "protected-broadcast"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xf

    goto/16 :goto_130

    :sswitch_45
    const-string v0, "uses-permission-sdk-23"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x9

    goto/16 :goto_130

    :sswitch_51
    const-string v0, "supports-screens"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xe

    goto/16 :goto_130

    :sswitch_5d
    const-string v0, "install-constraints"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x18

    goto/16 :goto_130

    :sswitch_69
    const-string v0, "queries"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x19

    goto/16 :goto_130

    :sswitch_75
    const-string v0, "adopt-permissions"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x12

    goto/16 :goto_130

    :sswitch_81
    const-string v0, "uses-permission"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x7

    goto/16 :goto_130

    :sswitch_8c
    const-string v0, "instrumentation"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    goto/16 :goto_130

    :sswitch_98
    const-string v0, "key-sets"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto/16 :goto_130

    :sswitch_a3
    const-string v0, "supports-input"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x15

    goto/16 :goto_130

    :sswitch_af
    const-string v0, "uses-gl-texture"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x13

    goto/16 :goto_130

    :sswitch_bb
    const-string v0, "eat-comment"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x16

    goto/16 :goto_130

    :sswitch_c7
    const-string v0, "permission-group"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto :goto_130

    :sswitch_d1
    const-string v0, "uses-sdk"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xd

    goto :goto_130

    :sswitch_dc
    const-string v0, "attribution"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_130

    :sswitch_e6
    const-string v0, "permission"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_130

    :sswitch_f0
    const-string v0, "feature"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_130

    :sswitch_fa
    const-string v0, "restrict-update"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x17

    goto :goto_130

    :sswitch_105
    const-string v0, "overlay"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_130

    :sswitch_10f
    const-string v0, "original-package"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x11

    goto :goto_130

    :sswitch_11a
    const-string v0, "permission-tree"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto :goto_130

    :sswitch_124
    const-string v0, "uses-configuration"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa

    goto :goto_130

    :goto_12f
    const/4 v0, -0x1

    :goto_130
    packed-switch v0, :pswitch_data_212

    .line 1133
    const-string v0, "<manifest>"

    invoke-static {v0, p3, p5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1131
    :pswitch_13a
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseQueries(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1128
    :pswitch_13f
    iget-object v0, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 1129
    invoke-interface {v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->getInstallConstraintsAllowlist()Ljava/util/Set;

    move-result-object v0

    .line 1128
    invoke-static {p2, p3, p4, p5, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseInstallConstraints(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/util/Set;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1126
    :pswitch_14a
    invoke-static {p6, p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseRestrictUpdateHash(ILandroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1123
    :pswitch_14f
    invoke-static {p5}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 1124
    invoke-interface {p2, p3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1117
    :pswitch_157
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseAdoptPermissions(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1115
    :pswitch_15c
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseOriginalPackage(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1113
    :pswitch_161
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseInstrumentation(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1111
    :pswitch_166
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseProtectedBroadcast(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1109
    :pswitch_16b
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSupportScreens(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1107
    :pswitch_170
    invoke-static {p2, p3, p4, p5, p6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesSdk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1105
    :pswitch_175
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseFeatureGroup(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1103
    :pswitch_17a
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesFeature(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1101
    :pswitch_17f
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesConfiguration(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1099
    :pswitch_184
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesPermission(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1095
    :pswitch_189
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parsePermissionTree(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1093
    :pswitch_18e
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parsePermission(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1091
    :pswitch_193
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parsePermissionGroup(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1089
    :pswitch_198
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseAttribution(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1086
    :pswitch_19d
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseKeySets(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1084
    :pswitch_1a2
    invoke-static {p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseOverlay(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_1a8
    .sparse-switch
        -0x69b7c34b -> :sswitch_124
        -0x6366e724 -> :sswitch_11a
        -0x420dbfb6 -> :sswitch_10f
        -0x410bbbb0 -> :sswitch_105
        -0x3b806306 -> :sswitch_fa
        -0x3a5d850a -> :sswitch_f0
        -0x1eda3a31 -> :sswitch_e6
        -0x12786f81 -> :sswitch_dc
        -0xfe5a947 -> :sswitch_d1
        -0xa2d06ff -> :sswitch_c7
        -0x7b47f16 -> :sswitch_bb
        0x71978d4 -> :sswitch_af
        0x14d5f341 -> :sswitch_a3
        0x1b1d76ff -> :sswitch_98
        0x20752f6e -> :sswitch_8c
        0x23c12e70 -> :sswitch_81
        0x25af09e7 -> :sswitch_75
        0x270bd766 -> :sswitch_69
        0x33694d04 -> :sswitch_5d
        0x3573e73e -> :sswitch_51
        0x501aeeb1 -> :sswitch_45
        0x55ccf562 -> :sswitch_39
        0x6446f4e8 -> :sswitch_2d
        0x65ae49fd -> :sswitch_21
        0x6adbbdf5 -> :sswitch_15
        0x6c5ff78e -> :sswitch_9
    .end sparse-switch

    :pswitch_data_212
    .packed-switch 0x0
        :pswitch_1a2
        :pswitch_19d
        :pswitch_198
        :pswitch_198
        :pswitch_193
        :pswitch_18e
        :pswitch_189
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_17f
        :pswitch_17a
        :pswitch_175
        :pswitch_170
        :pswitch_16b
        :pswitch_166
        :pswitch_161
        :pswitch_15c
        :pswitch_157
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_14a
        :pswitch_13f
        :pswitch_13a
    .end packed-switch
.end method

.method private blacklist parseBaseApkTags(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;
    .registers 29
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "sa"    # Landroid/content/res/TypedArray;
    .param p4, "res"    # Landroid/content/res/Resources;
    .param p5, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p6, "flags"    # I
    .param p7, "shouldSkipComponents"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/TypedArray;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "IZ)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 963
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p5

    move/from16 v11, p6

    invoke-static/range {p1 .. p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSharedUser(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v12

    .line 964
    .local v12, "sharedUserResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v12}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 965
    return-object v12

    .line 968
    :cond_15
    const-string v0, "updatableSystem"

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-interface {v10, v13, v0, v14}, Landroid/content/res/XmlResourceParser;->getAttributeBooleanValue(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    .line 970
    .local v15, "updatableSystem":Z
    const-string v0, "emergencyInstaller"

    invoke-interface {v10, v13, v0}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 973
    .local v6, "emergencyInstaller":Ljava/lang/String;
    const/4 v0, -0x1

    const/4 v1, 0x4

    invoke-static {v0, v1, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInteger(IILandroid/content/res/TypedArray;)I

    move-result v0

    invoke-interface {v8, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setInstallLocation(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 975
    const/4 v1, 0x7

    invoke-static {v14, v1, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInteger(IILandroid/content/res/TypedArray;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTargetSandboxVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    and-int/lit8 v1, v11, 0x8

    if-eqz v1, :cond_3c

    move v1, v14

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    .line 978
    :goto_3d
    invoke-interface {v0, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 979
    invoke-interface {v0, v15}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUpdatableSystem(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 980
    invoke-interface {v0, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 982
    const/4 v0, 0x0

    .line 983
    .local v0, "foundApp":Z
    invoke-interface/range {p5 .. p5}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    move/from16 v16, v0

    .line 985
    .end local v0    # "foundApp":Z
    .local v5, "depth":I
    .local v16, "foundApp":Z
    :goto_4f
    invoke-interface/range {p5 .. p5}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move v4, v0

    .local v4, "type":I
    if-eq v0, v14, :cond_df

    const/4 v0, 0x3

    if-ne v4, v0, :cond_68

    .line 987
    invoke-interface/range {p5 .. p5}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    if-le v0, v5, :cond_60

    goto :goto_68

    :cond_60
    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v20, v6

    goto/16 :goto_e5

    .line 988
    :cond_68
    :goto_68
    const/4 v0, 0x2

    if-eq v4, v0, :cond_6c

    .line 989
    goto :goto_4f

    .line 991
    :cond_6c
    sget-object v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v0, v10}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 992
    goto :goto_4f

    .line 995
    :cond_75
    invoke-interface/range {p5 .. p5}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 999
    .local v3, "tagName":Ljava/lang/String;
    const-string v0, "application"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 1000
    if-eqz v16, :cond_97

    .line 1004
    const-string v0, "PackageParsing"

    const-string v1, "<manifest> has more than one <application>"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    invoke-interface {v7, v13}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v20, v6

    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_ce

    .line 1008
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_97
    const/16 v16, 0x1

    .line 1009
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v17, v3

    .end local v3    # "tagName":Ljava/lang/String;
    .local v17, "tagName":Ljava/lang/String;
    move-object/from16 v3, p4

    move/from16 v18, v4

    .end local v4    # "type":I
    .local v18, "type":I
    move-object/from16 v4, p5

    move/from16 v19, v5

    .end local v5    # "depth":I
    .local v19, "depth":I
    move/from16 v5, p6

    move-object/from16 v20, v6

    .end local v6    # "emergencyInstaller":Ljava/lang/String;
    .local v20, "emergencyInstaller":Ljava/lang/String;
    move/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApplication(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_ce

    .line 1013
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "tagName":Ljava/lang/String;
    .end local v18    # "type":I
    .end local v19    # "depth":I
    .end local v20    # "emergencyInstaller":Ljava/lang/String;
    .restart local v3    # "tagName":Ljava/lang/String;
    .restart local v4    # "type":I
    .restart local v5    # "depth":I
    .restart local v6    # "emergencyInstaller":Ljava/lang/String;
    :cond_b4
    move-object/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v20, v6

    .end local v3    # "tagName":Ljava/lang/String;
    .end local v4    # "type":I
    .end local v5    # "depth":I
    .end local v6    # "emergencyInstaller":Ljava/lang/String;
    .restart local v17    # "tagName":Ljava/lang/String;
    .restart local v18    # "type":I
    .restart local v19    # "depth":I
    .restart local v20    # "emergencyInstaller":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApkTag(Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1016
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :goto_ce
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_d9

    .line 1017
    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1019
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "tagName":Ljava/lang/String;
    :cond_d9
    move/from16 v5, v19

    move-object/from16 v6, v20

    goto/16 :goto_4f

    .line 985
    .end local v18    # "type":I
    .end local v19    # "depth":I
    .end local v20    # "emergencyInstaller":Ljava/lang/String;
    .restart local v4    # "type":I
    .restart local v5    # "depth":I
    .restart local v6    # "emergencyInstaller":Ljava/lang/String;
    :cond_df
    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v20, v6

    .line 1021
    .end local v4    # "type":I
    .end local v5    # "depth":I
    .end local v6    # "emergencyInstaller":Ljava/lang/String;
    .restart local v18    # "type":I
    .restart local v19    # "depth":I
    .restart local v20    # "emergencyInstaller":Ljava/lang/String;
    :goto_e5
    if-nez v16, :cond_105

    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getInstrumentations()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v0

    if-nez v0, :cond_105

    .line 1022
    const-string v0, "<manifest> does not contain an <application> or <instrumentation>"

    const-wide/32 v1, 0x8fcab42

    invoke-interface {v7, v0, v1, v2}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1025
    .local v0, "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_105

    .line 1026
    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1030
    .end local v0    # "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_105
    move-object/from16 v0, p0

    invoke-direct {v0, v7, v8, v11}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->validateBaseApkTags(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private blacklist parseBaseAppBasicFlags(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;)V
    .registers 11
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "sa"    # Landroid/content/res/TypedArray;

    .line 2353
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v0

    .line 2356
    .local v0, "targetSdk":I
    nop

    .line 2358
    const/4 v1, 0x1

    const/16 v2, 0x11

    invoke-static {v1, v2, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v2

    invoke-interface {p1, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBackupAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2359
    const/4 v3, 0x5

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setClearUserDataAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2360
    const/16 v3, 0x36

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setClearUserDataOnFailedRestoreAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2361
    const/16 v3, 0x3b

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAllowNativeHeapPointerTagging(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2362
    const/16 v3, 0x9

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setEnabled(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2363
    const/16 v3, 0x22

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setExtractNativeLibrariesRequested(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2364
    const/4 v3, 0x7

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDeclaredHavingCode(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2366
    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-static {v3, v4, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTaskReparentingAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2367
    const/16 v5, 0x2f

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSaveStateDisallowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2368
    const/16 v5, 0x3a

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCrossProfile(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2369
    const/16 v5, 0xa

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDebuggable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2370
    const/16 v5, 0x26

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2371
    const/16 v5, 0x27

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDirectBootAware(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2372
    const/16 v5, 0x39

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setForceQueryable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2373
    const/16 v5, 0x1f

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setGame(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2374
    const/16 v5, 0x32

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUserDataFragile(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2375
    const/16 v5, 0x18

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLargeHeap(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2376
    const/16 v5, 0x21

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMultiArch(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2377
    const/16 v5, 0x3d

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setPreserveLegacyExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2378
    const/16 v5, 0x1b

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequiredForAllUsers(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2379
    const/16 v5, 0x1a

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRtlSupported(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2380
    const/16 v5, 0xf

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTestOnly(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2381
    const/16 v5, 0x35

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUseEmbeddedDex(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2382
    const/16 v5, 0x31

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setNonSdkApiRequested(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2383
    const/16 v5, 0x14

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVmSafeMode(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2384
    const/16 v5, 0x3c

    invoke-static {v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(ILandroid/content/res/TypedArray;)I

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAutoRevokePermissions(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2385
    const/16 v5, 0x45

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAttributionsAreUserVisible(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2386
    const/16 v5, 0x46

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setResetEnabledSettingsOnAppDataCleared(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2389
    const/16 v5, 0x49

    invoke-static {v3, v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOnBackInvokedCallbackEnabled(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    const/16 v5, 0x1d

    if-lt v0, v5, :cond_12d

    move v6, v1

    goto :goto_12e

    :cond_12d
    move v6, v3

    .line 2391
    :goto_12e
    const/16 v7, 0x37

    invoke-static {v6, v7, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAllowAudioPlaybackCapture(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    if-lt v0, v4, :cond_13c

    move v4, v1

    goto :goto_13d

    :cond_13c
    move v4, v3

    .line 2392
    :goto_13d
    const/16 v6, 0x17

    invoke-static {v4, v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v4

    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setHardwareAccelerated(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    if-ge v0, v5, :cond_14b

    move v4, v1

    goto :goto_14c

    :cond_14b
    move v4, v3

    .line 2393
    :goto_14c
    const/16 v6, 0x38

    invoke-static {v4, v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v4

    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequestLegacyExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    const/16 v4, 0x1c

    if-ge v0, v4, :cond_15c

    move v6, v1

    goto :goto_15d

    :cond_15c
    move v6, v3

    .line 2394
    :goto_15d
    const/16 v7, 0x24

    invoke-static {v6, v7, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCleartextTrafficAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2396
    const/16 v6, 0x19

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUiOptions(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2398
    const/4 v6, -0x1

    const/16 v7, 0x2b

    invoke-static {v6, v7, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCategory(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2400
    const/16 v6, 0x2c

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->aFloat(ILandroid/content/res/TypedArray;)F

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMaxAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2401
    const/16 v6, 0x33

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->aFloat(ILandroid/content/res/TypedArray;)F

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMinAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2403
    const/16 v6, 0x1e

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBannerResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2404
    const/16 v6, 0xd

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDescriptionResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2405
    const/4 v6, 0x2

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setIconResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2406
    const/16 v6, 0x16

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLogoResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2407
    const/16 v6, 0x29

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setNetworkSecurityConfigResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2408
    const/16 v6, 0x2a

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRoundIconResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2409
    invoke-static {v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setThemeResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2411
    const/16 v6, 0x42

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    .line 2410
    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDataExtractionRulesResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2412
    const/16 v6, 0x47

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLocaleConfigResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2414
    const/16 v6, 0x2e

    invoke-static {v6, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->string(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setClassLoaderName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2415
    invoke-static {v5, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->string(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequiredAccountType(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2416
    invoke-static {v4, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->string(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRestrictedAccountType(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2417
    const/16 v4, 0x34

    invoke-static {v4, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->string(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setZygotePreloadName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2419
    const/4 v4, 0x6

    invoke-static {v3, v4, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2420
    const/16 v3, 0x4a

    invoke-static {v1, v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v1

    invoke-interface {v2, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAllowCrossUidActivitySwitchFromBelow(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2424
    return-void
.end method

.method private blacklist parseBaseAppChildTag(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 15
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p4, "res"    # Landroid/content/res/Resources;
    .param p5, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p6, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2434
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_110

    :cond_7
    goto/16 :goto_87

    :sswitch_9
    const-string v0, "uses-package"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa

    goto/16 :goto_88

    :sswitch_15
    const-string v0, "profileable"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xb

    goto/16 :goto_88

    :sswitch_21
    const-string v0, "library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto :goto_88

    :sswitch_2b
    const-string v0, "uses-static-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto :goto_88

    :sswitch_35
    const-string v0, "property"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_88

    :sswitch_3f
    const-string v0, "static-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_88

    :sswitch_49
    const-string v0, "processes"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x9

    goto :goto_88

    :sswitch_54
    const-string v0, "meta-data"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_88

    :sswitch_5e
    const-string v0, "uses-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x7

    goto :goto_88

    :sswitch_68
    const-string v0, "uses-sdk-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_88

    :sswitch_72
    const-string v0, "uses-native-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    goto :goto_88

    :sswitch_7d
    const-string v0, "sdk-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_88

    :goto_87
    const/4 v0, -0x1

    :goto_88
    packed-switch v0, :pswitch_data_142

    .line 2476
    const-string v0, "<application>"

    invoke-static {v0, p3, p5, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2474
    :pswitch_92
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseProfileable(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2472
    :pswitch_97
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2468
    :pswitch_9d
    iget-object v5, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v6, p6

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseProcesses(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;[Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2466
    :pswitch_a9
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesNativeLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2464
    :pswitch_ae
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2462
    :pswitch_b3
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesStaticLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2460
    :pswitch_b8
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesSdkLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2458
    :pswitch_bd
    invoke-static {p3, p4, p5, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2456
    :pswitch_c2
    invoke-static {p3, p4, p5, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseStaticLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2454
    :pswitch_c7
    invoke-static {p3, p4, p5, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSdkLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 2447
    :pswitch_cc
    const/4 v2, 0x0

    const-string v5, "<property>"

    move-object v1, p3

    move-object v3, p4

    move-object v4, p5

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMetaData(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Lcom/android/internal/pm/pkg/component/ParsedComponent;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 2449
    .local v0, "propertyResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_e6

    .line 2450
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$Property;

    invoke-interface {p3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addProperty(Landroid/content/pm/PackageManager$Property;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2452
    :cond_e6
    return-object v0

    .line 2440
    .end local v0    # "propertyResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    :pswitch_e7
    const/4 v3, 0x0

    const-string v6, "<meta-data>"

    move-object v2, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p1

    invoke-static/range {v2 .. v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMetaData(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Lcom/android/internal/pm/pkg/component/ParsedComponent;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 2442
    .local v0, "metaDataResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_10f

    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_10f

    .line 2443
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$Property;

    invoke-interface {p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMetaData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager$Property;->toBundle(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    invoke-interface {p3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMetaData(Landroid/os/Bundle;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2445
    :cond_10f
    return-object v0

    :sswitch_data_110
    .sparse-switch
        -0x6b7c15d8 -> :sswitch_7d
        -0x5fe67eda -> :sswitch_72
        -0x5aaa6a59 -> :sswitch_68
        -0x50de9846 -> :sswitch_5e
        -0x4284098e -> :sswitch_54
        -0x4140b4a3 -> :sswitch_49
        -0x3efb77a4 -> :sswitch_3f
        -0x3b32222b -> :sswitch_35
        0x88b87d -> :sswitch_2b
        0x9e824bb -> :sswitch_21
        0xa9d2283 -> :sswitch_15
        0x751e7745 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_142
    .packed-switch 0x0
        :pswitch_e7
        :pswitch_cc
        :pswitch_c7
        :pswitch_c2
        :pswitch_bd
        :pswitch_b8
        :pswitch_b3
        :pswitch_ae
        :pswitch_a9
        :pswitch_9d
        :pswitch_97
        :pswitch_92
    .end packed-switch
.end method

.method private blacklist parseBaseApplication(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZ)Landroid/content/pm/parsing/result/ParseResult;
    .registers 38
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "res"    # Landroid/content/res/Resources;
    .param p4, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p5, "flags"    # I
    .param p6, "shouldSkipComponents"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "IZ)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1975
    move-object/from16 v8, p0

    move-object/from16 v7, p1

    move-object/from16 v15, p2

    move-object/from16 v14, p3

    move-object/from16 v13, p4

    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 1976
    .local v12, "pkgName":Ljava/lang/String;
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v11

    .line 1978
    .local v11, "targetSdk":I
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestApplication:[I

    invoke-virtual {v14, v13, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v10

    .line 1983
    .local v10, "sa":Landroid/content/res/TypedArray;
    if-nez v10, :cond_2f

    .line 1984
    :try_start_1a
    const-string v0, "<application> does not contain any attributes"

    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 1984
    return-object v0

    .line 2191
    :catchall_24
    move-exception v0

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    move-object v10, v7

    goto/16 :goto_5db

    .line 1987
    :cond_2f
    const/4 v0, 0x3

    const/4 v9, 0x0

    :try_start_31
    invoke-virtual {v10, v0, v9}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1
    :try_end_35
    .catchall {:try_start_31 .. :try_end_35} :catchall_5d2

    move-object v6, v1

    .line 1989
    .local v6, "name":Ljava/lang/String;
    const-string v1, "Empty class name in package "

    if-eqz v6, :cond_72

    .line 1990
    :try_start_3a
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1991
    .local v2, "packageName":Ljava/lang/String;
    invoke-static {v2, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->buildClassName(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 1992
    .local v3, "outInfoName":Ljava/lang/String;
    sget-object v4, Landroid/content/pm/PackageManager;->APP_DETAILS_ACTIVITY_CLASS_NAME:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 1993
    const-string v0, "<application> invalid android:name"

    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_50
    .catchall {:try_start_3a .. :try_end_50} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 1993
    return-object v0

    .line 1994
    :cond_54
    if-nez v3, :cond_6f

    .line 1995
    :try_start_56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_6b
    .catchall {:try_start_56 .. :try_end_6b} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 1995
    return-object v0

    .line 1998
    :cond_6f
    :try_start_6f
    invoke-interface {v15, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setApplicationClassName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_24

    .line 2001
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v3    # "outInfoName":Ljava/lang/String;
    :cond_72
    const/4 v5, 0x1

    :try_start_73
    invoke-virtual {v10, v5}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v2
    :try_end_77
    .catchall {:try_start_73 .. :try_end_77} :catchall_5d2

    move-object v4, v2

    .line 2002
    .local v4, "labelValue":Landroid/util/TypedValue;
    if-eqz v4, :cond_8a

    .line 2003
    :try_start_7a
    iget v2, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLabelResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2004
    iget v2, v4, Landroid/util/TypedValue;->resourceId:I

    if-nez v2, :cond_8a

    .line 2005
    invoke-virtual {v4}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setNonLocalizedLabel(Ljava/lang/CharSequence;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_8a
    .catchall {:try_start_7a .. :try_end_8a} :catchall_24

    .line 2009
    :cond_8a
    :try_start_8a
    invoke-direct {v8, v15, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseAppBasicFlags(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;)V

    .line 2011
    const/4 v3, 0x4

    const/16 v2, 0x400

    invoke-static {v2, v3, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v16
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_5d2

    move-object/from16 v17, v16

    .line 2013
    .local v17, "manageSpaceActivity":Ljava/lang/String;
    move-object/from16 v0, v17

    .end local v17    # "manageSpaceActivity":Ljava/lang/String;
    .local v0, "manageSpaceActivity":Ljava/lang/String;
    if-eqz v0, :cond_c0

    .line 2014
    :try_start_9a
    invoke-static {v12, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->buildClassName(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .line 2017
    .local v17, "manageSpaceActivityName":Ljava/lang/String;
    move-object/from16 v3, v17

    .end local v17    # "manageSpaceActivityName":Ljava/lang/String;
    .local v3, "manageSpaceActivityName":Ljava/lang/String;
    if-nez v3, :cond_bd

    .line 2018
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_b9
    .catchall {:try_start_9a .. :try_end_b9} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2018
    return-object v1

    .line 2021
    :cond_bd
    :try_start_bd
    invoke-interface {v15, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setManageSpaceActivityName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_c0
    .catchall {:try_start_bd .. :try_end_c0} :catchall_24

    .line 2024
    .end local v3    # "manageSpaceActivityName":Ljava/lang/String;
    :cond_c0
    :try_start_c0
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isBackupAllowed()Z

    move-result v3
    :try_end_c4
    .catchall {:try_start_c0 .. :try_end_c4} :catchall_5d2

    if-eqz v3, :cond_13e

    .line 2028
    const/16 v3, 0x10

    :try_start_c8
    invoke-static {v2, v3, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v3

    .line 2030
    .local v3, "backupAgent":Ljava/lang/String;
    if-eqz v3, :cond_120

    .line 2031
    invoke-static {v12, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->buildClassName(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v20, v19

    .line 2032
    .local v20, "backupAgentName":Ljava/lang/String;
    move-object/from16 v9, v20

    .end local v20    # "backupAgentName":Ljava/lang/String;
    .local v9, "backupAgentName":Ljava/lang/String;
    if-nez v9, :cond_f1

    .line 2033
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_ed
    .catchall {:try_start_c8 .. :try_end_ed} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2033
    return-object v1

    .line 2041
    :cond_f1
    :try_start_f1
    invoke-interface {v15, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBackupAgentName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 2042
    move-object/from16 v21, v0

    .end local v0    # "manageSpaceActivity":Ljava/lang/String;
    .local v21, "manageSpaceActivity":Ljava/lang/String;
    const/16 v0, 0x12

    invoke-static {v5, v0, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v0

    invoke-interface {v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setKillAfterRestoreAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 2044
    const/16 v2, 0x15

    const/4 v5, 0x0

    invoke-static {v5, v2, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRestoreAnyVersion(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 2046
    const/16 v2, 0x20

    invoke-static {v5, v2, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setFullBackupOnly(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 2048
    const/16 v2, 0x28

    invoke-static {v5, v2, v10}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBackupInForeground(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_122

    .line 2030
    .end local v9    # "backupAgentName":Ljava/lang/String;
    .end local v21    # "manageSpaceActivity":Ljava/lang/String;
    .restart local v0    # "manageSpaceActivity":Ljava/lang/String;
    :cond_120
    move-object/from16 v21, v0

    .line 2052
    .end local v0    # "manageSpaceActivity":Ljava/lang/String;
    .restart local v21    # "manageSpaceActivity":Ljava/lang/String;
    :goto_122
    const/16 v0, 0x23

    invoke-virtual {v10, v0}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v0

    .line 2054
    .local v0, "v":Landroid/util/TypedValue;
    const/4 v2, 0x0

    .line 2056
    .local v2, "fullBackupContent":I
    if-eqz v0, :cond_140

    .line 2057
    iget v5, v0, Landroid/util/TypedValue;->resourceId:I

    move v2, v5

    .line 2059
    iget v5, v0, Landroid/util/TypedValue;->resourceId:I

    if-nez v5, :cond_13a

    .line 2065
    iget v5, v0, Landroid/util/TypedValue;->data:I

    if-nez v5, :cond_138

    const/4 v5, -0x1

    goto :goto_139

    :cond_138
    const/4 v5, 0x0

    :goto_139
    move v2, v5

    .line 2068
    :cond_13a
    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setFullBackupContentResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_13d
    .catchall {:try_start_f1 .. :try_end_13d} :catchall_24

    goto :goto_140

    .line 2024
    .end local v2    # "fullBackupContent":I
    .end local v3    # "backupAgent":Ljava/lang/String;
    .end local v21    # "manageSpaceActivity":Ljava/lang/String;
    .local v0, "manageSpaceActivity":Ljava/lang/String;
    :cond_13e
    move-object/from16 v21, v0

    .line 2075
    .end local v0    # "manageSpaceActivity":Ljava/lang/String;
    .restart local v21    # "manageSpaceActivity":Ljava/lang/String;
    :cond_140
    :goto_140
    const/16 v0, 0x8

    const/4 v2, 0x0

    :try_start_143
    invoke-virtual {v10, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3
    :try_end_147
    .catchall {:try_start_143 .. :try_end_147} :catchall_5d2

    if-eqz v3, :cond_160

    .line 2077
    const/16 v2, 0x2d

    :try_start_14b
    invoke-virtual {v10, v2}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v2

    .line 2079
    .local v2, "requiredFeature":Ljava/lang/String;
    if-eqz v2, :cond_15c

    iget-object v3, v8, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    invoke-interface {v3, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->hasFeature(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15a

    goto :goto_15c

    :cond_15a
    const/4 v3, 0x0

    goto :goto_15d

    :cond_15c
    :goto_15c
    const/4 v3, 0x1

    :goto_15d
    invoke-interface {v15, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setPersistent(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_160
    .catchall {:try_start_14b .. :try_end_160} :catchall_24

    .line 2082
    .end local v2    # "requiredFeature":Ljava/lang/String;
    :cond_160
    const/16 v2, 0x25

    :try_start_162
    invoke-virtual {v10, v2}, Landroid/content/res/TypedArray;->hasValueOrEmpty(I)Z

    move-result v3
    :try_end_166
    .catchall {:try_start_162 .. :try_end_166} :catchall_5d2

    if-eqz v3, :cond_175

    .line 2083
    const/4 v5, 0x1

    :try_start_169
    invoke-virtual {v10, v2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setResizeableActivity(Ljava/lang/Boolean;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_174
    .catchall {:try_start_169 .. :try_end_174} :catchall_24

    goto :goto_180

    .line 2086
    :cond_175
    const/4 v5, 0x1

    const/16 v2, 0x18

    if-lt v11, v2, :cond_17c

    move v2, v5

    goto :goto_17d

    :cond_17c
    const/4 v2, 0x0

    :goto_17d
    :try_start_17d
    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setResizeableActivityViaSdkVersion(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_180
    .catchall {:try_start_17d .. :try_end_180} :catchall_5d2

    .line 2091
    :goto_180
    const/16 v2, 0xc

    if-lt v11, v0, :cond_18c

    .line 2092
    const/16 v3, 0x400

    :try_start_186
    invoke-virtual {v10, v2, v3}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v2
    :try_end_18a
    .catchall {:try_start_186 .. :try_end_18a} :catchall_24

    move-object v9, v2

    .local v2, "taskAffinity":Ljava/lang/String;
    goto :goto_191

    .line 2099
    .end local v2    # "taskAffinity":Ljava/lang/String;
    :cond_18c
    :try_start_18c
    invoke-virtual {v10, v2}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    .line 2103
    .local v9, "taskAffinity":Ljava/lang/String;
    :goto_191
    invoke-static {v12, v12, v9, v7}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->buildTaskAffinityName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    move-object v3, v2

    .line 2105
    .local v3, "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2
    :try_end_19a
    .catchall {:try_start_18c .. :try_end_19a} :catchall_5d2

    if-eqz v2, :cond_1a4

    .line 2106
    :try_start_19c
    invoke-interface {v7, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_1a0
    .catchall {:try_start_19c .. :try_end_1a0} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2106
    return-object v0

    .line 2109
    :cond_1a4
    :try_start_1a4
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTaskAffinity(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2110
    const/16 v2, 0x30

    invoke-virtual {v10, v2}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1b3
    .catchall {:try_start_1a4 .. :try_end_1b3} :catchall_5d2

    .line 2112
    .local v2, "factory":Ljava/lang/String;
    if-eqz v2, :cond_1db

    .line 2113
    :try_start_1b5
    invoke-static {v12, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->buildClassName(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v23, v22

    .line 2114
    .local v23, "appComponentFactory":Ljava/lang/String;
    move-object/from16 v5, v23

    .end local v23    # "appComponentFactory":Ljava/lang/String;
    .local v5, "appComponentFactory":Ljava/lang/String;
    if-nez v5, :cond_1d8

    .line 2115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_1d4
    .catchall {:try_start_1b5 .. :try_end_1d4} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2115
    return-object v0

    .line 2118
    :cond_1d8
    :try_start_1d8
    invoke-interface {v15, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAppComponentFactory(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2122
    .end local v5    # "appComponentFactory":Ljava/lang/String;
    :cond_1db
    const/16 v1, 0xb

    if-lt v11, v0, :cond_1e6

    .line 2123
    const/16 v0, 0x400

    invoke-virtual {v10, v1, v0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0
    :try_end_1e5
    .catchall {:try_start_1d8 .. :try_end_1e5} :catchall_24

    .local v0, "pname":Ljava/lang/CharSequence;
    goto :goto_1ea

    .line 2130
    .end local v0    # "pname":Ljava/lang/CharSequence;
    :cond_1e6
    :try_start_1e6
    invoke-virtual {v10, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v0

    .line 2133
    .restart local v0    # "pname":Ljava/lang/CharSequence;
    :goto_1ea
    iget-object v5, v8, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    const/16 v20, 0x0

    move-object v1, v12

    move-object/from16 v23, v2

    .end local v2    # "factory":Ljava/lang/String;
    .local v23, "factory":Ljava/lang/String;
    move-object/from16 v2, v20

    move-object/from16 v16, v3

    const/16 v20, 0x4

    .end local v3    # "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    .local v16, "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    move-object v3, v0

    move-object/from16 v24, v4

    .end local v4    # "labelValue":Landroid/util/TypedValue;
    .local v24, "labelValue":Landroid/util/TypedValue;
    move/from16 v4, p5

    move-object/from16 v22, v6

    .end local v6    # "name":Ljava/lang/String;
    .local v22, "name":Ljava/lang/String;
    move-object/from16 v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->buildProcessName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;I[Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2135
    .local v1, "processNameResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2
    :try_end_208
    .catchall {:try_start_1e6 .. :try_end_208} :catchall_5d2

    if-eqz v2, :cond_212

    .line 2136
    :try_start_20a
    invoke-interface {v7, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_20e
    .catchall {:try_start_20a .. :try_end_20e} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2136
    return-object v2

    .line 2139
    :cond_212
    :try_start_212
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2140
    .local v2, "processName":Ljava/lang/String;
    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setProcessName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2142
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isSaveStateDisallowed()Z

    move-result v3
    :try_end_21f
    .catchall {:try_start_212 .. :try_end_21f} :catchall_5d2

    if-eqz v3, :cond_233

    .line 2145
    if-eqz v2, :cond_233

    :try_start_223
    invoke-virtual {v2, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_233

    .line 2146
    const-string v3, "cantSaveState applications can not use custom processes"

    invoke-interface {v7, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_22f
    .catchall {:try_start_223 .. :try_end_22f} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2146
    return-object v3

    .line 2151
    :cond_233
    :try_start_233
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getClassLoaderName()Ljava/lang/String;

    move-result-object v3
    :try_end_237
    .catchall {:try_start_233 .. :try_end_237} :catchall_5d2

    .line 2152
    .local v3, "classLoaderName":Ljava/lang/String;
    if-eqz v3, :cond_25a

    .line 2153
    :try_start_239
    invoke-static {v3}, Lcom/android/internal/os/ClassLoaderFactory;->isValidClassLoaderName(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_25a

    .line 2154
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid class loader name: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_256
    .catchall {:try_start_239 .. :try_end_256} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2154
    return-object v4

    .line 2157
    :cond_25a
    const/16 v4, 0x3e

    const/4 v6, -0x1

    :try_start_25d
    invoke-virtual {v10, v4, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    invoke-interface {v15, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setGwpAsanMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2158
    const/16 v4, 0x40

    invoke-virtual {v10, v4, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    invoke-interface {v15, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMemtagMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2159
    const/16 v4, 0x41

    invoke-virtual {v10, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5
    :try_end_273
    .catchall {:try_start_25d .. :try_end_273} :catchall_5d2

    if-eqz v5, :cond_283

    .line 2160
    const/4 v5, 0x0

    :try_start_276
    invoke-virtual {v10, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    .line 2162
    .local v4, "v":Z
    nop

    .line 2163
    if-eqz v4, :cond_27f

    const/4 v5, 0x1

    goto :goto_280

    :cond_27f
    const/4 v5, 0x0

    .line 2162
    :goto_280
    invoke-interface {v15, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setNativeHeapZeroInitialized(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_283
    .catchall {:try_start_276 .. :try_end_283} :catchall_24

    .line 2165
    .end local v4    # "v":Z
    :cond_283
    const/16 v4, 0x43

    :try_start_285
    invoke-virtual {v10, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5
    :try_end_289
    .catchall {:try_start_285 .. :try_end_289} :catchall_5d2

    if-eqz v5, :cond_297

    .line 2167
    const/4 v5, 0x0

    :try_start_28c
    invoke-virtual {v10, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequestRawExternalStorageAccess(Ljava/lang/Boolean;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_297
    .catchall {:try_start_28c .. :try_end_297} :catchall_24

    .line 2171
    :cond_297
    const/16 v4, 0x44

    :try_start_299
    invoke-virtual {v10, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5
    :try_end_29d
    .catchall {:try_start_299 .. :try_end_29d} :catchall_5d2

    if-eqz v5, :cond_2a8

    .line 2173
    const/4 v5, 0x0

    :try_start_2a0
    invoke-virtual {v10, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    invoke-interface {v15, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequestForegroundServiceExemption(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_2a7
    .catchall {:try_start_2a0 .. :try_end_2a7} :catchall_24

    goto :goto_2a9

    .line 2171
    :cond_2a8
    const/4 v5, 0x0

    .line 2177
    :goto_2a9
    nop

    .line 2178
    const/16 v4, 0x48

    :try_start_2ac
    invoke-static {v10, v14, v4, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->parseKnownActivityEmbeddingCerts(Landroid/content/res/TypedArray;Landroid/content/res/Resources;ILandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4

    .line 2181
    .local v4, "knownActivityEmbeddingCertsResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v4}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v17
    :try_end_2b4
    .catchall {:try_start_2ac .. :try_end_2b4} :catchall_5d2

    if-eqz v17, :cond_2be

    .line 2182
    :try_start_2b6
    invoke-interface {v7, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5
    :try_end_2ba
    .catchall {:try_start_2b6 .. :try_end_2ba} :catchall_24

    .line 2191
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2182
    return-object v5

    .line 2184
    :cond_2be
    nop

    .line 2185
    :try_start_2bf
    invoke-interface {v4}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Set;
    :try_end_2c5
    .catchall {:try_start_2bf .. :try_end_2c5} :catchall_5d2

    move-object/from16 v19, v17

    .line 2186
    .local v19, "knownActivityEmbeddingCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v5, v19

    .end local v19    # "knownActivityEmbeddingCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v5, "knownActivityEmbeddingCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v5, :cond_2ce

    .line 2187
    :try_start_2cb
    invoke-interface {v15, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setKnownActivityEmbeddingCerts(Ljava/util/Set;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_2ce
    .catchall {:try_start_2cb .. :try_end_2ce} :catchall_24

    .line 2191
    .end local v0    # "pname":Ljava/lang/CharSequence;
    .end local v1    # "processNameResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    .end local v2    # "processName":Ljava/lang/String;
    .end local v3    # "classLoaderName":Ljava/lang/String;
    .end local v4    # "knownActivityEmbeddingCertsResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v5    # "knownActivityEmbeddingCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v9    # "taskAffinity":Ljava/lang/String;
    .end local v16    # "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    .end local v21    # "manageSpaceActivity":Ljava/lang/String;
    .end local v22    # "name":Ljava/lang/String;
    .end local v23    # "factory":Ljava/lang/String;
    .end local v24    # "labelValue":Landroid/util/TypedValue;
    :cond_2ce
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 2192
    nop

    .line 2194
    const/4 v0, 0x0

    .line 2195
    .local v0, "hasActivityOrder":Z
    const/4 v1, 0x0

    .line 2196
    .local v1, "hasReceiverOrder":Z
    const/4 v2, 0x0

    .line 2197
    .local v2, "hasServiceOrder":Z
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v9

    move/from16 v19, v1

    move/from16 v21, v2

    .line 2199
    .end local v1    # "hasReceiverOrder":Z
    .end local v2    # "hasServiceOrder":Z
    .local v9, "depth":I
    .local v19, "hasReceiverOrder":Z
    .local v21, "hasServiceOrder":Z
    :goto_2dd
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    move v5, v1

    const/4 v4, 0x1

    .local v5, "type":I
    if-eq v1, v4, :cond_583

    const/4 v3, 0x3

    if-ne v5, v3, :cond_2fd

    .line 2201
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    if-le v1, v9, :cond_2ef

    goto :goto_2fd

    :cond_2ef
    move/from16 v17, v5

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    move-object v10, v7

    goto/16 :goto_58f

    .line 2202
    :cond_2fd
    :goto_2fd
    const/4 v1, 0x2

    if-eq v5, v1, :cond_313

    .line 2203
    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    goto/16 :goto_511

    .line 2205
    :cond_313
    sget-object v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v2, v13}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v2

    if-eqz v2, :cond_32e

    .line 2206
    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    goto/16 :goto_511

    .line 2210
    :cond_32e
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2211
    .local v2, "tagName":Ljava/lang/String;
    const/16 v18, 0x0

    .line 2212
    .local v18, "isActivity":Z
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_5e0

    :cond_33b
    goto :goto_37f

    :sswitch_33c
    const-string v1, "service"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    const/16 v16, 0x2

    goto :goto_381

    :sswitch_347
    const-string v1, "activity-alias"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    move/from16 v16, v20

    goto :goto_381

    :sswitch_352
    const-string v1, "receiver"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    move/from16 v16, v4

    goto :goto_381

    :sswitch_35d
    const-string v1, "provider"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    move/from16 v16, v3

    goto :goto_381

    :sswitch_368
    const-string v1, "apex-system-service"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    const/4 v1, 0x5

    move/from16 v16, v1

    goto :goto_381

    :sswitch_374
    const-string v1, "activity"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33b

    const/16 v16, 0x0

    goto :goto_381

    :goto_37f
    move/from16 v16, v6

    :goto_381
    packed-switch v16, :pswitch_data_5fa

    .line 2296
    move-object/from16 v24, v2

    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    .end local v2    # "tagName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .local v17, "type":I
    .local v24, "tagName":Ljava/lang/String;
    .local v26, "depth":I
    .local v28, "sa":Landroid/content/res/TypedArray;
    .local v29, "targetSdk":I
    .local v30, "pkgName":Ljava/lang/String;
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v24

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object v9, v6

    move-object/from16 v6, p4

    move-object v10, v7

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseAppChildTag(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .local v3, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto/16 :goto_566

    .line 2284
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "type":I
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v2    # "tagName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :pswitch_3af
    nop

    .line 2285
    invoke-static {v14, v13, v7}, Lcom/android/internal/pm/pkg/component/ParsedApexSystemServiceUtils;->parseApexSystemService(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2287
    .local v1, "systemServiceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v16

    if-eqz v16, :cond_3c6

    .line 2288
    nop

    .line 2289
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;

    .line 2290
    .local v3, "systemService":Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;
    invoke-interface {v15, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addApexSystemService(Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2293
    .end local v3    # "systemService":Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;
    :cond_3c6
    move-object v3, v1

    .line 2294
    .local v3, "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object/from16 v24, v2

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    const/16 v22, 0x3

    const/16 v23, 0x0

    move-object v10, v7

    goto/16 :goto_566

    .line 2269
    .end local v1    # "systemServiceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;>;"
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_3df
    if-eqz p6, :cond_3f4

    .line 2270
    move/from16 v25, v4

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v22, 0x3

    const/16 v23, 0x0

    goto/16 :goto_511

    .line 2272
    :cond_3f4
    sget-boolean v16, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    const/16 v23, 0x0

    move-object/from16 v1, p2

    move-object/from16 v24, v2

    .end local v2    # "tagName":Ljava/lang/String;
    .restart local v24    # "tagName":Ljava/lang/String;
    move-object/from16 v2, p3

    const/16 v22, 0x3

    move-object/from16 v3, p4

    move/from16 v25, v4

    move/from16 v4, v16

    move/from16 v17, v5

    const/16 v16, 0x0

    .end local v5    # "type":I
    .restart local v17    # "type":I
    move-object/from16 v5, v23

    move/from16 v23, v6

    move-object/from16 v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/component/ParsedActivityUtils;->parseActivityAlias(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2275
    .local v1, "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_42f

    .line 2276
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2277
    .local v2, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getOrder()I

    move-result v3

    if-eqz v3, :cond_429

    move/from16 v5, v25

    goto :goto_42b

    :cond_429
    move/from16 v5, v16

    :goto_42b
    or-int/2addr v0, v5

    .line 2278
    invoke-interface {v15, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2281
    .end local v2    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_42f
    move-object v3, v1

    .line 2282
    .restart local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    move/from16 v27, v23

    move-object v10, v7

    move/from16 v23, v16

    goto/16 :goto_566

    .line 2255
    .end local v1    # "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "type":I
    .end local v24    # "tagName":Ljava/lang/String;
    .local v2, "tagName":Ljava/lang/String;
    .restart local v5    # "type":I
    :pswitch_440
    move-object/from16 v24, v2

    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v23, v6

    const/16 v16, 0x0

    .end local v2    # "tagName":Ljava/lang/String;
    .end local v5    # "type":I
    .restart local v17    # "type":I
    .restart local v24    # "tagName":Ljava/lang/String;
    if-eqz p6, :cond_45d

    .line 2256
    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    move/from16 v27, v23

    move/from16 v23, v16

    goto/16 :goto_511

    .line 2258
    :cond_45d
    iget-object v1, v8, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 2259
    const/4 v3, 0x0

    move/from16 v26, v9

    move/from16 v27, v23

    move/from16 v23, v16

    .end local v9    # "depth":I
    .restart local v26    # "depth":I
    move-object v9, v1

    move-object/from16 v28, v10

    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    move-object/from16 v10, p2

    move/from16 v29, v11

    .end local v11    # "targetSdk":I
    .restart local v29    # "targetSdk":I
    move-object/from16 v11, p3

    move-object/from16 v30, v12

    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v30    # "pkgName":Ljava/lang/String;
    move-object/from16 v12, p4

    move/from16 v13, p5

    move v14, v2

    move-object v6, v15

    move-object v15, v3

    move-object/from16 v16, p1

    invoke-static/range {v9 .. v16}, Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;->parseProvider([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2262
    .local v1, "providerResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProvider;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_48f

    .line 2263
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedProvider;

    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addProvider(Lcom/android/internal/pm/pkg/component/ParsedProvider;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2266
    :cond_48f
    move-object v3, v1

    .line 2267
    .restart local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v9, v6

    move-object v10, v7

    goto/16 :goto_566

    .line 2239
    .end local v1    # "providerResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProvider;>;"
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "type":I
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v2    # "tagName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :pswitch_494
    move-object/from16 v24, v2

    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    .end local v2    # "tagName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v26    # "depth":I
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    if-eqz p6, :cond_4ad

    .line 2240
    goto/16 :goto_511

    .line 2242
    :cond_4ad
    iget-object v9, v8, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v14, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 2243
    const/4 v15, 0x0

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move/from16 v13, p5

    move-object/from16 v16, p1

    invoke-static/range {v9 .. v16}, Lcom/android/internal/pm/pkg/component/ParsedServiceUtils;->parseService([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2246
    .local v1, "serviceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedService;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_4dc

    .line 2247
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedService;

    .line 2248
    .local v2, "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedService;->getOrder()I

    move-result v3

    if-eqz v3, :cond_4d5

    move/from16 v9, v25

    goto :goto_4d7

    :cond_4d5
    move/from16 v9, v23

    :goto_4d7
    or-int v21, v21, v9

    .line 2249
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addService(Lcom/android/internal/pm/pkg/component/ParsedService;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2252
    .end local v2    # "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    :cond_4dc
    move-object v3, v1

    .line 2253
    .restart local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v9, v6

    move-object v10, v7

    goto/16 :goto_566

    .line 2212
    .end local v1    # "serviceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedService;>;"
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "type":I
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .local v2, "tagName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :pswitch_4e1
    move-object/from16 v24, v2

    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    .end local v2    # "tagName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v26    # "depth":I
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    goto :goto_50e

    .line 2214
    .end local v17    # "type":I
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v2    # "tagName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :pswitch_4f7
    move-object/from16 v24, v2

    move/from16 v22, v3

    move/from16 v25, v4

    move/from16 v17, v5

    move/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v6, v15

    const/16 v23, 0x0

    .end local v2    # "tagName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v26    # "depth":I
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    const/16 v18, 0x1

    .line 2217
    :goto_50e
    if-eqz p6, :cond_522

    .line 2218
    nop

    .line 2199
    .end local v17    # "type":I
    .end local v18    # "isActivity":Z
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :goto_511
    move-object/from16 v14, p3

    move-object/from16 v13, p4

    move-object v15, v6

    move/from16 v9, v26

    move/from16 v6, v27

    move-object/from16 v10, v28

    move/from16 v11, v29

    move-object/from16 v12, v30

    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v26    # "depth":I
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    goto/16 :goto_2dd

    .line 2220
    .restart local v17    # "type":I
    .restart local v18    # "isActivity":Z
    .restart local v24    # "tagName":Ljava/lang/String;
    :cond_522
    iget-object v9, v8, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v14, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 2221
    const/4 v15, 0x0

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move/from16 v13, p5

    move-object/from16 v16, p1

    invoke-static/range {v9 .. v16}, Lcom/android/internal/pm/pkg/component/ParsedActivityUtils;->parseActivityOrReceiver([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2225
    .local v1, "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_563

    .line 2226
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2227
    .local v2, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    if-eqz v18, :cond_553

    .line 2228
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getOrder()I

    move-result v3

    if-eqz v3, :cond_54c

    move/from16 v9, v25

    goto :goto_54e

    :cond_54c
    move/from16 v9, v23

    :goto_54e
    or-int/2addr v0, v9

    .line 2229
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_563

    .line 2231
    :cond_553
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getOrder()I

    move-result v3

    if-eqz v3, :cond_55c

    move/from16 v9, v25

    goto :goto_55e

    :cond_55c
    move/from16 v9, v23

    :goto_55e
    or-int v19, v19, v9

    .line 2232
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addReceiver(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2236
    .end local v2    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_563
    :goto_563
    move-object v3, v1

    .line 2237
    .restart local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v9, v6

    move-object v10, v7

    .line 2300
    .end local v1    # "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    :goto_566
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_571

    .line 2301
    invoke-interface {v10, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 2303
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v18    # "isActivity":Z
    .end local v24    # "tagName":Ljava/lang/String;
    :cond_571
    move-object/from16 v14, p3

    move-object/from16 v13, p4

    move-object v15, v9

    move-object v7, v10

    move/from16 v9, v26

    move/from16 v6, v27

    move-object/from16 v10, v28

    move/from16 v11, v29

    move-object/from16 v12, v30

    goto/16 :goto_2dd

    .line 2199
    .end local v17    # "type":I
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v9    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :cond_583
    move/from16 v17, v5

    move/from16 v26, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    move-object v10, v7

    .line 2305
    .end local v5    # "type":I
    .end local v9    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v26    # "depth":I
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    :goto_58f
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5bb

    .line 2306
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v1

    .line 2305
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5bb

    .line 2309
    invoke-static/range {p1 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->generateAppDetailsHiddenActivity(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 2310
    .local v1, "a":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_5b2

    .line 2315
    invoke-interface {v10, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 2318
    :cond_5b2
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    invoke-interface {v9, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2321
    .end local v1    # "a":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    :cond_5bb
    if-eqz v0, :cond_5c0

    .line 2322
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->sortActivities()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2324
    :cond_5c0
    if-eqz v19, :cond_5c5

    .line 2325
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->sortReceivers()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2327
    :cond_5c5
    if-eqz v21, :cond_5ca

    .line 2328
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->sortServices()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2331
    :cond_5ca
    invoke-direct {v8, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->afterParseBaseApplication(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 2333
    invoke-interface/range {p1 .. p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 2191
    .end local v0    # "hasActivityOrder":Z
    .end local v17    # "type":I
    .end local v19    # "hasReceiverOrder":Z
    .end local v21    # "hasServiceOrder":Z
    .end local v26    # "depth":I
    .end local v28    # "sa":Landroid/content/res/TypedArray;
    .end local v29    # "targetSdk":I
    .end local v30    # "pkgName":Ljava/lang/String;
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "targetSdk":I
    .restart local v12    # "pkgName":Ljava/lang/String;
    :catchall_5d2
    move-exception v0

    move-object/from16 v28, v10

    move/from16 v29, v11

    move-object/from16 v30, v12

    move-object v9, v15

    move-object v10, v7

    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "targetSdk":I
    .end local v12    # "pkgName":Ljava/lang/String;
    .restart local v28    # "sa":Landroid/content/res/TypedArray;
    .restart local v29    # "targetSdk":I
    .restart local v30    # "pkgName":Ljava/lang/String;
    :goto_5db
    invoke-virtual/range {v28 .. v28}, Landroid/content/res/TypedArray;->recycle()V

    .line 2192
    throw v0

    nop

    :sswitch_data_5e0
    .sparse-switch
        -0x62b40cf1 -> :sswitch_374
        -0x5db446de -> :sswitch_368
        -0x3adbfa0f -> :sswitch_35d
        -0x30341611 -> :sswitch_352
        0x2f1ad612 -> :sswitch_347
        0x7643c6b5 -> :sswitch_33c
    .end sparse-switch

    :pswitch_data_5fa
    .packed-switch 0x0
        :pswitch_4f7
        :pswitch_4e1
        :pswitch_494
        :pswitch_440
        :pswitch_3df
        :pswitch_3af
    .end packed-switch
.end method

.method private blacklist parseClusterPackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 23
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "packageDir"    # Ljava/io/File;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/io/File;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 341
    move-object/from16 v14, p1

    move/from16 v15, p3

    const/4 v0, 0x0

    .line 342
    .local v0, "liteParseFlags":I
    and-int/lit16 v1, v15, 0x200

    if-eqz v1, :cond_b

    .line 343
    or-int/lit16 v0, v0, 0x200

    .line 345
    :cond_b
    and-int/lit16 v1, v15, 0x400

    if-eqz v1, :cond_13

    .line 346
    or-int/lit16 v0, v0, 0x400

    move v13, v0

    goto :goto_14

    .line 345
    :cond_13
    move v13, v0

    .line 348
    .end local v0    # "liteParseFlags":I
    .local v13, "liteParseFlags":I
    :goto_14
    nop

    .line 349
    move-object/from16 v11, p2

    invoke-static {v14, v11, v13}, Landroid/content/pm/parsing/ApkLiteParseUtils;->parseClusterPackageLite(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v10

    .line 350
    .local v10, "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    invoke-interface {v10}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 351
    invoke-interface {v14, v10}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 354
    :cond_26
    invoke-interface {v10}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/content/pm/parsing/PackageLite;

    .line 356
    .local v9, "lite":Landroid/content/pm/parsing/PackageLite;
    const/4 v1, 0x0

    .line 358
    .local v1, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->isIsolatedSplits()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitNames()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    .line 360
    :try_start_3e
    invoke-static {v9}, Lcom/android/internal/pm/split/SplitAssetDependencyLoader;->createDependenciesFromPackage(Landroid/content/pm/parsing/PackageLite;)Landroid/util/SparseArray;

    move-result-object v0

    move-object v1, v0

    .line 361
    new-instance v0, Lcom/android/internal/pm/split/SplitAssetDependencyLoader;

    invoke-direct {v0, v9, v1, v15}, Lcom/android/internal/pm/split/SplitAssetDependencyLoader;-><init>(Landroid/content/pm/parsing/PackageLite;Landroid/util/SparseArray;I)V
    :try_end_48
    .catch Landroid/content/pm/split/SplitDependencyLoader$IllegalDependencyException; {:try_start_3e .. :try_end_48} :catch_4b

    .line 364
    .local v0, "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    move-object v8, v0

    move-object v12, v1

    goto :goto_5e

    .line 362
    .end local v0    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    :catch_4b
    move-exception v0

    .line 363
    .local v0, "e":Landroid/content/pm/split/SplitDependencyLoader$IllegalDependencyException;
    const/16 v2, -0x65

    invoke-virtual {v0}, Landroid/content/pm/split/SplitDependencyLoader$IllegalDependencyException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v2, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 366
    .end local v0    # "e":Landroid/content/pm/split/SplitDependencyLoader$IllegalDependencyException;
    :cond_57
    new-instance v0, Lcom/android/internal/pm/split/DefaultSplitAssetLoader;

    invoke-direct {v0, v9, v15}, Lcom/android/internal/pm/split/DefaultSplitAssetLoader;-><init>(Landroid/content/pm/parsing/PackageLite;I)V

    move-object v8, v0

    move-object v12, v1

    .line 370
    .end local v1    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local v8, "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .local v12, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    :goto_5e
    :try_start_5e
    new-instance v3, Ljava/io/File;

    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getBaseApkPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 371
    .local v3, "baseApk":Ljava/io/File;
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->isIsSdkLibrary()Z

    move-result v0
    :try_end_6b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5e .. :try_end_6b} :catch_134
    .catchall {:try_start_5e .. :try_end_6b} :catchall_12a

    if-eqz v0, :cond_8b

    :try_start_6d
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->disallowSdkLibsToBeApps()Z

    move-result v0
    :try_end_71
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6d .. :try_end_71} :catch_80
    .catchall {:try_start_6d .. :try_end_71} :catchall_75

    if-eqz v0, :cond_8b

    const/4 v0, 0x1

    goto :goto_8c

    .line 404
    .end local v3    # "baseApk":Ljava/io/File;
    :catchall_75
    move-exception v0

    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    goto/16 :goto_156

    .line 400
    :catch_80
    move-exception v0

    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    goto/16 :goto_13d

    .line 371
    .restart local v3    # "baseApk":Ljava/io/File;
    :cond_8b
    const/4 v0, 0x0

    :goto_8c
    move v7, v0

    .line 372
    .local v7, "shouldSkipComponents":Z
    nop

    .line 373
    :try_start_8e
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 372
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v5, v8

    move/from16 v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApk(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;Ljava/lang/String;Lcom/android/internal/pm/split/SplitAssetLoader;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 374
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1
    :try_end_a1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8e .. :try_end_a1} :catch_134
    .catchall {:try_start_8e .. :try_end_a1} :catchall_12a

    if-eqz v1, :cond_ab

    .line 375
    :try_start_a3
    invoke-interface {v14, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_a7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a3 .. :try_end_a7} :catch_80
    .catchall {:try_start_a3 .. :try_end_a7} :catchall_75

    .line 404
    invoke-static {v8}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 375
    return-object v1

    .line 378
    :cond_ab
    :try_start_ab
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 379
    .local v1, "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitNames()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_111

    .line 380
    nop

    .line 381
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitNames()[Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitApkPaths()[Ljava/lang/String;

    move-result-object v4

    .line 383
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitRevisionCodes()[I

    move-result-object v5

    .line 380
    invoke-interface {v1, v2, v4, v5, v12}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->asSplit([Ljava/lang/String;[Ljava/lang/String;[ILandroid/util/SparseArray;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 386
    invoke-virtual {v9}, Landroid/content/pm/parsing/PackageLite;->getSplitNames()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    .line 388
    .local v2, "num":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_d1
    if-ge v4, v2, :cond_108

    .line 389
    invoke-interface {v8, v4}, Lcom/android/internal/pm/split/SplitAssetLoader;->getSplitAssetManager(I)Landroid/content/res/AssetManager;

    move-result-object v5
    :try_end_d7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ab .. :try_end_d7} :catch_134
    .catchall {:try_start_ab .. :try_end_d7} :catchall_12a

    move-object v6, v12

    .end local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local v6, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move-object v12, v5

    .line 390
    .local v12, "splitAssets":Landroid/content/res/AssetManager;
    nop

    .line 391
    move-object v5, v8

    .end local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .local v5, "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    move-object/from16 v8, p0

    move-object/from16 v16, v9

    .end local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .local v16, "lite":Landroid/content/pm/parsing/PackageLite;
    move-object/from16 v9, p1

    move-object/from16 v17, v10

    .end local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .local v17, "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    move-object v10, v1

    move v11, v4

    move/from16 v18, v13

    .end local v13    # "liteParseFlags":I
    .local v18, "liteParseFlags":I
    move/from16 v13, p3

    :try_start_e9
    invoke-direct/range {v8 .. v13}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSplitApk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;ILandroid/content/res/AssetManager;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v8

    .line 392
    .local v8, "split":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v8}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v9

    if-eqz v9, :cond_fb

    .line 393
    invoke-interface {v14, v8}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v9
    :try_end_f7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e9 .. :try_end_f7} :catch_128
    .catchall {:try_start_e9 .. :try_end_f7} :catchall_155

    .line 404
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 393
    return-object v9

    .line 388
    .end local v8    # "split":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v12    # "splitAssets":Landroid/content/res/AssetManager;
    :cond_fb
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v11, p2

    move-object v8, v5

    move-object v12, v6

    move-object/from16 v9, v16

    move-object/from16 v10, v17

    move/from16 v13, v18

    goto :goto_d1

    .end local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v18    # "liteParseFlags":I
    .local v8, "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .local v12, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v13    # "liteParseFlags":I
    :cond_108
    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    .end local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v13    # "liteParseFlags":I
    .restart local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v18    # "liteParseFlags":I
    goto :goto_119

    .line 379
    .end local v2    # "num":I
    .end local v4    # "i":I
    .end local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v18    # "liteParseFlags":I
    .restart local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v13    # "liteParseFlags":I
    :cond_111
    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    .line 398
    .end local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v13    # "liteParseFlags":I
    .restart local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v18    # "liteParseFlags":I
    :goto_119
    :try_start_119
    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/parsing/PackageLite;->isUse32bitAbi()Z

    move-result v2

    invoke-interface {v1, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->set32BitAbiPreferred(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 399
    invoke-interface {v14, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_124
    .catch Ljava/lang/IllegalArgumentException; {:try_start_119 .. :try_end_124} :catch_128
    .catchall {:try_start_119 .. :try_end_124} :catchall_155

    .line 404
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 399
    return-object v2

    .line 400
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v1    # "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .end local v3    # "baseApk":Ljava/io/File;
    .end local v7    # "shouldSkipComponents":Z
    :catch_128
    move-exception v0

    goto :goto_13d

    .line 404
    .end local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v18    # "liteParseFlags":I
    .restart local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v13    # "liteParseFlags":I
    :catchall_12a
    move-exception v0

    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    .end local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v13    # "liteParseFlags":I
    .restart local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v18    # "liteParseFlags":I
    goto :goto_156

    .line 400
    .end local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v18    # "liteParseFlags":I
    .restart local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v13    # "liteParseFlags":I
    :catch_134
    move-exception v0

    move-object v5, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object v6, v12

    move/from16 v18, v13

    .line 401
    .end local v8    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .end local v9    # "lite":Landroid/content/pm/parsing/PackageLite;
    .end local v10    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .end local v12    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v13    # "liteParseFlags":I
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    .restart local v5    # "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    .restart local v6    # "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v16    # "lite":Landroid/content/pm/parsing/PackageLite;
    .restart local v17    # "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    .restart local v18    # "liteParseFlags":I
    :goto_13d
    :try_start_13d
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_147

    const/4 v1, -0x2

    goto :goto_149

    .line 402
    :cond_147
    const/16 v1, -0x64

    :goto_149
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 401
    invoke-interface {v14, v1, v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;Ljava/lang/Exception;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_151
    .catchall {:try_start_13d .. :try_end_151} :catchall_155

    .line 404
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 401
    return-object v1

    .line 404
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catchall_155
    move-exception v0

    :goto_156
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 405
    throw v0
.end method

.method public static blacklist parseDefault(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;ILjava/util/List;ZLcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 11
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "file"    # Ljava/io/File;
    .param p2, "parseFlags"    # I
    .param p4, "collectCertificates"    # Z
    .param p5, "callback"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/io/File;",
            "I",
            "Ljava/util/List<",
            "Landroid/permission/PermissionManager$SplitPermissionInfo;",
            ">;Z",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/parsing/pkg/ParsedPackage;",
            ">;"
        }
    .end annotation

    .line 270
    .local p3, "splitPermissions":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    new-instance v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p3, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;-><init>([Ljava/lang/String;Landroid/util/DisplayMetrics;Ljava/util/List;Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V

    .line 272
    .local v0, "parser":Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parsePackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 273
    .local v1, "parseResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 274
    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 277
    :cond_15
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    invoke-interface {v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->hideAsParsed()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v2

    .line 279
    .local v2, "pkg":Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    if-eqz p4, :cond_3b

    .line 280
    nop

    .line 281
    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .line 282
    .local v3, "ret":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_32

    .line 283
    invoke-interface {p0, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4

    return-object v4

    .line 285
    :cond_32
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/SigningDetails;

    invoke-interface {v2, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 288
    .end local v3    # "ret":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    :cond_3b
    invoke-interface {p0, v2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method

.method private static blacklist parseExtensionSdk(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/util/SparseIntArray;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 11
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "minExtensionVersions"    # Landroid/util/SparseIntArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/util/SparseIntArray;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/util/SparseIntArray;",
            ">;"
        }
    .end annotation

    .line 1775
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestExtensionSdk:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1777
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    const/4 v2, -0x1

    :try_start_8
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    .line 1778
    .local v1, "sdkVersion":I
    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_85

    .line 1780
    .local v2, "minVersion":I
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1781
    nop

    .line 1783
    const/16 v3, -0x6c

    if-gez v1, :cond_20

    .line 1784
    const-string v4, "<extension-sdk> must specify an sdkVersion >= 0"

    invoke-interface {p0, v3, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 1788
    :cond_20
    if-gez v2, :cond_29

    .line 1789
    const-string v4, "<extension-sdk> must specify minExtensionVersion >= 0"

    invoke-interface {p0, v3, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 1795
    :cond_29
    :try_start_29
    invoke-static {v1}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    move-result v4

    .line 1796
    .local v4, "version":I
    if-ge v4, v2, :cond_5d

    .line 1797
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Package requires "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " extension version "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " which exceeds device version "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, -0xc

    invoke-interface {p0, v6, v5}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_5c} :catch_66

    return-object v3

    .line 1806
    .end local v4    # "version":I
    :cond_5d
    nop

    .line 1807
    invoke-virtual {p3, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1808
    invoke-interface {p0, p3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 1802
    :catch_66
    move-exception v4

    .line 1803
    .local v4, "e":Ljava/lang/RuntimeException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Specified sdkVersion "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is not valid"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v3, v5}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 1780
    .end local v1    # "sdkVersion":I
    .end local v2    # "minVersion":I
    .end local v4    # "e":Ljava/lang/RuntimeException;
    :catchall_85
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1781
    throw v1
.end method

.method private static blacklist parseFeatureGroup(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 12
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1603
    new-instance v0, Landroid/content/pm/FeatureGroupInfo;

    invoke-direct {v0}, Landroid/content/pm/FeatureGroupInfo;-><init>()V

    .line 1604
    .local v0, "group":Landroid/content/pm/FeatureGroupInfo;
    const/4 v1, 0x0

    .line 1605
    .local v1, "features":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/FeatureInfo;>;"
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    .line 1607
    .local v2, "depth":I
    :goto_a
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    move v4, v3

    .local v4, "type":I
    const/4 v5, 0x1

    if-eq v3, v5, :cond_77

    const/4 v3, 0x3

    if-ne v4, v3, :cond_1b

    .line 1609
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    if-le v3, v2, :cond_77

    .line 1610
    :cond_1b
    const/4 v3, 0x2

    if-eq v4, v3, :cond_1f

    .line 1611
    goto :goto_a

    .line 1613
    :cond_1f
    sget-object v3, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v3, p3}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 1614
    goto :goto_a

    .line 1617
    :cond_28
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1618
    .local v3, "innerTagName":Ljava/lang/String;
    const-string v6, "uses-feature"

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_42

    .line 1619
    invoke-static {p2, p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseFeatureInfo(Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/FeatureInfo;

    move-result-object v6

    .line 1622
    .local v6, "featureInfo":Landroid/content/pm/FeatureInfo;
    iget v7, v6, Landroid/content/pm/FeatureInfo;->flags:I

    or-int/2addr v5, v7

    iput v5, v6, Landroid/content/pm/FeatureInfo;->flags:I

    .line 1623
    invoke-static {v1, v6}, Lcom/android/internal/util/ArrayUtils;->add(Ljava/util/ArrayList;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1624
    .end local v6    # "featureInfo":Landroid/content/pm/FeatureInfo;
    goto :goto_76

    .line 1625
    :cond_42
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown element under <feature-group>: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " at "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1627
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1628
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1625
    const-string v6, "PackageParsing"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1630
    .end local v3    # "innerTagName":Ljava/lang/String;
    :goto_76
    goto :goto_a

    .line 1632
    :cond_77
    if-eqz v1, :cond_8b

    .line 1633
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Landroid/content/pm/FeatureInfo;

    iput-object v3, v0, Landroid/content/pm/FeatureGroupInfo;->features:[Landroid/content/pm/FeatureInfo;

    .line 1634
    iget-object v3, v0, Landroid/content/pm/FeatureGroupInfo;->features:[Landroid/content/pm/FeatureInfo;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/content/pm/FeatureInfo;

    iput-object v3, v0, Landroid/content/pm/FeatureGroupInfo;->features:[Landroid/content/pm/FeatureInfo;

    .line 1637
    :cond_8b
    invoke-interface {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addFeatureGroup(Landroid/content/pm/FeatureGroupInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1638
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method

.method private static blacklist parseFeatureInfo(Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/FeatureInfo;
    .registers 7
    .param p0, "res"    # Landroid/content/res/Resources;
    .param p1, "attrs"    # Landroid/util/AttributeSet;

    .line 1580
    new-instance v0, Landroid/content/pm/FeatureInfo;

    invoke-direct {v0}, Landroid/content/pm/FeatureInfo;-><init>()V

    .line 1581
    .local v0, "fi":Landroid/content/pm/FeatureInfo;
    sget-object v1, Lcom/android/internal/R$styleable;->AndroidManifestUsesFeature:[I

    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 1585
    .local v1, "sa":Landroid/content/res/TypedArray;
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    .line 1586
    const/4 v3, 0x3

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v0, Landroid/content/pm/FeatureInfo;->version:I

    .line 1587
    iget-object v3, v0, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    const/4 v4, 0x1

    if-nez v3, :cond_24

    .line 1588
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, v0, Landroid/content/pm/FeatureInfo;->reqGlEsVersion:I

    .line 1591
    :cond_24
    const/4 v2, 0x2

    invoke-virtual {v1, v2, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 1592
    iget v2, v0, Landroid/content/pm/FeatureInfo;->flags:I

    or-int/2addr v2, v4

    iput v2, v0, Landroid/content/pm/FeatureInfo;->flags:I
    :try_end_30
    .catchall {:try_start_c .. :try_end_30} :catchall_35

    .line 1594
    :cond_30
    nop

    .line 1596
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1594
    return-object v0

    .line 1596
    :catchall_35
    move-exception v2

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1597
    throw v2
.end method

.method private static blacklist parseInstallConstraints(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/util/Set;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 6
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1842
    .local p4, "allowlist":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/pm/pkg/component/InstallConstraintsTagParser;->parseInstallConstraints(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/util/Set;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist parseInstrumentation(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 6
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 3048
    sget-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    invoke-static {p1, p2, p3, v0, p0}, Lcom/android/internal/pm/pkg/component/ParsedInstrumentationUtils;->parseInstrumentation(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 3050
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 3051
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 3053
    :cond_11
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;

    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addInstrumentation(Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist parseKeySets(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 25
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1173
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    .line 1174
    .local v5, "outerDepth":I
    const/4 v0, -0x1

    .line 1176
    .local v0, "currentKeySetDepth":I
    const/4 v6, 0x0

    .line 1177
    .local v6, "currentKeySet":Ljava/lang/String;
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 1178
    .local v7, "publicKeys":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/security/PublicKey;>;"
    new-instance v8, Landroid/util/ArraySet;

    invoke-direct {v8}, Landroid/util/ArraySet;-><init>()V

    .line 1179
    .local v8, "upgradeKeySets":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v9, Landroid/util/ArrayMap;

    invoke-direct {v9}, Landroid/util/ArrayMap;-><init>()V

    .line 1180
    .local v9, "definedKeySets":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    new-instance v10, Landroid/util/ArraySet;

    invoke-direct {v10}, Landroid/util/ArraySet;-><init>()V

    move-object v11, v6

    move v6, v0

    .line 1181
    .end local v0    # "currentKeySetDepth":I
    .local v6, "currentKeySetDepth":I
    .local v10, "improperKeySets":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v11, "currentKeySet":Ljava/lang/String;
    :goto_24
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move v12, v0

    .local v12, "type":I
    const-string v13, "PackageParsing"

    const/4 v14, 0x1

    if-eq v0, v14, :cond_22c

    const/4 v0, 0x3

    if-ne v12, v0, :cond_40

    .line 1182
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v15

    if-le v15, v5, :cond_38

    goto :goto_40

    :cond_38
    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    goto/16 :goto_232

    .line 1183
    :cond_40
    :goto_40
    if-ne v12, v0, :cond_51

    .line 1184
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    if-ne v0, v6, :cond_4b

    .line 1185
    const/4 v11, 0x0

    .line 1186
    const/4 v6, -0x1

    goto :goto_24

    .line 1184
    :cond_4b
    move/from16 v18, v5

    move/from16 v16, v6

    goto/16 :goto_16a

    .line 1190
    :cond_51
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v15

    .line 1191
    .local v15, "tagName":Ljava/lang/String;
    invoke-virtual {v15}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_33c

    :cond_5c
    goto :goto_7b

    :sswitch_5d
    const-string v0, "public-key"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const/4 v0, 0x1

    goto :goto_7c

    :sswitch_67
    const-string v0, "key-set"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const/4 v0, 0x0

    goto :goto_7c

    :sswitch_71
    const-string v0, "upgrade-key-set"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const/4 v0, 0x2

    goto :goto_7c

    :goto_7b
    const/4 v0, -0x1

    :goto_7c
    const-string v14, "Improperly nested \'key-set\' tag at "

    packed-switch v0, :pswitch_data_34a

    .line 1266
    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    .end local v5    # "outerDepth":I
    .end local v6    # "currentKeySetDepth":I
    .end local v12    # "type":I
    .local v16, "currentKeySetDepth":I
    .local v18, "outerDepth":I
    .local v19, "type":I
    const-string v0, "<key-sets>"

    invoke-static {v0, v2, v4, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1268
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v5

    if-eqz v5, :cond_226

    .line 1269
    invoke-interface {v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    return-object v5

    .line 1254
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "currentKeySetDepth":I
    .end local v18    # "outerDepth":I
    .end local v19    # "type":I
    .restart local v5    # "outerDepth":I
    .restart local v6    # "currentKeySetDepth":I
    .restart local v12    # "type":I
    :pswitch_98
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUpgradeKeySet:[I

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v13

    .line 1257
    .local v13, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_9f
    invoke-virtual {v13, v0}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v0

    .line 1259
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v8, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1260
    invoke-static/range {p3 .. p3}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_a9
    .catchall {:try_start_9f .. :try_end_a9} :catchall_b5

    .line 1262
    .end local v0    # "name":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/content/res/TypedArray;->recycle()V

    .line 1263
    nop

    .line 1264
    .end local v13    # "sa":Landroid/content/res/TypedArray;
    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    goto/16 :goto_226

    .line 1262
    .restart local v13    # "sa":Landroid/content/res/TypedArray;
    :catchall_b5
    move-exception v0

    invoke-virtual {v13}, Landroid/content/res/TypedArray;->recycle()V

    .line 1263
    throw v0

    .line 1209
    .end local v13    # "sa":Landroid/content/res/TypedArray;
    :pswitch_ba
    if-nez v11, :cond_d6

    .line 1210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1211
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1210
    invoke-interface {v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1213
    :cond_d6
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestPublicKey:[I

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v14

    .line 1216
    .local v14, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_dd
    invoke-static {v0, v14}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonResString(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v0
    :try_end_e1
    .catchall {:try_start_dd .. :try_end_e1} :catchall_1d5

    .line 1218
    .local v0, "publicKeyName":Ljava/lang/String;
    move/from16 v18, v5

    const/4 v5, 0x1

    .end local v5    # "outerDepth":I
    .restart local v18    # "outerDepth":I
    :try_start_e4
    invoke-static {v5, v14}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonResString(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v5
    :try_end_e8
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_1cf

    .line 1220
    .local v5, "encodedKey":Ljava/lang/String;
    if-nez v5, :cond_127

    :try_start_ea
    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    if-nez v16, :cond_127

    .line 1221
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_f5
    .catchall {:try_start_ea .. :try_end_f5} :catchall_120

    move/from16 v16, v6

    .end local v6    # "currentKeySetDepth":I
    .restart local v16    # "currentKeySetDepth":I
    :try_start_f7
    const-string v6, "\'public-key\' "

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " must define a public-key value on first use at "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1223
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1221
    invoke-interface {v1, v6}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6
    :try_end_117
    .catchall {:try_start_f7 .. :try_end_117} :catchall_11b

    .line 1250
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 1221
    return-object v6

    .line 1250
    .end local v0    # "publicKeyName":Ljava/lang/String;
    .end local v5    # "encodedKey":Ljava/lang/String;
    :catchall_11b
    move-exception v0

    move/from16 v19, v12

    goto/16 :goto_1dc

    .end local v16    # "currentKeySetDepth":I
    .restart local v6    # "currentKeySetDepth":I
    :catchall_120
    move-exception v0

    move/from16 v16, v6

    move/from16 v19, v12

    .end local v6    # "currentKeySetDepth":I
    .restart local v16    # "currentKeySetDepth":I
    goto/16 :goto_1dc

    .line 1220
    .end local v16    # "currentKeySetDepth":I
    .restart local v0    # "publicKeyName":Ljava/lang/String;
    .restart local v5    # "encodedKey":Ljava/lang/String;
    .restart local v6    # "currentKeySetDepth":I
    :cond_127
    move/from16 v16, v6

    .line 1224
    .end local v6    # "currentKeySetDepth":I
    .restart local v16    # "currentKeySetDepth":I
    if-eqz v5, :cond_1b8

    .line 1225
    nop

    .line 1226
    :try_start_12c
    invoke-static {v5}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->parsePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object v6

    .line 1227
    .local v6, "currentKey":Ljava/security/PublicKey;
    if-nez v6, :cond_170

    .line 1228
    move-object/from16 v17, v5

    .end local v5    # "encodedKey":Ljava/lang/String;
    .local v17, "encodedKey":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_139
    .catchall {:try_start_12c .. :try_end_139} :catchall_1b4

    move/from16 v19, v12

    .end local v12    # "type":I
    .restart local v19    # "type":I
    :try_start_13b
    const-string v12, "No recognized valid key in \'public-key\' tag at "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1229
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " key-set "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " will not be added to the package\'s defined key-sets."

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1228
    invoke-static {v13, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    invoke-virtual {v10, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1233
    invoke-static/range {p3 .. p3}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_166
    .catchall {:try_start_13b .. :try_end_166} :catchall_1cd

    .line 1250
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 1234
    nop

    .line 1181
    .end local v0    # "publicKeyName":Ljava/lang/String;
    .end local v14    # "sa":Landroid/content/res/TypedArray;
    .end local v15    # "tagName":Ljava/lang/String;
    .end local v16    # "currentKeySetDepth":I
    .end local v17    # "encodedKey":Ljava/lang/String;
    .end local v18    # "outerDepth":I
    .end local v19    # "type":I
    .local v5, "outerDepth":I
    .local v6, "currentKeySetDepth":I
    :goto_16a
    move/from16 v6, v16

    move/from16 v5, v18

    .end local v5    # "outerDepth":I
    .end local v6    # "currentKeySetDepth":I
    .restart local v16    # "currentKeySetDepth":I
    .restart local v18    # "outerDepth":I
    goto/16 :goto_24

    .line 1236
    .restart local v0    # "publicKeyName":Ljava/lang/String;
    .local v5, "encodedKey":Ljava/lang/String;
    .local v6, "currentKey":Ljava/security/PublicKey;
    .restart local v12    # "type":I
    .restart local v14    # "sa":Landroid/content/res/TypedArray;
    .restart local v15    # "tagName":Ljava/lang/String;
    :cond_170
    move-object/from16 v17, v5

    move/from16 v19, v12

    .end local v5    # "encodedKey":Ljava/lang/String;
    .end local v12    # "type":I
    .restart local v17    # "encodedKey":Ljava/lang/String;
    .restart local v19    # "type":I
    :try_start_174
    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1b0

    .line 1237
    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/security/PublicKey;

    invoke-interface {v5, v6}, Ljava/security/PublicKey;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_187

    goto :goto_1b0

    .line 1242
    :cond_187
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Value of \'public-key\' "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " conflicts with previously defined value at "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1244
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1242
    invoke-interface {v1, v5}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5
    :try_end_1ac
    .catchall {:try_start_174 .. :try_end_1ac} :catchall_1cd

    .line 1250
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 1242
    return-object v5

    .line 1240
    :cond_1b0
    :goto_1b0
    :try_start_1b0
    invoke-virtual {v7, v0, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1bc

    .line 1250
    .end local v0    # "publicKeyName":Ljava/lang/String;
    .end local v6    # "currentKey":Ljava/security/PublicKey;
    .end local v17    # "encodedKey":Ljava/lang/String;
    .end local v19    # "type":I
    .restart local v12    # "type":I
    :catchall_1b4
    move-exception v0

    move/from16 v19, v12

    .end local v12    # "type":I
    .restart local v19    # "type":I
    goto :goto_1dc

    .line 1224
    .end local v19    # "type":I
    .restart local v0    # "publicKeyName":Ljava/lang/String;
    .restart local v5    # "encodedKey":Ljava/lang/String;
    .restart local v12    # "type":I
    :cond_1b8
    move-object/from16 v17, v5

    move/from16 v19, v12

    .line 1247
    .end local v5    # "encodedKey":Ljava/lang/String;
    .end local v12    # "type":I
    .restart local v17    # "encodedKey":Ljava/lang/String;
    .restart local v19    # "type":I
    :goto_1bc
    invoke-virtual {v9, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/ArraySet;

    invoke-virtual {v5, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1248
    invoke-static/range {p3 .. p3}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_1c8
    .catchall {:try_start_1b0 .. :try_end_1c8} :catchall_1cd

    .line 1250
    .end local v0    # "publicKeyName":Ljava/lang/String;
    .end local v17    # "encodedKey":Ljava/lang/String;
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 1251
    nop

    .line 1252
    .end local v14    # "sa":Landroid/content/res/TypedArray;
    goto :goto_226

    .line 1250
    .restart local v14    # "sa":Landroid/content/res/TypedArray;
    :catchall_1cd
    move-exception v0

    goto :goto_1dc

    .end local v16    # "currentKeySetDepth":I
    .end local v19    # "type":I
    .local v6, "currentKeySetDepth":I
    .restart local v12    # "type":I
    :catchall_1cf
    move-exception v0

    move/from16 v16, v6

    move/from16 v19, v12

    .end local v6    # "currentKeySetDepth":I
    .end local v12    # "type":I
    .restart local v16    # "currentKeySetDepth":I
    .restart local v19    # "type":I
    goto :goto_1dc

    .end local v16    # "currentKeySetDepth":I
    .end local v18    # "outerDepth":I
    .end local v19    # "type":I
    .local v5, "outerDepth":I
    .restart local v6    # "currentKeySetDepth":I
    .restart local v12    # "type":I
    :catchall_1d5
    move-exception v0

    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    .end local v5    # "outerDepth":I
    .end local v6    # "currentKeySetDepth":I
    .end local v12    # "type":I
    .restart local v16    # "currentKeySetDepth":I
    .restart local v18    # "outerDepth":I
    .restart local v19    # "type":I
    :goto_1dc
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 1251
    throw v0

    .line 1193
    .end local v14    # "sa":Landroid/content/res/TypedArray;
    .end local v16    # "currentKeySetDepth":I
    .end local v18    # "outerDepth":I
    .end local v19    # "type":I
    .restart local v5    # "outerDepth":I
    .restart local v6    # "currentKeySetDepth":I
    .restart local v12    # "type":I
    :pswitch_1e0
    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    .end local v5    # "outerDepth":I
    .end local v6    # "currentKeySetDepth":I
    .end local v12    # "type":I
    .restart local v16    # "currentKeySetDepth":I
    .restart local v18    # "outerDepth":I
    .restart local v19    # "type":I
    if-eqz v11, :cond_202

    .line 1194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1195
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1194
    invoke-interface {v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1197
    :cond_202
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestKeySet:[I

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    .line 1199
    .local v5, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_209
    invoke-virtual {v5, v0}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v0

    .line 1201
    .local v0, "keysetName":Ljava/lang/String;
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {v9, v0, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1202
    move-object v11, v0

    .line 1203
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6
    :try_end_21a
    .catchall {:try_start_209 .. :try_end_21a} :catchall_221

    move v0, v6

    .line 1205
    .end local v16    # "currentKeySetDepth":I
    .local v0, "currentKeySetDepth":I
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 1206
    nop

    .line 1207
    .end local v5    # "sa":Landroid/content/res/TypedArray;
    move v6, v0

    goto :goto_228

    .line 1205
    .end local v0    # "currentKeySetDepth":I
    .restart local v5    # "sa":Landroid/content/res/TypedArray;
    .restart local v16    # "currentKeySetDepth":I
    :catchall_221
    move-exception v0

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 1206
    throw v0

    .line 1273
    .end local v5    # "sa":Landroid/content/res/TypedArray;
    .end local v15    # "tagName":Ljava/lang/String;
    :cond_226
    :goto_226
    move/from16 v6, v16

    .end local v16    # "currentKeySetDepth":I
    .restart local v6    # "currentKeySetDepth":I
    :goto_228
    move/from16 v5, v18

    goto/16 :goto_24

    .line 1181
    .end local v18    # "outerDepth":I
    .end local v19    # "type":I
    .local v5, "outerDepth":I
    .restart local v12    # "type":I
    :cond_22c
    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v19, v12

    .line 1274
    .end local v5    # "outerDepth":I
    .end local v6    # "currentKeySetDepth":I
    .end local v12    # "type":I
    .restart local v16    # "currentKeySetDepth":I
    .restart local v18    # "outerDepth":I
    .restart local v19    # "type":I
    :goto_232
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1275
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual {v7}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v5

    .line 1276
    .local v5, "publicKeyNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v9}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    move-result v6

    const-string v12, "Package"

    if-eqz v6, :cond_262

    .line 1277
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v12, " AndroidManifest.xml \'key-set\' and \'public-key\' names must be distinct."

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6

    return-object v6

    .line 1281
    :cond_262
    invoke-virtual {v9}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_26a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_30a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    .line 1282
    .local v14, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1283
    .local v15, "keySetName":Ljava/lang/String;
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/util/ArraySet;

    invoke-virtual/range {v17 .. v17}, Landroid/util/ArraySet;->size()I

    move-result v17

    const-string v3, " AndroidManifest.xml \'key-set\' "

    if-nez v17, :cond_2b1

    .line 1284
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " has no valid associated \'public-key\'. Not including in package\'s defined key-sets."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    move-object/from16 v3, p2

    move-object/from16 v4, p3

    goto :goto_26a

    .line 1288
    :cond_2b1
    invoke-virtual {v10, v15}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2de

    .line 1289
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " contained improper \'public-key\' tags. Not including in package\'s defined key-sets."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1292
    move-object/from16 v3, p2

    move-object/from16 v4, p3

    goto :goto_26a

    .line 1295
    :cond_2de
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2e8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_304

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1296
    .local v4, "s":Ljava/lang/String;
    invoke-virtual {v7, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v20, v3

    move-object/from16 v3, v17

    check-cast v3, Ljava/security/PublicKey;

    invoke-interface {v2, v15, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addKeySet(Ljava/lang/String;Ljava/security/PublicKey;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1297
    .end local v4    # "s":Ljava/lang/String;
    move-object/from16 v3, v20

    goto :goto_2e8

    .line 1298
    .end local v14    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v15    # "keySetName":Ljava/lang/String;
    :cond_304
    move-object/from16 v3, p2

    move-object/from16 v4, p3

    goto/16 :goto_26a

    .line 1299
    :cond_30a
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getKeySetMapping()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v8}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_320

    .line 1300
    invoke-interface {v2, v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUpgradeKeySets(Ljava/util/Set;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1306
    invoke-interface/range {p0 .. p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 1302
    :cond_320
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " AndroidManifest.xml does not define all \'upgrade-key-set\'s ."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    :sswitch_data_33c
    .sparse-switch
        -0x519cd6bd -> :sswitch_71
        -0x30ac780c -> :sswitch_67
        0x717268fb -> :sswitch_5d
    .end sparse-switch

    :pswitch_data_34a
    .packed-switch 0x0
        :pswitch_1e0
        :pswitch_ba
        :pswitch_98
    .end packed-switch
.end method

.method private static blacklist parseLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2558
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestLibrary:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2562
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v1

    .line 2564
    .local v1, "lname":Ljava/lang/String;
    if-eqz v1, :cond_1f

    .line 2565
    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 2566
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    .line 2567
    invoke-interface {p0, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2570
    :cond_1f
    invoke-interface {p3, p0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_27

    .line 2572
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2570
    return-object v2

    .line 2572
    .end local v1    # "lname":Ljava/lang/String;
    :catchall_27
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2573
    throw v1
.end method

.method public static blacklist parseMetaData(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Lcom/android/internal/pm/pkg/component/ParsedComponent;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 22
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p1, "component"    # Lcom/android/internal/pm/pkg/component/ParsedComponent;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "tagName"    # Ljava/lang/String;
    .param p5, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Lcom/android/internal/pm/pkg/component/ParsedComponent;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Ljava/lang/String;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Landroid/content/pm/PackageManager$Property;",
            ">;"
        }
    .end annotation

    .line 3140
    move-object/from16 v1, p4

    move-object/from16 v2, p5

    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestMetaData:[I

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    .line 3143
    .local v5, "sa":Landroid/content/res/TypedArray;
    nop

    .line 3144
    const/4 v0, 0x0

    :try_start_10
    invoke-static {v0, v0, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v6

    .line 3143
    invoke-static {v6}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3145
    .local v6, "name":Ljava/lang/String;
    if-nez v6, :cond_35

    .line 3146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " requires an android:name attribute"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_31
    .catchall {:try_start_10 .. :try_end_31} :catchall_117

    .line 3189
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 3146
    return-object v0

    .line 3149
    :cond_35
    :try_start_35
    invoke-interface/range {p0 .. p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    move-object v13, v7

    .line 3150
    .local v13, "packageName":Ljava/lang/String;
    const/4 v7, 0x0

    if-eqz p1, :cond_42

    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/component/ParsedComponent;->getName()Ljava/lang/String;

    move-result-object v8

    goto :goto_43

    :cond_42
    move-object v8, v7

    :goto_43
    move-object v14, v8

    .line 3151
    .local v14, "className":Ljava/lang/String;
    const/4 v8, 0x2

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v8

    move-object v15, v8

    .line 3152
    .local v15, "v":Landroid/util/TypedValue;
    if-eqz v15, :cond_5e

    iget v8, v15, Landroid/util/TypedValue;->resourceId:I

    if-eqz v8, :cond_5e

    .line 3153
    new-instance v0, Landroid/content/pm/PackageManager$Property;

    iget v9, v15, Landroid/util/TypedValue;->resourceId:I

    const/4 v10, 0x1

    move-object v7, v0

    move-object v8, v6

    move-object v11, v13

    move-object v12, v14

    invoke-direct/range {v7 .. v12}, Landroid/content/pm/PackageManager$Property;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;)V

    .local v0, "property":Landroid/content/pm/PackageManager$Property;
    goto/16 :goto_f4

    .line 3155
    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_5e
    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v9

    move-object v15, v9

    .line 3156
    if-eqz v15, :cond_fc

    .line 3157
    iget v9, v15, Landroid/util/TypedValue;->type:I

    const/4 v10, 0x3

    if-ne v9, v10, :cond_7d

    .line 3158
    invoke-virtual {v15}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3159
    .local v0, "cs":Ljava/lang/CharSequence;
    if-eqz v0, :cond_75

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3160
    .local v7, "stringValue":Ljava/lang/String;
    :cond_75
    new-instance v8, Landroid/content/pm/PackageManager$Property;

    invoke-direct {v8, v6, v7, v13, v14}, Landroid/content/pm/PackageManager$Property;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v8

    .line 3161
    .end local v7    # "stringValue":Ljava/lang/String;
    .local v0, "property":Landroid/content/pm/PackageManager$Property;
    goto/16 :goto_f4

    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_7d
    iget v7, v15, Landroid/util/TypedValue;->type:I

    const/16 v9, 0x12

    if-ne v7, v9, :cond_8f

    .line 3162
    new-instance v7, Landroid/content/pm/PackageManager$Property;

    iget v9, v15, Landroid/util/TypedValue;->data:I

    if-eqz v9, :cond_8a

    move v0, v8

    :cond_8a
    invoke-direct {v7, v6, v0, v13, v14}, Landroid/content/pm/PackageManager$Property;-><init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    move-object v0, v7

    .restart local v0    # "property":Landroid/content/pm/PackageManager$Property;
    goto :goto_f4

    .line 3163
    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_8f
    iget v0, v15, Landroid/util/TypedValue;->type:I

    const/16 v7, 0x10

    if-lt v0, v7, :cond_a8

    iget v0, v15, Landroid/util/TypedValue;->type:I

    const/16 v7, 0x1f

    if-gt v0, v7, :cond_a8

    .line 3165
    new-instance v0, Landroid/content/pm/PackageManager$Property;

    iget v9, v15, Landroid/util/TypedValue;->data:I

    const/4 v10, 0x0

    move-object v7, v0

    move-object v8, v6

    move-object v11, v13

    move-object v12, v14

    invoke-direct/range {v7 .. v12}, Landroid/content/pm/PackageManager$Property;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;)V

    .restart local v0    # "property":Landroid/content/pm/PackageManager$Property;
    goto :goto_f4

    .line 3166
    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_a8
    iget v0, v15, Landroid/util/TypedValue;->type:I

    const/4 v7, 0x4

    if-ne v0, v7, :cond_b7

    .line 3167
    new-instance v0, Landroid/content/pm/PackageManager$Property;

    invoke-virtual {v15}, Landroid/util/TypedValue;->getFloat()F

    move-result v7

    invoke-direct {v0, v6, v7, v13, v14}, Landroid/content/pm/PackageManager$Property;-><init>(Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;)V

    .restart local v0    # "property":Landroid/content/pm/PackageManager$Property;
    goto :goto_f4

    .line 3170
    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_b7
    const-string v0, "PackageParsing"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " only supports string, integer, float, color, boolean, and resource reference types: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 3173
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 3174
    invoke-interface/range {p0 .. p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 3175
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3170
    invoke-static {v0, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3176
    const/4 v0, 0x0

    .line 3187
    .restart local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :goto_f4
    invoke-interface {v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v7
    :try_end_f8
    .catchall {:try_start_35 .. :try_end_f8} :catchall_117

    .line 3189
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 3187
    return-object v7

    .line 3183
    .end local v0    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_fc
    :try_start_fc
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " requires an android:value or android:resource attribute"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_113
    .catchall {:try_start_fc .. :try_end_113} :catchall_117

    .line 3189
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 3183
    return-object v0

    .line 3189
    .end local v6    # "name":Ljava/lang/String;
    .end local v13    # "packageName":Ljava/lang/String;
    .end local v14    # "className":Ljava/lang/String;
    .end local v15    # "v":Landroid/util/TypedValue;
    :catchall_117
    move-exception v0

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 3190
    throw v0
.end method

.method private blacklist parseMinOrMaxSdkVersion(Landroid/content/res/TypedArray;II)I
    .registers 8
    .param p1, "sa"    # Landroid/content/res/TypedArray;
    .param p2, "attr"    # I
    .param p3, "defaultValue"    # I

    .line 1358
    move v0, p3

    .line 1359
    .local v0, "val":I
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v1

    .line 1360
    .local v1, "peekVal":Landroid/util/TypedValue;
    if-eqz v1, :cond_15

    .line 1361
    iget v2, v1, Landroid/util/TypedValue;->type:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_15

    iget v2, v1, Landroid/util/TypedValue;->type:I

    const/16 v3, 0x1f

    if-gt v2, v3, :cond_15

    .line 1363
    iget v0, v1, Landroid/util/TypedValue;->data:I

    .line 1366
    :cond_15
    return v0
.end method

.method private blacklist parseMonolithicPackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 14
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "apkFile"    # Ljava/io/File;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/io/File;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 417
    and-int/lit8 v0, p3, -0x21

    .line 418
    .local v0, "liteParseFlags":I
    nop

    .line 419
    invoke-static {p1, p2, v0}, Landroid/content/pm/parsing/ApkLiteParseUtils;->parseMonolithicPackageLite(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 420
    .local v1, "liteResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/parsing/PackageLite;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 421
    invoke-interface {p1, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 424
    :cond_12
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/parsing/PackageLite;

    .line 425
    .local v2, "lite":Landroid/content/pm/parsing/PackageLite;
    new-instance v7, Lcom/android/internal/pm/split/DefaultSplitAssetLoader;

    invoke-direct {v7, v2, p3}, Lcom/android/internal/pm/split/DefaultSplitAssetLoader;-><init>(Landroid/content/pm/parsing/PackageLite;I)V

    .line 427
    .local v7, "assetLoader":Lcom/android/internal/pm/split/SplitAssetLoader;
    :try_start_1d
    invoke-virtual {v2}, Landroid/content/pm/parsing/PackageLite;->isIsSdkLibrary()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->disallowSdkLibsToBeApps()Z

    move-result v3

    if-eqz v3, :cond_2b

    const/4 v3, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    move v9, v3

    .line 428
    .local v9, "shouldSkipComponents":Z
    nop

    .line 430
    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    .line 428
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v8, p3

    invoke-direct/range {v3 .. v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseBaseApk(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;Ljava/lang/String;Lcom/android/internal/pm/split/SplitAssetLoader;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .line 432
    .local v3, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_48

    .line 433
    invoke-interface {p1, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_44} :catch_60
    .catchall {:try_start_1d .. :try_end_44} :catchall_5e

    .line 442
    invoke-static {v7}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 433
    return-object v4

    .line 436
    :cond_48
    :try_start_48
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 437
    invoke-virtual {v2}, Landroid/content/pm/parsing/PackageLite;->isUse32bitAbi()Z

    move-result v5

    invoke-interface {v4, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->set32BitAbiPreferred(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v4

    .line 436
    invoke-interface {p1, v4}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_5a} :catch_60
    .catchall {:try_start_48 .. :try_end_5a} :catchall_5e

    .line 442
    invoke-static {v7}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 436
    return-object v4

    .line 442
    .end local v3    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v9    # "shouldSkipComponents":Z
    :catchall_5e
    move-exception v3

    goto :goto_7e

    .line 438
    :catch_60
    move-exception v3

    .line 439
    .local v3, "e":Ljava/io/IOException;
    :try_start_61
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to get path: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0x66

    invoke-interface {p1, v5, v4, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;Ljava/lang/Exception;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_7a
    .catchall {:try_start_61 .. :try_end_7a} :catchall_5e

    .line 442
    invoke-static {v7}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 439
    return-object v4

    .line 442
    .end local v3    # "e":Ljava/io/IOException;
    :goto_7e
    invoke-static {v7}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 443
    throw v3
.end method

.method private static blacklist parseOriginalPackage(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 3058
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestOriginalPackage:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 3060
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1, v1}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1

    .line 3063
    .local v1, "orig":Ljava/lang/String;
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 3064
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addOriginalPackage(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3066
    :cond_18
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_20

    .line 3068
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3066
    return-object v2

    .line 3068
    .end local v1    # "orig":Ljava/lang/String;
    :catchall_20
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3069
    throw v1
.end method

.method private static blacklist parseOverlay(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 12
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2956
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestResourceOverlay:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2958
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x1

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2959
    .local v2, "target":Ljava/lang/String;
    const/4 v3, 0x0

    invoke-static {v3, v3, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v4

    .line 2961
    .local v4, "priority":I
    if-nez v2, :cond_1c

    .line 2962
    const-string v1, "<overlay> does not specify a target package"

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_af

    .line 2991
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2962
    return-object v1

    .line 2963
    :cond_1c
    if-ltz v4, :cond_a5

    const/16 v5, 0x270f

    if-le v4, v5, :cond_24

    goto/16 :goto_a5

    .line 2968
    :cond_24
    const/4 v5, 0x5

    :try_start_25
    invoke-virtual {v0, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2970
    .local v5, "propName":Ljava/lang/String;
    const/4 v6, 0x6

    invoke-virtual {v0, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2972
    .local v6, "propValue":Ljava/lang/String;
    invoke-static {v5, v6}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->checkRequiredSystemProperties(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_76

    .line 2973
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skipping target and overlay pair "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " and "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2974
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": overlay ignored due to required system property: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " with value: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2977
    .local v1, "message":Ljava/lang/String;
    const-string v3, "PackageParsing"

    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2978
    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->skip(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_72
    .catchall {:try_start_25 .. :try_end_72} :catchall_af

    .line 2991
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2978
    return-object v3

    .line 2981
    .end local v1    # "message":Ljava/lang/String;
    :cond_76
    :try_start_76
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setResourceOverlay(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2982
    invoke-interface {v1, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOverlayTarget(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2983
    invoke-interface {v1, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOverlayPriority(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2985
    const/4 v7, 0x3

    invoke-virtual {v0, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2984
    invoke-interface {v1, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOverlayTargetOverlayableName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2987
    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2986
    invoke-interface {v1, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOverlayCategory(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2989
    const/4 v7, 0x4

    invoke-static {v3, v7, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v3

    .line 2988
    invoke-interface {v1, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setOverlayIsStatic(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2981
    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_a1
    .catchall {:try_start_76 .. :try_end_a1} :catchall_af

    .line 2991
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2981
    return-object v1

    .line 2964
    .end local v5    # "propName":Ljava/lang/String;
    .end local v6    # "propValue":Ljava/lang/String;
    :cond_a5
    :goto_a5
    :try_start_a5
    const-string v1, "<overlay> priority must be between 0 and 9999"

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_ab
    .catchall {:try_start_a5 .. :try_end_ab} :catchall_af

    .line 2991
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2964
    return-object v1

    .line 2991
    .end local v2    # "target":Ljava/lang/String;
    .end local v4    # "priority":I
    :catchall_af
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2992
    throw v1
.end method

.method private static blacklist parsePermission(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1334
    sget-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    invoke-static {p1, p2, p3, v0, p0}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->parsePermission(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1336
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedPermission;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1337
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1339
    :cond_11
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 1340
    .local v1, "permission":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    if-eqz v1, :cond_1c

    .line 1341
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1343
    :cond_1c
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist parsePermissionGroup(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 6
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1323
    sget-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    invoke-static {p1, p2, p3, v0, p0}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->parsePermissionGroup(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1325
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1326
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1328
    :cond_11
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist parsePermissionTree(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 6
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1349
    sget-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    invoke-static {p1, p2, p3, v0, p0}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->parsePermissionTree(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1351
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedPermission;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1352
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1354
    :cond_11
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist parseProcesses(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;[Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 12
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "separateProcesses"    # [Ljava/lang/String;
    .param p5, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "[",
            "Ljava/lang/String;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2760
    nop

    .line 2761
    move-object v0, p4

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p5

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/android/internal/pm/pkg/component/ParsedProcessUtils;->parseProcesses([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ILandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 2763
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedProcess;>;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 2764
    invoke-interface {p0, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 2767
    :cond_16
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setProcesses(Ljava/util/Map;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist parseProfileable(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 9
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2773
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestProfileable:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2775
    .local v0, "sa":Landroid/content/res/TypedArray;
    :try_start_6
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isProfileableByShell()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_17

    .line 2776
    invoke-static {v2, v3, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_17

    :cond_15
    move v1, v2

    goto :goto_18

    :cond_17
    :goto_17
    move v1, v3

    .line 2775
    :goto_18
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setProfileableByShell(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    .line 2777
    .local v1, "newPkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isProfileable()Z

    move-result v4

    if-eqz v4, :cond_2a

    .line 2778
    invoke-static {v3, v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->bool(ZILandroid/content/res/TypedArray;)Z

    move-result v4

    if-eqz v4, :cond_2a

    move v2, v3

    goto :goto_2b

    :cond_2a
    nop

    .line 2777
    :goto_2b
    invoke-interface {v1, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setProfileable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    invoke-interface {p0, v2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_33
    .catchall {:try_start_6 .. :try_end_33} :catchall_37

    .line 2780
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2777
    return-object v2

    .line 2780
    .end local v1    # "newPkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :catchall_37
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2781
    throw v1
.end method

.method private static blacklist parseProtectedBroadcast(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2997
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestProtectedBroadcast:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 3001
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-static {v1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonResString(ILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v1

    .line 3002
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_10

    .line 3003
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addProtectedBroadcast(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 3005
    :cond_10
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    .line 3007
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3005
    return-object v2

    .line 3007
    .end local v1    # "name":Ljava/lang/String;
    :catchall_18
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3008
    throw v1
.end method

.method private static blacklist parseQueries(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 24
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1848
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v12

    .line 1850
    .local v12, "depth":I
    :goto_c
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move v13, v0

    .local v13, "type":I
    const/4 v14, 0x1

    if-eq v0, v14, :cond_1d9

    const/4 v0, 0x3

    if-ne v13, v0, :cond_1d

    .line 1852
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    if-le v0, v12, :cond_1d9

    .line 1853
    :cond_1d
    const/4 v0, 0x2

    if-eq v13, v0, :cond_21

    .line 1854
    goto :goto_c

    .line 1856
    :cond_21
    sget-object v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v0, v11}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1857
    goto :goto_c

    .line 1859
    :cond_2a
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "intent"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_156

    .line 1860
    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v1, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v7, p0

    invoke-static/range {v1 .. v7}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoUtils;->parseIntentInfo(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1863
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_50

    .line 1864
    invoke-interface {v8, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1867
    :cond_50
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    invoke-virtual {v1}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v1

    .line 1869
    .local v1, "intentInfo":Landroid/content/IntentFilter;
    const/4 v2, 0x0

    .line 1870
    .local v2, "data":Landroid/net/Uri;
    const/4 v3, 0x0

    .line 1871
    .local v3, "dataType":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1872
    .local v4, "host":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/IntentFilter;->countActions()I

    move-result v5

    .line 1873
    .local v5, "numActions":I
    invoke-virtual {v1}, Landroid/content/IntentFilter;->countDataSchemes()I

    move-result v6

    .line 1874
    .local v6, "numSchemes":I
    invoke-virtual {v1}, Landroid/content/IntentFilter;->countDataTypes()I

    move-result v7

    .line 1875
    .local v7, "numTypes":I
    invoke-virtual {v1}, Landroid/content/IntentFilter;->getHosts()[Ljava/lang/String;

    move-result-object v15

    array-length v15, v15

    .line 1876
    .local v15, "numHosts":I
    if-nez v6, :cond_7b

    if-nez v7, :cond_7b

    if-nez v5, :cond_7b

    .line 1877
    const-string v14, "intent tags must contain either an action or data."

    invoke-interface {v8, v14}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v14

    return-object v14

    .line 1879
    :cond_7b
    if-le v5, v14, :cond_84

    .line 1880
    const-string v14, "intent tag may have at most one action."

    invoke-interface {v8, v14}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v14

    return-object v14

    .line 1882
    :cond_84
    if-le v7, v14, :cond_8d

    .line 1883
    const-string v14, "intent tag may have at most one data type."

    invoke-interface {v8, v14}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v14

    return-object v14

    .line 1885
    :cond_8d
    if-le v6, v14, :cond_96

    .line 1886
    const-string v14, "intent tag may have at most one data scheme."

    invoke-interface {v8, v14}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v14

    return-object v14

    .line 1888
    :cond_96
    if-le v15, v14, :cond_9f

    .line 1889
    const-string v14, "intent tag may have at most one data host."

    invoke-interface {v8, v14}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v14

    return-object v14

    .line 1891
    :cond_9f
    new-instance v16, Landroid/content/Intent;

    invoke-direct/range {v16 .. v16}, Landroid/content/Intent;-><init>()V

    move-object/from16 v17, v16

    .line 1892
    .local v17, "intent":Landroid/content/Intent;
    const/16 v16, 0x0

    .local v16, "i":I
    invoke-virtual {v1}, Landroid/content/IntentFilter;->countCategories()I

    move-result v14

    move-object/from16 v18, v0

    move/from16 v0, v16

    .end local v16    # "i":I
    .local v0, "i":I
    .local v14, "max":I
    .local v18, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    :goto_b0
    if-ge v0, v14, :cond_c6

    .line 1893
    move-object/from16 v16, v2

    .end local v2    # "data":Landroid/net/Uri;
    .local v16, "data":Landroid/net/Uri;
    invoke-virtual {v1, v0}, Landroid/content/IntentFilter;->getCategory(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v19, v3

    move-object/from16 v3, v17

    .end local v17    # "intent":Landroid/content/Intent;
    .local v3, "intent":Landroid/content/Intent;
    .local v19, "dataType":Ljava/lang/String;
    invoke-virtual {v3, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1892
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v16

    move-object/from16 v3, v19

    goto :goto_b0

    .end local v16    # "data":Landroid/net/Uri;
    .end local v19    # "dataType":Ljava/lang/String;
    .restart local v2    # "data":Landroid/net/Uri;
    .local v3, "dataType":Ljava/lang/String;
    .restart local v17    # "intent":Landroid/content/Intent;
    :cond_c6
    move-object/from16 v16, v2

    move-object/from16 v19, v3

    move-object/from16 v3, v17

    .line 1895
    .end local v0    # "i":I
    .end local v2    # "data":Landroid/net/Uri;
    .end local v14    # "max":I
    .end local v17    # "intent":Landroid/content/Intent;
    .local v3, "intent":Landroid/content/Intent;
    .restart local v16    # "data":Landroid/net/Uri;
    .restart local v19    # "dataType":Ljava/lang/String;
    const/4 v0, 0x1

    if-ne v15, v0, :cond_d7

    .line 1896
    invoke-virtual {v1}, Landroid/content/IntentFilter;->getHosts()[Ljava/lang/String;

    move-result-object v2

    const/4 v14, 0x0

    aget-object v4, v2, v14

    goto :goto_d8

    .line 1895
    :cond_d7
    const/4 v14, 0x0

    .line 1898
    :goto_d8
    const-string v2, "/*"

    if-ne v6, v0, :cond_f8

    .line 1899
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    .line 1900
    move/from16 v17, v6

    .end local v6    # "numSchemes":I
    .local v17, "numSchemes":I
    invoke-virtual {v1, v14}, Landroid/content/IntentFilter;->getDataScheme(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1901
    invoke-virtual {v0, v4}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1902
    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1903
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .end local v16    # "data":Landroid/net/Uri;
    .local v0, "data":Landroid/net/Uri;
    goto :goto_fc

    .line 1898
    .end local v0    # "data":Landroid/net/Uri;
    .end local v17    # "numSchemes":I
    .restart local v6    # "numSchemes":I
    .restart local v16    # "data":Landroid/net/Uri;
    :cond_f8
    move/from16 v17, v6

    .end local v6    # "numSchemes":I
    .restart local v17    # "numSchemes":I
    move-object/from16 v0, v16

    .line 1905
    .end local v16    # "data":Landroid/net/Uri;
    .restart local v0    # "data":Landroid/net/Uri;
    :goto_fc
    const/4 v6, 0x1

    if-ne v7, v6, :cond_13f

    .line 1906
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/content/IntentFilter;->getDataType(I)Ljava/lang/String;

    move-result-object v14

    .line 1909
    .end local v19    # "dataType":Ljava/lang/String;
    .local v14, "dataType":Ljava/lang/String;
    const-string v6, "/"

    invoke-virtual {v14, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_11e

    .line 1910
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v14, v6

    .line 1912
    :cond_11e
    if-nez v0, :cond_13c

    .line 1913
    new-instance v6, Landroid/net/Uri$Builder;

    invoke-direct {v6}, Landroid/net/Uri$Builder;-><init>()V

    .line 1914
    move-object/from16 v16, v0

    .end local v0    # "data":Landroid/net/Uri;
    .restart local v16    # "data":Landroid/net/Uri;
    const-string v0, "content"

    invoke-virtual {v6, v0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1915
    const-string v6, "*"

    invoke-virtual {v0, v6}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1916
    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1917
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .end local v16    # "data":Landroid/net/Uri;
    .restart local v0    # "data":Landroid/net/Uri;
    goto :goto_143

    .line 1912
    :cond_13c
    move-object/from16 v16, v0

    .end local v0    # "data":Landroid/net/Uri;
    .restart local v16    # "data":Landroid/net/Uri;
    goto :goto_143

    .line 1905
    .end local v14    # "dataType":Ljava/lang/String;
    .end local v16    # "data":Landroid/net/Uri;
    .restart local v0    # "data":Landroid/net/Uri;
    .restart local v19    # "dataType":Ljava/lang/String;
    :cond_13f
    move-object/from16 v16, v0

    .end local v0    # "data":Landroid/net/Uri;
    .restart local v16    # "data":Landroid/net/Uri;
    move-object/from16 v14, v19

    .line 1920
    .end local v16    # "data":Landroid/net/Uri;
    .end local v19    # "dataType":Ljava/lang/String;
    .restart local v0    # "data":Landroid/net/Uri;
    .restart local v14    # "dataType":Ljava/lang/String;
    :goto_143
    invoke-virtual {v3, v0, v14}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1921
    const/4 v2, 0x1

    if-ne v5, v2, :cond_151

    .line 1922
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1924
    :cond_151
    invoke-interface {v9, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addQueriesIntent(Landroid/content/Intent;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1925
    .end local v0    # "data":Landroid/net/Uri;
    .end local v1    # "intentInfo":Landroid/content/IntentFilter;
    .end local v3    # "intent":Landroid/content/Intent;
    .end local v4    # "host":Ljava/lang/String;
    .end local v5    # "numActions":I
    .end local v7    # "numTypes":I
    .end local v14    # "dataType":Ljava/lang/String;
    .end local v15    # "numHosts":I
    .end local v17    # "numSchemes":I
    .end local v18    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    goto/16 :goto_c

    :cond_156
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "package"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18e

    .line 1926
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestQueriesPackage:[I

    invoke-virtual {v10, v11, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 1929
    .local v1, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_169
    invoke-virtual {v1, v0, v0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0

    .line 1931
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_17d

    .line 1932
    const-string v2, "Package name is missing from package tag."

    invoke-interface {v8, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_179
    .catchall {:try_start_169 .. :try_end_179} :catchall_189

    .line 1936
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1932
    return-object v2

    .line 1934
    :cond_17d
    :try_start_17d
    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v9, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addQueriesPackage(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_184
    .catchall {:try_start_17d .. :try_end_184} :catchall_189

    .line 1936
    nop

    .end local v0    # "packageName":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1937
    goto :goto_1d7

    .line 1936
    :catchall_189
    move-exception v0

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1937
    throw v0

    .line 1938
    .end local v1    # "sa":Landroid/content/res/TypedArray;
    :cond_18e
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "provider"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d7

    .line 1939
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestQueriesProvider:[I

    invoke-virtual {v10, v11, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 1942
    .restart local v1    # "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_1a1
    invoke-virtual {v1, v0, v0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0

    .line 1944
    .local v0, "authorities":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1b7

    .line 1945
    const-string v2, "Authority missing from provider tag."

    const/16 v3, -0x6c

    invoke-interface {v8, v3, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_1b3
    .catchall {:try_start_1a1 .. :try_end_1b3} :catchall_1d2

    .line 1955
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1945
    return-object v2

    .line 1950
    :cond_1b7
    :try_start_1b7
    new-instance v2, Ljava/util/StringTokenizer;

    const-string v3, ";"

    invoke-direct {v2, v0, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1951
    .local v2, "authoritiesTokenizer":Ljava/util/StringTokenizer;
    :goto_1be
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1cc

    .line 1952
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addQueriesProvider(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_1cb
    .catchall {:try_start_1b7 .. :try_end_1cb} :catchall_1d2

    goto :goto_1be

    .line 1955
    .end local v0    # "authorities":Ljava/lang/String;
    .end local v2    # "authoritiesTokenizer":Ljava/util/StringTokenizer;
    :cond_1cc
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1956
    nop

    .line 1957
    .end local v1    # "sa":Landroid/content/res/TypedArray;
    goto/16 :goto_c

    .line 1955
    .restart local v1    # "sa":Landroid/content/res/TypedArray;
    :catchall_1d2
    move-exception v0

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1956
    throw v0

    .line 1938
    .end local v1    # "sa":Landroid/content/res/TypedArray;
    :cond_1d7
    :goto_1d7
    goto/16 :goto_c

    .line 1959
    :cond_1d9
    invoke-interface/range {p0 .. p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method private blacklist parseRequiredFeature(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "attrs"    # Landroid/util/AttributeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Landroid/content/res/Resources;",
            "Landroid/util/AttributeSet;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1506
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestRequiredFeature:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1509
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1511
    .local v1, "featureName":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1512
    const-string v2, "Feature name is missing from <required-feature> tag."

    invoke-interface {p1, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    goto :goto_1c

    .line 1513
    :cond_18
    invoke-interface {p1, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_20

    .line 1515
    :goto_1c
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1511
    return-object v2

    .line 1515
    .end local v1    # "featureName":Ljava/lang/String;
    :catchall_20
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1516
    throw v1
.end method

.method private blacklist parseRequiredNotFeature(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "attrs"    # Landroid/util/AttributeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Landroid/content/res/Resources;",
            "Landroid/util/AttributeSet;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1521
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestRequiredNotFeature:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1524
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1526
    .local v1, "featureName":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1527
    const-string v2, "Feature name is missing from <required-not-feature> tag."

    invoke-interface {p1, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    goto :goto_1c

    .line 1528
    :cond_18
    invoke-interface {p1, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_20

    .line 1530
    :goto_1c
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1526
    return-object v2

    .line 1530
    .end local v1    # "featureName":Ljava/lang/String;
    :catchall_20
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1531
    throw v1
.end method

.method private static blacklist parseRestrictUpdateHash(ILandroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 14
    .param p0, "flags"    # I
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "res"    # Landroid/content/res/Resources;
    .param p4, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 1813
    and-int/lit8 v0, p0, 0x10

    if-eqz v0, :cond_4d

    .line 1814
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestRestrictUpdate:[I

    invoke-virtual {p3, p4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1816
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_b
    invoke-virtual {v0, v1, v1}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1

    .line 1820
    .local v1, "hash":Ljava/lang/String;
    if-eqz v1, :cond_40

    .line 1821
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 1822
    .local v2, "hashLength":I
    div-int/lit8 v3, v2, 0x2

    new-array v3, v3, [B

    .line 1823
    .local v3, "hashBytes":[B
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1a
    if-ge v4, v2, :cond_3b

    .line 1824
    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v6

    shl-int/lit8 v6, v6, 0x4

    add-int/lit8 v8, v4, 0x1

    .line 1826
    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v7

    add-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    .line 1823
    add-int/lit8 v4, v4, 0x2

    goto :goto_1a

    .line 1828
    .end local v4    # "i":I
    :cond_3b
    invoke-interface {p2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRestrictUpdateHash([B)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1829
    nop

    .end local v2    # "hashLength":I
    .end local v3    # "hashBytes":[B
    goto :goto_44

    .line 1830
    :cond_40
    const/4 v2, 0x0

    invoke-interface {p2, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRestrictUpdateHash([B)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_44
    .catchall {:try_start_b .. :try_end_44} :catchall_48

    .line 1833
    .end local v1    # "hash":Ljava/lang/String;
    :goto_44
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1834
    goto :goto_4d

    .line 1833
    :catchall_48
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1834
    throw v1

    .line 1836
    .end local v0    # "sa":Landroid/content/res/TypedArray;
    :cond_4d
    :goto_4d
    invoke-interface {p1, p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist parseSdkLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 9
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2484
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestSdkLibrary:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2487
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v1

    .line 2489
    .local v1, "lname":Ljava/lang/String;
    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    .line 2494
    .local v2, "versionMajor":I
    if-eqz v1, :cond_65

    if-gez v2, :cond_16

    goto :goto_65

    .line 2497
    :cond_16
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_28

    .line 2498
    const-string v3, "sharedUserId not allowed in SDK library"

    const/16 v4, -0x6b

    invoke-interface {p3, v4, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_8a

    .line 2511
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2498
    return-object v3

    .line 2502
    :cond_28
    :try_start_28
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4d

    .line 2503
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Multiple SDKs for package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2504
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2503
    invoke-interface {p3, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_49
    .catchall {:try_start_28 .. :try_end_49} :catchall_8a

    .line 2511
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2503
    return-object v3

    .line 2507
    :cond_4d
    :try_start_4d
    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSdkLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v4

    .line 2508
    invoke-interface {v4, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSdkLibVersionMajor(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v4

    .line 2509
    invoke-interface {v4, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSdkLibrary(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v3

    .line 2507
    invoke-interface {p3, v3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_61
    .catchall {:try_start_4d .. :try_end_61} :catchall_8a

    .line 2511
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2507
    return-object v3

    .line 2495
    :cond_65
    :goto_65
    :try_start_65
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bad sdk-library declaration name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_86
    .catchall {:try_start_65 .. :try_end_86} :catchall_8a

    .line 2511
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2495
    return-object v3

    .line 2511
    .end local v1    # "lname":Ljava/lang/String;
    .end local v2    # "versionMajor":I
    :catchall_8a
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2512
    throw v1
.end method

.method private static blacklist parseSharedUser(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 9
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "sa"    # Landroid/content/res/TypedArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/TypedArray;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 1139
    const/4 v0, 0x0

    invoke-static {v0, v0, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->nonConfigString(IILandroid/content/res/TypedArray;)Ljava/lang/String;

    move-result-object v1

    .line 1140
    .local v1, "str":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1141
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1144
    :cond_10
    const-string v2, "android"

    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_4f

    .line 1145
    invoke-static {p0, v1, v3, v3}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->validateName(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;ZZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    .line 1147
    .local v2, "nameResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 1148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<manifest> specifies bad sharedUserId name \""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1150
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1148
    const/16 v3, -0x6b

    invoke-interface {p0, v3, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1154
    .end local v2    # "nameResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_4f
    const/4 v2, 0x0

    .line 1156
    .local v2, "leaving":Z
    const/16 v4, 0xd

    invoke-static {v0, v4, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInteger(IILandroid/content/res/TypedArray;)I

    move-result v4

    .line 1157
    .local v4, "max":I
    if-eqz v4, :cond_5d

    sget v5, Landroid/os/Build$VERSION;->RESOURCES_SDK_INT:I

    if-ge v4, v5, :cond_5d

    move v0, v3

    .line 1160
    .end local v2    # "leaving":Z
    .end local v4    # "max":I
    .local v0, "leaving":Z
    :cond_5d
    nop

    .line 1161
    invoke-interface {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLeavingSharedUser(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 1162
    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSharedUserId(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 1164
    const/4 v3, 0x3

    invoke-static {v3, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->resId(ILandroid/content/res/TypedArray;)I

    move-result v3

    .line 1163
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSharedUserLabelResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 1160
    invoke-interface {p0, v2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2
.end method

.method private blacklist parseSplitApk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;ILandroid/content/res/AssetManager;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 16
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "splitIndex"    # I
    .param p4, "assets"    # Landroid/content/res/AssetManager;
    .param p5, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "I",
            "Landroid/content/res/AssetManager;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 656
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p3

    .line 661
    .local v0, "apkPath":Ljava/lang/String;
    invoke-virtual {p4, v0}, Landroid/content/res/AssetManager;->findCookieForPath(Ljava/lang/String;)I

    move-result v1

    .line 662
    .local v1, "cookie":I
    if-nez v1, :cond_26

    .line 663
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed adding asset path: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x65

    invoke-interface {p1, v3, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 666
    :cond_26
    :try_start_26
    const-string v2, "AndroidManifest.xml"

    invoke-virtual {p4, v1, v2}, Landroid/content/res/AssetManager;->openXmlResourceParser(ILjava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v2
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2c} :catch_8e

    .line 668
    .local v2, "parser":Landroid/content/res/XmlResourceParser;
    :try_start_2c
    new-instance v6, Landroid/content/res/Resources;

    iget-object v3, p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    const/4 v4, 0x0

    invoke-direct {v6, p4, v3, v4}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    .line 669
    .local v6, "res":Landroid/content/res/Resources;
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v7, v2

    move v8, p5

    move v9, p3

    invoke-direct/range {v3 .. v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSplitApk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;II)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .line 671
    .local v3, "parseResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 672
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getErrorCode()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " (at "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 673
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "): "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 674
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 672
    invoke-interface {p1, v4, v5}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_75
    .catchall {:try_start_2c .. :try_end_75} :catchall_82

    .line 678
    if-eqz v2, :cond_7a

    :try_start_77
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->close()V

    .line 672
    :cond_7a
    return-object v4

    .line 677
    :cond_7b
    nop

    .line 678
    if-eqz v2, :cond_81

    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_81} :catch_8e

    .line 677
    :cond_81
    return-object v3

    .line 666
    .end local v3    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v6    # "res":Landroid/content/res/Resources;
    :catchall_82
    move-exception v3

    if-eqz v2, :cond_8d

    :try_start_85
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8d

    :catchall_89
    move-exception v4

    :try_start_8a
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "apkPath":Ljava/lang/String;
    .end local v1    # "cookie":I
    .end local p0    # "this":Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
    .end local p1    # "input":Landroid/content/pm/parsing/result/ParseInput;
    .end local p2    # "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .end local p3    # "splitIndex":I
    .end local p4    # "assets":Landroid/content/res/AssetManager;
    .end local p5    # "flags":I
    :cond_8d
    :goto_8d
    throw v3
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_8e} :catch_8e

    .line 678
    .end local v2    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v0    # "apkPath":Ljava/lang/String;
    .restart local v1    # "cookie":I
    .restart local p0    # "this":Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;
    .restart local p1    # "input":Landroid/content/pm/parsing/result/ParseInput;
    .restart local p2    # "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .restart local p3    # "splitIndex":I
    .restart local p4    # "assets":Landroid/content/res/AssetManager;
    .restart local p5    # "flags":I
    :catch_8e
    move-exception v2

    .line 679
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to read manifest from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, -0x66

    invoke-interface {p1, v4, v3, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;Ljava/lang/Exception;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method

.method private blacklist parseSplitApk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;II)Landroid/content/pm/parsing/result/ParseResult;
    .registers 14
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "res"    # Landroid/content/res/Resources;
    .param p4, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p5, "flags"    # I
    .param p6, "splitIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "II)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 751
    nop

    .line 752
    invoke-static {p1, p4}, Landroid/content/pm/parsing/ApkLiteParseUtils;->parsePackageSplitNames(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 753
    .local v0, "packageSplitResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 754
    invoke-interface {p1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 759
    :cond_10
    const/4 v1, 0x0

    .line 761
    .local v1, "foundApp":Z
    invoke-interface {p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    .line 762
    .local v2, "outerDepth":I
    :cond_15
    :goto_15
    invoke-interface {p4}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    move v4, v3

    .local v4, "type":I
    const/4 v5, 0x1

    if-eq v3, v5, :cond_65

    .line 763
    add-int/lit8 v3, v2, 0x1

    invoke-interface {p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-lt v3, v5, :cond_15

    const/4 v3, 0x2

    if-eq v4, v3, :cond_29

    .line 764
    goto :goto_15

    .line 766
    :cond_29
    sget-object v3, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v3, p4}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 767
    goto :goto_15

    .line 771
    :cond_32
    invoke-interface {p4}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 772
    .local v3, "tagName":Ljava/lang/String;
    const-string v5, "application"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_53

    .line 773
    if-eqz v1, :cond_4d

    .line 777
    const-string v5, "PackageParsing"

    const-string v6, "<manifest> has more than one <application>"

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    const/4 v5, 0x0

    invoke-interface {p1, v5}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    .local v5, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_59

    .line 781
    .end local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_4d
    const/4 v1, 0x1

    .line 782
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSplitApplication(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;II)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    .restart local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_59

    .line 785
    .end local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_53
    const-string v5, "<manifest>"

    invoke-static {v5, p2, p4, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    .line 788
    .restart local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :goto_59
    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v6

    if-eqz v6, :cond_64

    .line 789
    invoke-interface {p1, v5}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6

    return-object v6

    .line 791
    .end local v3    # "tagName":Ljava/lang/String;
    .end local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_64
    goto :goto_15

    .line 793
    :cond_65
    if-nez v1, :cond_7b

    .line 794
    const-string v3, "<manifest> does not contain an <application>"

    const-wide/32 v5, 0x8fcab42

    invoke-interface {p1, v3, v5, v6}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .line 796
    .local v3, "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v5

    if-eqz v5, :cond_7b

    .line 797
    invoke-interface {p1, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    return-object v5

    .line 801
    .end local v3    # "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_7b
    invoke-interface {p1, p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method

.method private blacklist parseSplitApplication(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;II)Landroid/content/pm/parsing/result/ParseResult;
    .registers 30
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "res"    # Landroid/content/res/Resources;
    .param p4, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p5, "flags"    # I
    .param p6, "splitIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "II)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 814
    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p4

    move/from16 v12, p6

    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestApplication:[I

    move-object/from16 v11, p3

    invoke-virtual {v11, v13, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v10

    .line 816
    .local v10, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x7

    const/4 v9, 0x1

    :try_start_14
    invoke-virtual {v10, v0, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-interface {v14, v12, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSplitHasCode(IZ)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 819
    const/16 v0, 0x2e

    invoke-virtual {v10, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_14 .. :try_end_21} :catchall_1ee

    .line 821
    .local v0, "classLoaderName":Ljava/lang/String;
    if-eqz v0, :cond_4b

    :try_start_23
    invoke-static {v0}, Lcom/android/internal/os/ClassLoaderFactory;->isValidClassLoaderName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_4b

    .line 825
    :cond_2a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid class loader name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v15, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_41
    .catchall {:try_start_23 .. :try_end_41} :catchall_45

    .line 828
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 825
    return-object v1

    .line 828
    .end local v0    # "classLoaderName":Ljava/lang/String;
    :catchall_45
    move-exception v0

    move-object/from16 v22, v10

    move-object v8, v15

    goto/16 :goto_1f2

    .line 823
    .restart local v0    # "classLoaderName":Ljava/lang/String;
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-interface {v14, v12, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSplitClassLoaderName(ILjava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_1ee

    .line 828
    .end local v0    # "classLoaderName":Ljava/lang/String;
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 829
    nop

    .line 835
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSplitNames()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v12

    .line 837
    .local v0, "defaultSplitName":Ljava/lang/String;
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v8

    .line 839
    .local v8, "depth":I
    :goto_5c
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    move v6, v1

    .local v6, "type":I
    if-eq v1, v9, :cond_1e2

    const/4 v1, 0x3

    if-ne v6, v1, :cond_76

    .line 841
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    if-le v2, v8, :cond_6d

    goto :goto_76

    :cond_6d
    move/from16 v19, v6

    move/from16 v20, v8

    move-object/from16 v22, v10

    move-object v8, v15

    goto/16 :goto_1e9

    .line 842
    :cond_76
    :goto_76
    const/4 v2, 0x2

    if-eq v6, v2, :cond_7a

    .line 843
    goto :goto_5c

    .line 845
    :cond_7a
    sget-object v3, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sAconfigFlags:Lcom/android/internal/pm/pkg/component/AconfigFlags;

    invoke-virtual {v3, v13}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v3

    if-eqz v3, :cond_83

    .line 846
    goto :goto_5c

    .line 849
    :cond_83
    const/16 v16, 0x0

    .line 852
    .local v16, "mainComponent":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 853
    .local v5, "tagName":Ljava/lang/String;
    const/16 v17, 0x0

    .line 854
    .local v17, "isActivity":Z
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_1f6

    :cond_92
    goto :goto_c4

    :sswitch_93
    const-string v1, "service"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    move v1, v2

    goto :goto_c5

    :sswitch_9d
    const-string v1, "activity-alias"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    const/4 v1, 0x4

    goto :goto_c5

    :sswitch_a7
    const-string v1, "receiver"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    move v1, v9

    goto :goto_c5

    :sswitch_b1
    const-string v2, "provider"

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_92

    goto :goto_c5

    :sswitch_ba
    const-string v1, "activity"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    const/4 v1, 0x0

    goto :goto_c5

    :goto_c4
    const/4 v1, -0x1

    :goto_c5
    packed-switch v1, :pswitch_data_20c

    .line 907
    move-object/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    move-object v6, v14

    move-object v5, v15

    .end local v5    # "tagName":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v8    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .local v18, "tagName":Ljava/lang/String;
    .local v19, "type":I
    .local v20, "depth":I
    .local v22, "sa":Landroid/content/res/TypedArray;
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v18

    move-object/from16 v4, p2

    move-object v8, v5

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseSplitBaseAppChildTags(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto/16 :goto_1c6

    .line 896
    .end local v2    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v18    # "tagName":Ljava/lang/String;
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v5    # "tagName":Ljava/lang/String;
    .restart local v6    # "type":I
    .restart local v8    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :pswitch_e7
    sget-boolean v4, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v18, v5

    .end local v5    # "tagName":Ljava/lang/String;
    .restart local v18    # "tagName":Ljava/lang/String;
    move-object v5, v0

    move/from16 v19, v6

    .end local v6    # "type":I
    .restart local v19    # "type":I
    move-object/from16 v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/component/ParsedActivityUtils;->parseActivityAlias(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 898
    .local v1, "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_10b

    .line 899
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 900
    .local v2, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v14, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 901
    move-object/from16 v16, v2

    .line 904
    .end local v2    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_10b
    move-object v2, v1

    .line 905
    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;
    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    move-object v8, v15

    goto/16 :goto_1c6

    .line 885
    .end local v1    # "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    .end local v2    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v18    # "tagName":Ljava/lang/String;
    .end local v19    # "type":I
    .restart local v5    # "tagName":Ljava/lang/String;
    .restart local v6    # "type":I
    :pswitch_115
    move-object/from16 v18, v5

    move/from16 v19, v6

    .end local v5    # "tagName":Ljava/lang/String;
    .end local v6    # "type":I
    .restart local v18    # "tagName":Ljava/lang/String;
    .restart local v19    # "type":I
    iget-object v1, v7, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 886
    move/from16 v20, v8

    .end local v8    # "depth":I
    .restart local v20    # "depth":I
    move-object v8, v1

    move/from16 v21, v9

    move-object/from16 v9, p2

    move-object/from16 v22, v10

    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move v13, v2

    move-object v6, v14

    move-object v14, v0

    move-object v5, v15

    move-object/from16 v15, p1

    invoke-static/range {v8 .. v15}, Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;->parseProvider([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 888
    .local v1, "providerResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProvider;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_147

    .line 889
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedProvider;

    .line 890
    .local v2, "provider":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addProvider(Lcom/android/internal/pm/pkg/component/ParsedProvider;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 891
    move-object/from16 v16, v2

    .line 893
    .end local v2    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    :cond_147
    move-object v2, v1

    .line 894
    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v8, v5

    goto/16 :goto_1c6

    .line 874
    .end local v1    # "providerResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProvider;>;"
    .end local v2    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v18    # "tagName":Ljava/lang/String;
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v5    # "tagName":Ljava/lang/String;
    .restart local v6    # "type":I
    .restart local v8    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :pswitch_14b
    move-object/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    move-object v6, v14

    move-object v5, v15

    .end local v5    # "tagName":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v8    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v18    # "tagName":Ljava/lang/String;
    .restart local v19    # "type":I
    .restart local v20    # "depth":I
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    iget-object v8, v7, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v13, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move-object v14, v0

    move-object/from16 v15, p1

    invoke-static/range {v8 .. v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceUtils;->parseService([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 877
    .local v1, "serviceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedService;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_17b

    .line 878
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedService;

    .line 879
    .local v2, "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addService(Lcom/android/internal/pm/pkg/component/ParsedService;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 880
    move-object/from16 v16, v2

    .line 882
    .end local v2    # "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    :cond_17b
    move-object v2, v1

    .line 883
    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v8, v5

    goto :goto_1c6

    .line 854
    .end local v1    # "serviceResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedService;>;"
    .end local v2    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v18    # "tagName":Ljava/lang/String;
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v5    # "tagName":Ljava/lang/String;
    .restart local v6    # "type":I
    .restart local v8    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :pswitch_17e
    move-object/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    move-object v6, v14

    move-object v5, v15

    .end local v5    # "tagName":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v8    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v18    # "tagName":Ljava/lang/String;
    .restart local v19    # "type":I
    .restart local v20    # "depth":I
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    goto :goto_199

    .line 856
    .end local v18    # "tagName":Ljava/lang/String;
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v5    # "tagName":Ljava/lang/String;
    .restart local v6    # "type":I
    .restart local v8    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :pswitch_18b
    move-object/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    move-object v6, v14

    move-object v5, v15

    .end local v5    # "tagName":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v8    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v18    # "tagName":Ljava/lang/String;
    .restart local v19    # "type":I
    .restart local v20    # "depth":I
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    const/16 v17, 0x1

    .line 859
    :goto_199
    iget-object v8, v7, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    sget-boolean v13, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 860
    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move-object v14, v0

    move-object/from16 v15, p1

    invoke-static/range {v8 .. v15}, Lcom/android/internal/pm/pkg/component/ParsedActivityUtils;->parseActivityOrReceiver([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 862
    .local v1, "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_1c4

    .line 863
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 864
    .local v2, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    if-eqz v17, :cond_1be

    .line 865
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_1c1

    .line 867
    :cond_1be
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addReceiver(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 869
    :goto_1c1
    move-object v3, v2

    move-object/from16 v16, v3

    .line 871
    .end local v2    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_1c4
    move-object v2, v1

    .line 872
    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v8, v5

    .line 911
    .end local v1    # "activityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    :goto_1c6
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_1d1

    .line 912
    invoke-interface {v8, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 914
    .end local v2    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "mainComponent":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    .end local v17    # "isActivity":Z
    .end local v18    # "tagName":Ljava/lang/String;
    :cond_1d1
    move-object/from16 v14, p2

    move-object/from16 v11, p3

    move-object/from16 v13, p4

    move/from16 v12, p6

    move-object v15, v8

    move/from16 v8, v20

    move/from16 v9, v21

    move-object/from16 v10, v22

    goto/16 :goto_5c

    .line 839
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v6    # "type":I
    .restart local v8    # "depth":I
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :cond_1e2
    move/from16 v19, v6

    move/from16 v20, v8

    move-object/from16 v22, v10

    move-object v8, v15

    .line 916
    .end local v6    # "type":I
    .end local v8    # "depth":I
    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v19    # "type":I
    .restart local v20    # "depth":I
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    :goto_1e9
    invoke-interface/range {p1 .. p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 828
    .end local v0    # "defaultSplitName":Ljava/lang/String;
    .end local v19    # "type":I
    .end local v20    # "depth":I
    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .restart local v10    # "sa":Landroid/content/res/TypedArray;
    :catchall_1ee
    move-exception v0

    move-object/from16 v22, v10

    move-object v8, v15

    .end local v10    # "sa":Landroid/content/res/TypedArray;
    .restart local v22    # "sa":Landroid/content/res/TypedArray;
    :goto_1f2
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/TypedArray;->recycle()V

    .line 829
    throw v0

    :sswitch_data_1f6
    .sparse-switch
        -0x62b40cf1 -> :sswitch_ba
        -0x3adbfa0f -> :sswitch_b1
        -0x30341611 -> :sswitch_a7
        0x2f1ad612 -> :sswitch_9d
        0x7643c6b5 -> :sswitch_93
    .end sparse-switch

    :pswitch_data_20c
    .packed-switch 0x0
        :pswitch_18b
        :pswitch_17e
        :pswitch_14b
        :pswitch_115
        :pswitch_e7
    .end packed-switch
.end method

.method private blacklist parseSplitBaseAppChildTags(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 14
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p4, "res"    # Landroid/content/res/Resources;
    .param p5, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 926
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_b8

    :cond_7
    goto :goto_4e

    :sswitch_8
    const-string v0, "uses-package"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto :goto_4f

    :sswitch_12
    const-string v0, "uses-static-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_4f

    :sswitch_1c
    const-string v0, "property"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_4f

    :sswitch_26
    const-string v0, "meta-data"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_4f

    :sswitch_30
    const-string v0, "uses-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto :goto_4f

    :sswitch_3a
    const-string v0, "uses-sdk-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_4f

    :sswitch_44
    const-string v0, "uses-native-library"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_4f

    :goto_4e
    const/4 v0, -0x1

    :goto_4f
    packed-switch v0, :pswitch_data_d6

    .line 957
    const-string v0, "<application>"

    invoke-static {v0, p3, p5, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 955
    :pswitch_59
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 951
    :pswitch_5f
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesNativeLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 949
    :pswitch_64
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 947
    :pswitch_69
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesStaticLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 945
    :pswitch_6e
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseUsesSdkLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 938
    :pswitch_73
    const/4 v2, 0x0

    const-string v5, "<property>"

    move-object v1, p3

    move-object v3, p4

    move-object v4, p5

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMetaData(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Lcom/android/internal/pm/pkg/component/ParsedComponent;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 940
    .local v0, "propertyResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_8d

    .line 941
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$Property;

    invoke-interface {p3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addProperty(Landroid/content/pm/PackageManager$Property;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 943
    :cond_8d
    return-object v0

    .line 931
    .end local v0    # "propertyResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    :pswitch_8e
    const/4 v3, 0x0

    const-string v6, "<meta-data>"

    move-object v2, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p1

    invoke-static/range {v2 .. v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMetaData(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Lcom/android/internal/pm/pkg/component/ParsedComponent;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 933
    .local v0, "metaDataResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/PackageManager$Property;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_b6

    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_b6

    .line 934
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$Property;

    invoke-interface {p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMetaData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager$Property;->toBundle(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    invoke-interface {p3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMetaData(Landroid/os/Bundle;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 936
    :cond_b6
    return-object v0

    nop

    :sswitch_data_b8
    .sparse-switch
        -0x5fe67eda -> :sswitch_44
        -0x5aaa6a59 -> :sswitch_3a
        -0x50de9846 -> :sswitch_30
        -0x4284098e -> :sswitch_26
        -0x3b32222b -> :sswitch_1c
        0x88b87d -> :sswitch_12
        0x751e7745 -> :sswitch_8
    .end sparse-switch

    :pswitch_data_d6
    .packed-switch 0x0
        :pswitch_8e
        :pswitch_73
        :pswitch_6e
        :pswitch_69
        :pswitch_64
        :pswitch_5f
        :pswitch_59
    .end packed-switch
.end method

.method private static blacklist parseStaticLibrary(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 12
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2519
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestStaticLibrary:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2523
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v2

    .line 2525
    .local v2, "lname":Ljava/lang/String;
    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    .line 2527
    .local v3, "version":I
    const/4 v5, 0x2

    invoke-virtual {v0, v5, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    .line 2532
    .local v1, "versionMajor":I
    if-eqz v2, :cond_6e

    if-gez v3, :cond_1b

    goto :goto_6e

    .line 2535
    :cond_1b
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2d

    .line 2536
    const-string v4, "sharedUserId not allowed in static shared library"

    const/16 v5, -0x6b

    invoke-interface {p3, v5, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_93

    .line 2550
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2536
    return-object v4

    .line 2540
    :cond_2d
    :try_start_2d
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_52

    .line 2541
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Multiple static-shared libs for package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 2542
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2541
    invoke-interface {p3, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_4e
    .catchall {:try_start_2d .. :try_end_4e} :catchall_93

    .line 2550
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2541
    return-object v4

    .line 2545
    :cond_52
    :try_start_52
    invoke-virtual {v2}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setStaticSharedLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v5

    .line 2547
    invoke-static {v1, v3}, Landroid/content/pm/PackageInfo;->composeLongVersionCode(II)J

    move-result-wide v6

    .line 2546
    invoke-interface {v5, v6, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setStaticSharedLibraryVersion(J)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v5

    .line 2548
    invoke-interface {v5, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setStaticSharedLibrary(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v4

    .line 2545
    invoke-interface {p3, v4}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_6a
    .catchall {:try_start_52 .. :try_end_6a} :catchall_93

    .line 2550
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2545
    return-object v4

    .line 2533
    :cond_6e
    :goto_6e
    :try_start_6e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bad static-library declaration name: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " version: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_8f
    .catchall {:try_start_6e .. :try_end_8f} :catchall_93

    .line 2550
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2533
    return-object v4

    .line 2550
    .end local v1    # "versionMajor":I
    .end local v2    # "lname":Ljava/lang/String;
    .end local v3    # "version":I
    :catchall_93
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2551
    throw v1
.end method

.method private static blacklist parseSupportScreens(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 12
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 3013
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestSupportsScreens:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 3015
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x6

    const/4 v2, 0x0

    :try_start_8
    invoke-static {v2, v1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v1

    .line 3017
    .local v1, "requiresSmallestWidthDp":I
    const/4 v3, 0x7

    invoke-static {v2, v3, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v3

    .line 3019
    .local v3, "compatibleWidthLimitDp":I
    const/16 v4, 0x8

    invoke-static {v2, v4, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v4

    .line 3024
    .local v4, "largestWidthLimitDp":I
    nop

    .line 3026
    const/4 v5, 0x1

    invoke-static {v5, v5, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v6

    .line 3025
    invoke-interface {p1, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSmallScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v6

    .line 3028
    const/4 v7, 0x2

    invoke-static {v5, v7, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v7

    .line 3027
    invoke-interface {v6, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setNormalScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v6

    .line 3030
    const/4 v7, 0x3

    invoke-static {v5, v7, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v7

    .line 3029
    invoke-interface {v6, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLargeScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v6

    .line 3032
    const/4 v7, 0x5

    invoke-static {v5, v7, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v7

    .line 3031
    invoke-interface {v6, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setExtraLargeScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v6

    .line 3034
    const/4 v7, 0x4

    invoke-static {v5, v7, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v7

    .line 3033
    invoke-interface {v6, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setResizeable(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v6

    .line 3036
    invoke-static {v5, v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->anInt(IILandroid/content/res/TypedArray;)I

    move-result v2

    .line 3035
    invoke-interface {v6, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAnyDensity(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 3037
    invoke-interface {v2, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequiresSmallestWidthDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 3038
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCompatibleWidthLimitDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 3039
    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setLargestWidthLimitDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 3024
    invoke-interface {p0, v2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_5d
    .catchall {:try_start_8 .. :try_end_5d} :catchall_61

    .line 3041
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3024
    return-object v2

    .line 3041
    .end local v1    # "requiresSmallestWidthDp":I
    .end local v3    # "compatibleWidthLimitDp":I
    .end local v4    # "largestWidthLimitDp":I
    :catchall_61
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 3042
    throw v1
.end method

.method private static blacklist parseUsesConfiguration(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 10
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 1536
    new-instance v0, Landroid/content/pm/ConfigurationInfo;

    invoke-direct {v0}, Landroid/content/pm/ConfigurationInfo;-><init>()V

    .line 1537
    .local v0, "cPref":Landroid/content/pm/ConfigurationInfo;
    sget-object v1, Lcom/android/internal/R$styleable;->AndroidManifestUsesConfiguration:[I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 1539
    .local v1, "sa":Landroid/content/res/TypedArray;
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {v1, v2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v0, Landroid/content/pm/ConfigurationInfo;->reqTouchScreen:I

    .line 1542
    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    iput v4, v0, Landroid/content/pm/ConfigurationInfo;->reqKeyboardType:I

    .line 1545
    const/4 v4, 0x2

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 1548
    iget v5, v0, Landroid/content/pm/ConfigurationInfo;->reqInputFeatures:I

    or-int/2addr v3, v5

    iput v3, v0, Landroid/content/pm/ConfigurationInfo;->reqInputFeatures:I

    .line 1550
    :cond_25
    const/4 v3, 0x3

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v0, Landroid/content/pm/ConfigurationInfo;->reqNavigation:I

    .line 1553
    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 1556
    iget v2, v0, Landroid/content/pm/ConfigurationInfo;->reqInputFeatures:I

    or-int/2addr v2, v4

    iput v2, v0, Landroid/content/pm/ConfigurationInfo;->reqInputFeatures:I

    .line 1558
    :cond_38
    invoke-interface {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addConfigPreference(Landroid/content/pm/ConfigurationInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1559
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_3f
    .catchall {:try_start_c .. :try_end_3f} :catchall_43

    .line 1561
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1559
    return-object v2

    .line 1561
    :catchall_43
    move-exception v2

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1562
    throw v2
.end method

.method private static blacklist parseUsesFeature(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 7
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 1567
    invoke-static {p2, p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseFeatureInfo(Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/FeatureInfo;

    move-result-object v0

    .line 1568
    .local v0, "fi":Landroid/content/pm/FeatureInfo;
    invoke-interface {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addReqFeature(Landroid/content/pm/FeatureInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1570
    iget-object v1, v0, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    if-nez v1, :cond_17

    .line 1571
    new-instance v1, Landroid/content/pm/ConfigurationInfo;

    invoke-direct {v1}, Landroid/content/pm/ConfigurationInfo;-><init>()V

    .line 1572
    .local v1, "cPref":Landroid/content/pm/ConfigurationInfo;
    iget v2, v0, Landroid/content/pm/FeatureInfo;->reqGlEsVersion:I

    iput v2, v1, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    .line 1573
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addConfigPreference(Landroid/content/pm/ConfigurationInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1576
    .end local v1    # "cPref":Landroid/content/pm/ConfigurationInfo;
    :cond_17
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist parseUsesLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 8
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2698
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesLibrary:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2702
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v1

    .line 2703
    .local v1, "lname":Ljava/lang/String;
    const/4 v2, 0x1

    invoke-virtual {v0, v2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    .line 2705
    .local v2, "req":Z
    if-eqz v1, :cond_2e

    .line 2706
    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    .line 2707
    if-eqz v2, :cond_21

    .line 2709
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v3

    .line 2710
    invoke-interface {v3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_2e

    .line 2713
    :cond_21
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUsesLibraries()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    .line 2714
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2719
    :cond_2e
    :goto_2e
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_36

    .line 2721
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2719
    return-object v3

    .line 2721
    .end local v1    # "lname":Ljava/lang/String;
    .end local v2    # "req":Z
    :catchall_36
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2722
    throw v1
.end method

.method private static blacklist parseUsesNativeLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 8
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 2728
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesNativeLibrary:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2732
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v1

    .line 2734
    .local v1, "lname":Ljava/lang/String;
    const/4 v2, 0x1

    invoke-virtual {v0, v2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    .line 2737
    .local v2, "req":Z
    if-eqz v1, :cond_29

    .line 2738
    if-eqz v2, :cond_1c

    .line 2740
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v3

    .line 2741
    invoke-interface {v3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->removeUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_29

    .line 2744
    :cond_1c
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUsesNativeLibraries()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_29

    .line 2745
    invoke-interface {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2750
    :cond_29
    :goto_29
    invoke-interface {p0, p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_31

    .line 2752
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2750
    return-object v3

    .line 2752
    .end local v1    # "lname":Ljava/lang/String;
    .end local v2    # "req":Z
    :catchall_31
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2753
    throw v1
.end method

.method private blacklist parseUsesPermission(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 27
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "res"    # Landroid/content/res/Resources;
    .param p4, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1372
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesPermission:[I

    invoke-virtual {v4, v5, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v6

    .line 1376
    .local v6, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x0

    :try_start_11
    invoke-virtual {v6, v0}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v7

    .line 1379
    .local v7, "name":Ljava/lang/String;
    const/high16 v8, -0x80000000

    const/4 v9, 0x1

    invoke-direct {v1, v6, v9, v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMinOrMaxSdkVersion(Landroid/content/res/TypedArray;II)I

    move-result v8

    .line 1383
    .local v8, "minSdkVersion":I
    const/4 v10, 0x2

    const v11, 0x7fffffff

    invoke-direct {v1, v6, v10, v11}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMinOrMaxSdkVersion(Landroid/content/res/TypedArray;II)I

    move-result v10

    .line 1387
    .local v10, "maxSdkVersion":I
    new-instance v11, Landroid/util/ArraySet;

    invoke-direct {v11}, Landroid/util/ArraySet;-><init>()V

    .line 1388
    .local v11, "requiredFeatures":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v12, 0x3

    invoke-virtual {v6, v12, v0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v13

    .line 1391
    .local v13, "feature":Ljava/lang/String;
    if-eqz v13, :cond_33

    .line 1392
    invoke-virtual {v11, v13}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1395
    :cond_33
    new-instance v14, Landroid/util/ArraySet;

    invoke-direct {v14}, Landroid/util/ArraySet;-><init>()V

    .line 1396
    .local v14, "requiredNotFeatures":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v15, 0x4

    invoke-virtual {v6, v15, v0}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v13, v16

    .line 1400
    if-eqz v13, :cond_44

    .line 1401
    invoke-virtual {v14, v13}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1404
    :cond_44
    const/4 v15, 0x5

    invoke-virtual {v6, v15, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    .line 1408
    .local v15, "usesPermissionFlags":I
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v17

    move/from16 v18, v17

    .line 1410
    .local v18, "outerDepth":I
    :goto_4f
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move/from16 v19, v0

    .local v19, "type":I
    if-eq v0, v9, :cond_ed

    move/from16 v0, v19

    .end local v19    # "type":I
    .local v0, "type":I
    if-ne v0, v12, :cond_68

    .line 1412
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v9

    move/from16 v12, v18

    .end local v18    # "outerDepth":I
    .local v12, "outerDepth":I
    if-le v9, v12, :cond_64

    goto :goto_6a

    :cond_64
    move/from16 v18, v0

    goto/16 :goto_f1

    .line 1410
    .end local v12    # "outerDepth":I
    .restart local v18    # "outerDepth":I
    :cond_68
    move/from16 v12, v18

    .line 1413
    .end local v18    # "outerDepth":I
    .restart local v12    # "outerDepth":I
    :goto_6a
    const/4 v9, 0x3

    if-eq v0, v9, :cond_e4

    const/4 v9, 0x4

    if-ne v0, v9, :cond_76

    .line 1414
    move/from16 v18, v12

    const/4 v0, 0x0

    const/4 v9, 0x1

    const/4 v12, 0x3

    goto :goto_4f

    .line 1418
    :cond_76
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v18

    sparse-switch v18, :sswitch_data_21a

    move/from16 v18, v0

    .end local v0    # "type":I
    .local v18, "type":I
    goto :goto_9c

    .end local v18    # "type":I
    .restart local v0    # "type":I
    :sswitch_84
    move/from16 v18, v0

    .end local v0    # "type":I
    .restart local v18    # "type":I
    const-string v0, "required-feature"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    const/4 v0, 0x0

    goto :goto_9d

    .end local v18    # "type":I
    .restart local v0    # "type":I
    :sswitch_90
    move/from16 v18, v0

    .end local v0    # "type":I
    .restart local v18    # "type":I
    const-string v0, "required-not-feature"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    const/4 v0, 0x1

    goto :goto_9d

    :cond_9c
    :goto_9c
    const/4 v0, -0x1

    :goto_9d
    packed-switch v0, :pswitch_data_224

    .line 1434
    const-string v0, "<uses-permission>"

    goto :goto_cb

    .line 1427
    :pswitch_a3
    invoke-direct {v1, v2, v4, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseRequiredNotFeature(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1428
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v9

    if-eqz v9, :cond_cf

    .line 1429
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v14, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_cf

    .line 1420
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :pswitch_b7
    invoke-direct {v1, v2, v4, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseRequiredFeature(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/util/AttributeSet;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1421
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v9

    if-eqz v9, :cond_cf

    .line 1422
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v11, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_cf

    .line 1434
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :goto_cb
    invoke-static {v0, v3, v5, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1438
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_cf
    :goto_cf
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v9

    if-eqz v9, :cond_dd

    .line 1439
    invoke-interface {v2, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v9
    :try_end_d9
    .catchall {:try_start_11 .. :try_end_d9} :catchall_214

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1439
    return-object v9

    .line 1441
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    :cond_dd
    move/from16 v18, v12

    const/4 v0, 0x0

    const/4 v9, 0x1

    const/4 v12, 0x3

    goto/16 :goto_4f

    .line 1413
    .end local v18    # "type":I
    .local v0, "type":I
    :cond_e4
    move/from16 v18, v0

    .end local v0    # "type":I
    .restart local v18    # "type":I
    move/from16 v18, v12

    const/4 v0, 0x0

    const/4 v9, 0x1

    const/4 v12, 0x3

    goto/16 :goto_4f

    .line 1410
    .end local v12    # "outerDepth":I
    .local v18, "outerDepth":I
    .restart local v19    # "type":I
    :cond_ed
    move/from16 v12, v18

    move/from16 v18, v19

    .line 1444
    .end local v19    # "type":I
    .restart local v12    # "outerDepth":I
    .local v18, "type":I
    :goto_f1
    :try_start_f1
    invoke-interface/range {p1 .. p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_f5
    .catchall {:try_start_f1 .. :try_end_f5} :catchall_214

    .line 1446
    .local v0, "success":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    if-nez v7, :cond_fc

    .line 1447
    nop

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1447
    return-object v0

    .line 1450
    :cond_fc
    :try_start_fc
    sget v9, Landroid/os/Build$VERSION;->RESOURCES_SDK_INT:I

    if-lt v9, v8, :cond_20d

    sget v9, Landroid/os/Build$VERSION;->RESOURCES_SDK_INT:I

    if-le v9, v10, :cond_108

    move/from16 v20, v8

    goto/16 :goto_20f

    .line 1455
    :cond_108
    iget-object v9, v1, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    if-eqz v9, :cond_150

    .line 1458
    invoke-virtual {v11}, Landroid/util/ArraySet;->size()I

    move-result v9

    const/16 v16, 0x1

    add-int/lit8 v9, v9, -0x1

    .local v9, "i":I
    :goto_114
    if-ltz v9, :cond_132

    .line 1459
    iget-object v4, v1, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    invoke-virtual {v11, v9}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->hasFeature(Ljava/lang/String;)Z

    move-result v4
    :try_end_124
    .catchall {:try_start_fc .. :try_end_124} :catchall_214

    if-nez v4, :cond_12b

    .line 1460
    nop

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1460
    return-object v0

    .line 1458
    :cond_12b
    add-int/lit8 v9, v9, -0x1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    goto :goto_114

    .line 1466
    .end local v9    # "i":I
    :cond_132
    :try_start_132
    invoke-virtual {v14}, Landroid/util/ArraySet;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    .local v4, "i":I
    :goto_138
    if-ltz v4, :cond_150

    .line 1467
    iget-object v5, v1, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    invoke-virtual {v14, v4}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v5, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->hasFeature(Ljava/lang/String;)Z

    move-result v5
    :try_end_146
    .catchall {:try_start_132 .. :try_end_146} :catchall_214

    if-eqz v5, :cond_14d

    .line 1468
    nop

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1468
    return-object v0

    .line 1466
    :cond_14d
    add-int/lit8 v4, v4, -0x1

    goto :goto_138

    .line 1475
    .end local v4    # "i":I
    :cond_150
    const/4 v4, 0x0

    .line 1476
    .local v4, "found":Z
    :try_start_151
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUsesPermissions()Ljava/util/List;

    move-result-object v5

    .line 1477
    .local v5, "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    .line 1478
    .local v9, "size":I
    const/16 v16, 0x0

    move/from16 v1, v16

    .local v1, "i":I
    :goto_15d
    if-ge v1, v9, :cond_1f6

    .line 1479
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;

    .line 1480
    .local v16, "usesPermission":Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;
    move/from16 v17, v4

    .end local v4    # "found":Z
    .local v17, "found":Z
    invoke-interface/range {v16 .. v16}, Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e8

    .line 1481
    invoke-interface/range {v16 .. v16}, Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;->getUsesPermissionFlags()I

    move-result v4
    :try_end_175
    .catchall {:try_start_151 .. :try_end_175} :catchall_214

    move-object/from16 v19, v5

    .end local v5    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .local v19, "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    const-string v5, " at: "

    move/from16 v20, v8

    .end local v8    # "minSdkVersion":I
    .local v20, "minSdkVersion":I
    const-string v8, " in package: "

    if-eq v4, v15, :cond_1b4

    .line 1482
    :try_start_17f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v9

    .end local v9    # "size":I
    .local v21, "size":I
    const-string v9, "Conflicting uses-permissions flags: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1483
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1484
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1482
    invoke-interface {v2, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_1b0
    .catchall {:try_start_17f .. :try_end_1b0} :catchall_214

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1482
    return-object v4

    .line 1486
    .end local v21    # "size":I
    .restart local v9    # "size":I
    :cond_1b4
    move/from16 v21, v9

    .end local v9    # "size":I
    .restart local v21    # "size":I
    :try_start_1b6
    const-string v4, "PackageParsing"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring duplicate uses-permissions/uses-permissions-sdk-m: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1487
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1488
    invoke-interface/range {p4 .. p4}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1486
    invoke-static {v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1490
    const/4 v4, 0x1

    .line 1491
    .end local v17    # "found":Z
    .restart local v4    # "found":Z
    goto :goto_1fe

    .line 1480
    .end local v4    # "found":Z
    .end local v19    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .end local v20    # "minSdkVersion":I
    .end local v21    # "size":I
    .restart local v5    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .restart local v8    # "minSdkVersion":I
    .restart local v9    # "size":I
    .restart local v17    # "found":Z
    :cond_1e8
    move-object/from16 v19, v5

    move/from16 v20, v8

    move/from16 v21, v9

    .line 1478
    .end local v5    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .end local v8    # "minSdkVersion":I
    .end local v9    # "size":I
    .end local v16    # "usesPermission":Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;
    .restart local v19    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .restart local v20    # "minSdkVersion":I
    .restart local v21    # "size":I
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, p1

    move/from16 v4, v17

    goto/16 :goto_15d

    .end local v17    # "found":Z
    .end local v19    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .end local v20    # "minSdkVersion":I
    .end local v21    # "size":I
    .restart local v4    # "found":Z
    .restart local v5    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .restart local v8    # "minSdkVersion":I
    .restart local v9    # "size":I
    :cond_1f6
    move/from16 v17, v4

    move-object/from16 v19, v5

    move/from16 v20, v8

    move/from16 v21, v9

    .line 1495
    .end local v1    # "i":I
    .end local v5    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .end local v8    # "minSdkVersion":I
    .end local v9    # "size":I
    .restart local v19    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .restart local v20    # "minSdkVersion":I
    .restart local v21    # "size":I
    :goto_1fe
    if-nez v4, :cond_208

    .line 1496
    new-instance v1, Lcom/android/internal/pm/pkg/component/ParsedUsesPermissionImpl;

    invoke-direct {v1, v7, v15}, Lcom/android/internal/pm/pkg/component/ParsedUsesPermissionImpl;-><init>(Ljava/lang/String;I)V

    invoke-interface {v3, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesPermission(Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_208
    .catchall {:try_start_1b6 .. :try_end_208} :catchall_214

    .line 1498
    :cond_208
    nop

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1498
    return-object v0

    .line 1450
    .end local v4    # "found":Z
    .end local v19    # "usesPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;>;"
    .end local v20    # "minSdkVersion":I
    .end local v21    # "size":I
    .restart local v8    # "minSdkVersion":I
    :cond_20d
    move/from16 v20, v8

    .line 1452
    .end local v8    # "minSdkVersion":I
    .restart local v20    # "minSdkVersion":I
    :goto_20f
    nop

    .line 1500
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1452
    return-object v0

    .line 1500
    .end local v0    # "success":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    .end local v7    # "name":Ljava/lang/String;
    .end local v10    # "maxSdkVersion":I
    .end local v11    # "requiredFeatures":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v12    # "outerDepth":I
    .end local v13    # "feature":Ljava/lang/String;
    .end local v14    # "requiredNotFeatures":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v15    # "usesPermissionFlags":I
    .end local v18    # "type":I
    .end local v20    # "minSdkVersion":I
    :catchall_214
    move-exception v0

    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    .line 1501
    throw v0

    nop

    :sswitch_data_21a
    .sparse-switch
        0x341a4cce -> :sswitch_90
        0x64ee7ac8 -> :sswitch_84
    .end sparse-switch

    :pswitch_data_224
    .packed-switch 0x0
        :pswitch_b7
        :pswitch_a3
    .end packed-switch
.end method

.method private static blacklist parseUsesSdk(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 30
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1644
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    sget v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_VERSION:I

    if-lez v0, :cond_190

    .line 1645
    move/from16 v5, p4

    and-int/lit16 v0, v5, 0x200

    const/4 v6, 0x0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    move v0, v6

    :goto_16
    move v8, v0

    .line 1646
    .local v8, "isApkInApex":Z
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesSdk:[I

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    .line 1648
    .local v9, "sa":Landroid/content/res/TypedArray;
    const/4 v0, 0x1

    .line 1649
    .local v0, "minVers":I
    const/4 v10, 0x0

    .line 1650
    .local v10, "minCode":Ljava/lang/String;
    const/4 v11, 0x0

    .line 1651
    .local v11, "minAssigned":Z
    const/4 v12, 0x0

    .line 1652
    .local v12, "targetVers":I
    const/4 v13, 0x0

    .line 1653
    .local v13, "targetCode":Ljava/lang/String;
    const v14, 0x7fffffff

    .line 1655
    .local v14, "maxVers":I
    :try_start_25
    invoke-virtual {v9, v6}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v6

    .line 1656
    .local v6, "val":Landroid/util/TypedValue;
    const/4 v15, 0x3

    if-eqz v6, :cond_49

    .line 1657
    iget v7, v6, Landroid/util/TypedValue;->type:I

    if-ne v7, v15, :cond_45

    iget-object v7, v6, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    if-eqz v7, :cond_45

    .line 1658
    iget-object v7, v6, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v10, v7

    .line 1659
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const/16 v16, 0x1

    xor-int/lit8 v7, v7, 0x1

    move v11, v7

    goto :goto_49

    .line 1662
    :cond_45
    iget v7, v6, Landroid/util/TypedValue;->data:I

    move v0, v7

    .line 1663
    const/4 v11, 0x1

    .line 1667
    :cond_49
    :goto_49
    const/4 v7, 0x1

    invoke-virtual {v9, v7}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v17

    move-object/from16 v6, v17

    .line 1668
    if-eqz v6, :cond_69

    .line 1669
    iget v7, v6, Landroid/util/TypedValue;->type:I

    if-ne v7, v15, :cond_65

    iget-object v7, v6, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    if-eqz v7, :cond_65

    .line 1670
    iget-object v7, v6, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v13, v7

    .line 1671
    if-nez v11, :cond_6b

    .line 1672
    move-object v10, v13

    goto :goto_6b

    .line 1676
    :cond_65
    iget v7, v6, Landroid/util/TypedValue;->data:I

    move v12, v7

    goto :goto_6b

    .line 1679
    :cond_69
    move v12, v0

    .line 1680
    move-object v13, v10

    .line 1683
    :cond_6b
    :goto_6b
    if-eqz v8, :cond_78

    .line 1684
    const/4 v7, 0x2

    invoke-virtual {v9, v7}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v7

    move-object v6, v7

    .line 1685
    if-eqz v6, :cond_78

    .line 1687
    iget v7, v6, Landroid/util/TypedValue;->data:I

    move v14, v7

    .line 1691
    :cond_78
    sget-object v7, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_CODENAMES:[Ljava/lang/String;

    .line 1692
    invoke-static {v12, v13, v7, v1, v8}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->computeTargetSdkVersion(ILjava/lang/String;[Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v7

    .line 1694
    .local v7, "targetSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    invoke-interface {v7}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v17

    if-eqz v17, :cond_8c

    .line 1695
    invoke-interface {v1, v7}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v15
    :try_end_88
    .catchall {:try_start_25 .. :try_end_88} :catchall_18b

    .line 1752
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1695
    return-object v15

    .line 1698
    :cond_8c
    :try_start_8c
    invoke-interface {v7}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v18, v17

    .line 1700
    .local v18, "targetSdkVersion":I
    nop

    .line 1701
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    move/from16 v5, v18

    .end local v18    # "targetSdkVersion":I
    .local v5, "targetSdkVersion":I
    invoke-interface {v1, v15, v5}, Landroid/content/pm/parsing/result/ParseInput;->enableDeferredError(Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v15

    .line 1702
    .local v15, "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    invoke-interface {v15}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v18

    if-eqz v18, :cond_b1

    .line 1703
    invoke-interface {v1, v15}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v16
    :try_end_ad
    .catchall {:try_start_8c .. :try_end_ad} :catchall_18b

    .line 1752
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1703
    return-object v16

    .line 1706
    :cond_b1
    move-object/from16 v18, v6

    .end local v6    # "val":Landroid/util/TypedValue;
    .local v18, "val":Landroid/util/TypedValue;
    :try_start_b3
    sget v6, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_VERSION:I

    move-object/from16 v19, v7

    .end local v7    # "targetSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    .local v19, "targetSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    sget-object v7, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_CODENAMES:[Ljava/lang/String;

    .line 1707
    invoke-static {v0, v10, v6, v7, v1}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->computeMinSdkVersion(ILjava/lang/String;I[Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6

    .line 1708
    .local v6, "minSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    invoke-interface {v6}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v7

    if-eqz v7, :cond_cb

    .line 1709
    invoke-interface {v1, v6}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v7
    :try_end_c7
    .catchall {:try_start_b3 .. :try_end_c7} :catchall_18b

    .line 1752
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1709
    return-object v7

    .line 1712
    :cond_cb
    :try_start_cb
    invoke-interface {v6}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1714
    .local v7, "minSdkVersion":I
    move/from16 v20, v0

    .end local v0    # "minVers":I
    .local v20, "minVers":I
    invoke-interface {v2, v7}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMinSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 1715
    invoke-interface {v0, v5}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTargetSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1716
    if-eqz v8, :cond_107

    .line 1717
    sget v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->SDK_VERSION:I

    .line 1718
    invoke-static {v14, v0, v1}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->computeMaxSdkVersion(IILandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 1719
    .local v0, "maxSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v21

    if-eqz v21, :cond_f4

    .line 1720
    invoke-interface {v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v16
    :try_end_f0
    .catchall {:try_start_cb .. :try_end_f0} :catchall_18b

    .line 1752
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1720
    return-object v16

    .line 1722
    :cond_f4
    :try_start_f4
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Integer;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Integer;->intValue()I

    move-result v21

    move/from16 v22, v21

    .line 1723
    .local v22, "maxSdkVersion":I
    move-object/from16 v21, v0

    move/from16 v0, v22

    .end local v22    # "maxSdkVersion":I
    .local v0, "maxSdkVersion":I
    .local v21, "maxSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    invoke-interface {v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMaxSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 1727
    .end local v0    # "maxSdkVersion":I
    .end local v21    # "maxSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    :cond_107
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    .line 1728
    .local v0, "innerDepth":I
    const/16 v21, 0x0

    .line 1729
    .local v21, "minExtensionVersions":Landroid/util/SparseIntArray;
    :goto_10d
    move/from16 v22, v5

    .end local v5    # "targetSdkVersion":I
    .local v22, "targetSdkVersion":I
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v5

    move/from16 v23, v5

    move-object/from16 v24, v6

    const/4 v6, 0x1

    .end local v6    # "minSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    .local v23, "type":I
    .local v24, "minSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    if-eq v5, v6, :cond_17b

    move/from16 v5, v23

    const/4 v6, 0x3

    .end local v23    # "type":I
    .local v5, "type":I
    if-ne v5, v6, :cond_129

    .line 1730
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    if-le v6, v0, :cond_126

    goto :goto_129

    :cond_126
    move/from16 v23, v0

    goto :goto_17f

    .line 1731
    :cond_129
    :goto_129
    const/4 v6, 0x3

    if-eq v5, v6, :cond_172

    const/4 v6, 0x4

    if-ne v5, v6, :cond_132

    .line 1732
    move/from16 v23, v0

    goto :goto_174

    .line 1736
    :cond_132
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v6

    move/from16 v23, v0

    .end local v0    # "innerDepth":I
    .local v23, "innerDepth":I
    const-string v0, "extension-sdk"

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_156

    .line 1737
    if-nez v21, :cond_14a

    .line 1738
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    move-object/from16 v21, v0

    goto :goto_14c

    .line 1737
    :cond_14a
    move-object/from16 v0, v21

    .line 1740
    .end local v21    # "minExtensionVersions":Landroid/util/SparseIntArray;
    .local v0, "minExtensionVersions":Landroid/util/SparseIntArray;
    :goto_14c
    invoke-static {v1, v3, v4, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseExtensionSdk(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/util/SparseIntArray;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6

    .line 1741
    .local v6, "result":Landroid/content/pm/parsing/result/ParseResult;
    invoke-static/range {p3 .. p3}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    move-object/from16 v21, v0

    goto :goto_15d

    .line 1743
    .end local v0    # "minExtensionVersions":Landroid/util/SparseIntArray;
    .end local v6    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .restart local v21    # "minExtensionVersions":Landroid/util/SparseIntArray;
    :cond_156
    const-string v0, "<uses-sdk>"

    invoke-static {v0, v2, v4, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object v6, v0

    .line 1746
    .restart local v6    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :goto_15d
    invoke-interface {v6}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_16b

    .line 1747
    invoke-interface {v1, v6}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0
    :try_end_167
    .catchall {:try_start_f4 .. :try_end_167} :catchall_18b

    .line 1752
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1747
    return-object v0

    .line 1749
    .end local v6    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_16b
    move/from16 v5, v22

    move/from16 v0, v23

    move-object/from16 v6, v24

    goto :goto_10d

    .line 1731
    .end local v23    # "innerDepth":I
    .local v0, "innerDepth":I
    :cond_172
    move/from16 v23, v0

    .line 1729
    .end local v0    # "innerDepth":I
    .end local v5    # "type":I
    .restart local v23    # "innerDepth":I
    :goto_174
    move/from16 v5, v22

    move/from16 v0, v23

    move-object/from16 v6, v24

    goto :goto_10d

    .restart local v0    # "innerDepth":I
    .local v23, "type":I
    :cond_17b
    move/from16 v5, v23

    move/from16 v23, v0

    .line 1750
    .end local v0    # "innerDepth":I
    .restart local v5    # "type":I
    .local v23, "innerDepth":I
    :goto_17f
    :try_start_17f
    invoke-static/range {v21 .. v21}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->exactSizedCopyOfSparseArray(Landroid/util/SparseIntArray;)Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMinExtensionVersions(Landroid/util/SparseIntArray;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_186
    .catchall {:try_start_17f .. :try_end_186} :catchall_18b

    .line 1752
    nop

    .end local v5    # "type":I
    .end local v7    # "minSdkVersion":I
    .end local v10    # "minCode":Ljava/lang/String;
    .end local v11    # "minAssigned":Z
    .end local v12    # "targetVers":I
    .end local v13    # "targetCode":Ljava/lang/String;
    .end local v14    # "maxVers":I
    .end local v15    # "deferResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<*>;"
    .end local v18    # "val":Landroid/util/TypedValue;
    .end local v19    # "targetSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    .end local v20    # "minVers":I
    .end local v21    # "minExtensionVersions":Landroid/util/SparseIntArray;
    .end local v22    # "targetSdkVersion":I
    .end local v23    # "innerDepth":I
    .end local v24    # "minSdkVersionResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/Integer;>;"
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1753
    goto :goto_190

    .line 1752
    :catchall_18b
    move-exception v0

    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 1753
    throw v0

    .line 1755
    .end local v8    # "isApkInApex":Z
    .end local v9    # "sa":Landroid/content/res/TypedArray;
    :cond_190
    :goto_190
    invoke-interface/range {p0 .. p1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist parseUsesSdkLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 21
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2580
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, ""

    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesSdkLibrary:[I

    invoke-virtual {v2, v3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    .line 2583
    .local v5, "sa":Landroid/content/res/TypedArray;
    const/4 v6, 0x0

    :try_start_f
    invoke-virtual {v5, v6}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v0

    .line 2585
    .local v0, "lname":Ljava/lang/String;
    const/4 v7, 0x2

    const/4 v8, -0x1

    invoke-virtual {v5, v7, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    .line 2587
    .local v7, "versionMajor":I
    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v9

    .line 2589
    .local v9, "certSha256Digest":Ljava/lang/String;
    nop

    .line 2590
    const/4 v10, 0x3

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v16

    .line 2594
    .local v16, "optional":Z
    if-eqz v0, :cond_a7

    if-ltz v7, :cond_a7

    if-nez v9, :cond_2c

    goto/16 :goto_a7

    .line 2600
    :cond_2c
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUsesSdkLibraries()Ljava/util/List;

    move-result-object v10

    .line 2601
    .local v10, "usesSdkLibraries":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v10, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_51

    .line 2602
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Depending on multiple versions of SDK library "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_4d
    .catchall {:try_start_f .. :try_end_4d} :catchall_d6

    .line 2637
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 2602
    return-object v4

    .line 2606
    :cond_51
    :try_start_51
    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v12

    .line 2609
    .end local v0    # "lname":Ljava/lang/String;
    .local v12, "lname":Ljava/lang/String;
    const-string v0, ":"

    invoke-virtual {v9, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 2611
    .end local v9    # "certSha256Digest":Ljava/lang/String;
    .local v0, "certSha256Digest":Ljava/lang/String;
    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_74

    .line 2613
    const-string v9, "debug.pm.uses_sdk_library_default_cert_digest"

    invoke-static {v9, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_6b
    .catchall {:try_start_51 .. :try_end_6b} :catchall_d6

    .line 2617
    .end local v0    # "certSha256Digest":Ljava/lang/String;
    .restart local v9    # "certSha256Digest":Ljava/lang/String;
    :try_start_6b
    invoke-static {v9, v6}, Llibcore/util/HexEncoding;->decode(Ljava/lang/String;Z)[B
    :try_end_6e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6b .. :try_end_6e} :catch_70
    .catchall {:try_start_6b .. :try_end_6e} :catchall_d6

    .line 2620
    move-object v0, v9

    goto :goto_74

    .line 2618
    :catch_70
    move-exception v0

    move-object v11, v0

    move-object v0, v11

    .line 2619
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    move-object v0, v4

    .line 2623
    .end local v9    # "certSha256Digest":Ljava/lang/String;
    .local v0, "certSha256Digest":Ljava/lang/String;
    :cond_74
    :goto_74
    :try_start_74
    invoke-static {v1, v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseAdditionalCertificates(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4

    .line 2624
    .local v4, "certResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<[Ljava/lang/String;>;"
    invoke-interface {v4}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v9

    if-eqz v9, :cond_86

    .line 2625
    invoke-interface {v1, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6
    :try_end_82
    .catchall {:try_start_74 .. :try_end_82} :catchall_d6

    .line 2637
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 2625
    return-object v6

    .line 2627
    :cond_86
    :try_start_86
    invoke-interface {v4}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    .line 2629
    .local v9, "additionalCertSha256Digests":[Ljava/lang/String;
    array-length v11, v9

    add-int/2addr v11, v8

    new-array v11, v11, [Ljava/lang/String;

    move-object v15, v11

    .line 2630
    .local v15, "certSha256Digests":[Ljava/lang/String;
    aput-object v0, v15, v6

    .line 2631
    array-length v11, v9

    invoke-static {v9, v6, v15, v8, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2634
    int-to-long v13, v7

    .line 2635
    move-object/from16 v11, p1

    move-object v6, v15

    .end local v15    # "certSha256Digests":[Ljava/lang/String;
    .local v6, "certSha256Digests":[Ljava/lang/String;
    invoke-interface/range {v11 .. v16}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesSdkLibrary(Ljava/lang/String;J[Ljava/lang/String;Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v8

    .line 2634
    invoke-interface {v1, v8}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v8
    :try_end_a3
    .catchall {:try_start_86 .. :try_end_a3} :catchall_d6

    .line 2637
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 2634
    return-object v8

    .line 2595
    .end local v4    # "certResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<[Ljava/lang/String;>;"
    .end local v6    # "certSha256Digests":[Ljava/lang/String;
    .end local v10    # "usesSdkLibraries":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "lname":Ljava/lang/String;
    .local v0, "lname":Ljava/lang/String;
    .local v9, "certSha256Digest":Ljava/lang/String;
    :cond_a7
    :goto_a7
    :try_start_a7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bad uses-sdk-library declaration name: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " version: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " certDigest"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_d2
    .catchall {:try_start_a7 .. :try_end_d2} :catchall_d6

    .line 2637
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 2595
    return-object v4

    .line 2637
    .end local v0    # "lname":Ljava/lang/String;
    .end local v7    # "versionMajor":I
    .end local v9    # "certSha256Digest":Ljava/lang/String;
    .end local v16    # "optional":Z
    :catchall_d6
    move-exception v0

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 2638
    throw v0
.end method

.method private static blacklist parseUsesStaticLibrary(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 15
    .param p0, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2645
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestUsesStaticLibrary:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2648
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v2

    .line 2650
    .local v2, "lname":Ljava/lang/String;
    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    .line 2652
    .local v3, "version":I
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Landroid/content/res/TypedArray;->getNonResourceString(I)Ljava/lang/String;

    move-result-object v5

    .line 2657
    .local v5, "certSha256Digest":Ljava/lang/String;
    if-eqz v2, :cond_8e

    if-ltz v3, :cond_8e

    if-nez v5, :cond_1d

    goto :goto_8e

    .line 2663
    :cond_1d
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getUsesStaticLibraries()Ljava/util/List;

    move-result-object v6

    .line 2664
    .local v6, "usesStaticLibraries":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_42

    .line 2665
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Depending on multiple versions of static library "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_3e
    .catchall {:try_start_7 .. :try_end_3e} :catchall_bd

    .line 2691
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2665
    return-object v1

    .line 2669
    :cond_42
    :try_start_42
    invoke-virtual {v2}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v7

    move-object v2, v7

    .line 2672
    const-string v7, ":"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    move-object v5, v7

    .line 2675
    sget-object v7, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    .line 2676
    .local v7, "additionalCertSha256Digests":[Ljava/lang/String;
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v8

    const/16 v9, 0x1b

    if-lt v8, v9, :cond_77

    .line 2677
    invoke-static {p0, p2, p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseAdditionalCertificates(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v8

    .line 2678
    .local v8, "certResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<[Ljava/lang/String;>;"
    invoke-interface {v8}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v9

    if-eqz v9, :cond_70

    .line 2679
    invoke-interface {p0, v8}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_6c
    .catchall {:try_start_42 .. :try_end_6c} :catchall_bd

    .line 2691
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2679
    return-object v1

    .line 2681
    :cond_70
    :try_start_70
    invoke-interface {v8}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    move-object v7, v9

    .line 2684
    .end local v8    # "certResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<[Ljava/lang/String;>;"
    :cond_77
    array-length v8, v7

    add-int/2addr v8, v4

    new-array v8, v8, [Ljava/lang/String;

    .line 2685
    .local v8, "certSha256Digests":[Ljava/lang/String;
    aput-object v5, v8, v1

    .line 2686
    array-length v9, v7

    invoke-static {v7, v1, v8, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2689
    int-to-long v9, v3

    invoke-interface {p1, v2, v9, v10, v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->addUsesStaticLibrary(Ljava/lang/String;J[Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_8a
    .catchall {:try_start_70 .. :try_end_8a} :catchall_bd

    .line 2691
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2689
    return-object v1

    .line 2658
    .end local v6    # "usesStaticLibraries":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "additionalCertSha256Digests":[Ljava/lang/String;
    .end local v8    # "certSha256Digests":[Ljava/lang/String;
    :cond_8e
    :goto_8e
    :try_start_8e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bad uses-static-library declaration name: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " version: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " certDigest"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_b9
    .catchall {:try_start_8e .. :try_end_b9} :catchall_bd

    .line 2691
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2658
    return-object v1

    .line 2691
    .end local v2    # "lname":Ljava/lang/String;
    .end local v3    # "version":I
    .end local v5    # "certSha256Digest":Ljava/lang/String;
    :catchall_bd
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2692
    throw v1
.end method

.method public static blacklist readConfigUseRoundIcon(Landroid/content/res/Resources;)V
    .registers 16
    .param p0, "r"    # Landroid/content/res/Resources;

    .line 3318
    const v0, 0x1110273

    if-eqz p0, :cond_c

    .line 3319
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 3320
    return-void

    .line 3325
    :cond_c
    :try_start_c
    invoke-static {}, Landroid/app/ActivityThread;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    const-string v2, "android"

    .line 3327
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v3

    .line 3325
    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5, v3}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v1
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1c} :catch_44

    .line 3330
    .local v1, "androidAppInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 3331
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    .line 3334
    .local v2, "systemResources":Landroid/content/res/Resources;
    invoke-static {}, Landroid/app/ResourcesManager;->getInstance()Landroid/app/ResourcesManager;

    move-result-object v3

    iget-object v7, v1, Landroid/content/pm/ApplicationInfo;->resourceDirs:[Ljava/lang/String;

    iget-object v8, v1, Landroid/content/pm/ApplicationInfo;->overlayPaths:[Ljava/lang/String;

    iget-object v9, v1, Landroid/content/pm/ApplicationInfo;->sharedLibraryFiles:[Ljava/lang/String;

    .line 3343
    invoke-virtual {v2}, Landroid/content/res/Resources;->getCompatibilityInfo()Landroid/content/res/CompatibilityInfo;

    move-result-object v12

    .line 3344
    invoke-virtual {v2}, Landroid/content/res/Resources;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v13

    .line 3334
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v3 .. v14}, Landroid/app/ResourcesManager;->getResources(Landroid/os/IBinder;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Integer;Landroid/content/res/Configuration;Landroid/content/res/CompatibilityInfo;Ljava/lang/ClassLoader;Ljava/util/List;)Landroid/content/res/Resources;

    move-result-object v3

    .line 3347
    .local v3, "overlayableRes":Landroid/content/res/Resources;
    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    .line 3348
    return-void

    .line 3328
    .end local v1    # "androidAppInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "systemResources":Landroid/content/res/Resources;
    .end local v3    # "overlayableRes":Landroid/content/res/Resources;
    :catch_44
    move-exception v0

    .line 3329
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static blacklist readKeySetMapping(Landroid/os/Parcel;)Landroid/util/ArrayMap;
    .registers 12
    .param p0, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/security/PublicKey;",
            ">;>;"
        }
    .end annotation

    .line 3443
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3444
    .local v0, "N":I
    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_9

    .line 3445
    return-object v1

    .line 3448
    :cond_9
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 3449
    .local v3, "keySetMapping":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/security/PublicKey;>;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_f
    if-ge v4, v0, :cond_41

    .line 3450
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 3451
    .local v5, "key":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 3452
    .local v6, "M":I
    if-ne v6, v2, :cond_1f

    .line 3453
    invoke-virtual {v3, v5, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3454
    goto :goto_3e

    .line 3457
    :cond_1f
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7, v6}, Landroid/util/ArraySet;-><init>(I)V

    .line 3458
    .local v7, "keys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/security/PublicKey;>;"
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_25
    if-ge v8, v6, :cond_3b

    .line 3459
    const-class v9, Ljava/security/PublicKey;

    invoke-virtual {v9}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    const-class v10, Ljava/security/PublicKey;

    invoke-virtual {p0, v9, v10}, Landroid/os/Parcel;->readSerializable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/security/PublicKey;

    .line 3460
    .local v9, "pk":Ljava/security/PublicKey;
    invoke-virtual {v7, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3458
    .end local v9    # "pk":Ljava/security/PublicKey;
    add-int/lit8 v8, v8, 0x1

    goto :goto_25

    .line 3463
    .end local v8    # "j":I
    :cond_3b
    invoke-virtual {v3, v5, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3449
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "M":I
    .end local v7    # "keys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/security/PublicKey;>;"
    :goto_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 3466
    .end local v4    # "i":I
    :cond_41
    return-object v3
.end method

.method private static blacklist resId(ILandroid/content/res/TypedArray;)I
    .registers 3
    .param p0, "attribute"    # I
    .param p1, "sa"    # Landroid/content/res/TypedArray;

    .line 3392
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    return v0
.end method

.method public static blacklist setCompatibilityModeEnabled(Z)V
    .registers 1
    .param p0, "compatibilityModeEnabled"    # Z

    .line 3311
    sput-boolean p0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sCompatibilityModeEnabled:Z

    .line 3312
    return-void
.end method

.method private static blacklist setMaxAspectRatio(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 10
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2884
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-ge v0, v1, :cond_d

    const v0, 0x3fee147b    # 1.86f

    goto :goto_e

    :cond_d
    move v0, v2

    .line 2886
    .local v0, "maxAspectRatio":F
    :goto_e
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMaxAspectRatio()F

    move-result v1

    .line 2887
    .local v1, "packageMaxAspectRatio":F
    cmpl-float v2, v1, v2

    const-string v3, "android.max_aspect"

    if-eqz v2, :cond_1a

    .line 2889
    move v0, v1

    goto :goto_2a

    .line 2891
    :cond_1a
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMetaData()Landroid/os/Bundle;

    move-result-object v2

    .line 2892
    .local v2, "appMetaData":Landroid/os/Bundle;
    if-eqz v2, :cond_2a

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2a

    .line 2893
    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 2897
    .end local v2    # "appMetaData":Landroid/os/Bundle;
    :cond_2a
    :goto_2a
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getActivities()Ljava/util/List;

    move-result-object v2

    .line 2898
    .local v2, "activities":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .line 2899
    .local v4, "activitiesSize":I
    const/4 v5, 0x0

    .local v5, "index":I
    :goto_33
    if-ge v5, v4, :cond_58

    .line 2900
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2902
    .local v6, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v6}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getMaxAspectRatio()F

    move-result v7

    const/high16 v8, -0x40800000    # -1.0f

    cmpl-float v7, v7, v8

    if-eqz v7, :cond_46

    .line 2903
    goto :goto_55

    .line 2911
    :cond_46
    invoke-interface {v6}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getMetaData()Landroid/os/Bundle;

    move-result-object v7

    .line 2912
    invoke-virtual {v7, v3, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v7

    .line 2914
    .local v7, "activityAspectRatio":F
    invoke-interface {v6}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getResizeMode()I

    move-result v8

    invoke-static {v6, v8, v7}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setMaxAspectRatio(Lcom/android/internal/pm/pkg/component/ParsedActivity;IF)V

    .line 2899
    .end local v6    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    .end local v7    # "activityAspectRatio":F
    :goto_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    .line 2917
    .end local v5    # "index":I
    :cond_58
    return-void
.end method

.method private blacklist setMinAspectRatio(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 9
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2925
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMinAspectRatio()F

    move-result v0

    .line 2927
    .local v0, "minAspectRatio":F
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getActivities()Ljava/util/List;

    move-result-object v1

    .line 2928
    .local v1, "activities":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 2929
    .local v2, "activitiesSize":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_d
    if-ge v3, v2, :cond_29

    .line 2930
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2931
    .local v4, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getMinAspectRatio()F

    move-result v5

    const/high16 v6, -0x40800000    # -1.0f

    cmpl-float v5, v5, v6

    if-nez v5, :cond_26

    .line 2932
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getResizeMode()I

    move-result v5

    invoke-static {v4, v5, v0}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setMinAspectRatio(Lcom/android/internal/pm/pkg/component/ParsedActivity;IF)V

    .line 2929
    .end local v4    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 2936
    .end local v3    # "index":I
    :cond_29
    return-void
.end method

.method private blacklist setSupportsSizeChanges(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V
    .registers 12
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2939
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getMetaData()Landroid/os/Bundle;

    move-result-object v0

    .line 2940
    .local v0, "appMetaData":Landroid/os/Bundle;
    const-string v1, "android.supports_size_changes"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_12

    .line 2941
    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_12

    move v4, v2

    goto :goto_13

    :cond_12
    move v4, v3

    .line 2943
    .local v4, "supportsSizeChanges":Z
    :goto_13
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getActivities()Ljava/util/List;

    move-result-object v5

    .line 2944
    .local v5, "activities":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedActivity;>;"
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    .line 2945
    .local v6, "activitiesSize":I
    const/4 v7, 0x0

    .local v7, "index":I
    :goto_1c
    if-ge v7, v6, :cond_36

    .line 2946
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 2947
    .local v8, "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    if-nez v4, :cond_30

    invoke-interface {v8}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getMetaData()Landroid/os/Bundle;

    move-result-object v9

    .line 2948
    invoke-virtual {v9, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_33

    .line 2949
    :cond_30
    invoke-static {v8, v2}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setSupportsSizeChanges(Lcom/android/internal/pm/pkg/component/ParsedActivity;Z)V

    .line 2945
    .end local v8    # "activity":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_33
    add-int/lit8 v7, v7, 0x1

    goto :goto_1c

    .line 2952
    .end local v7    # "index":I
    :cond_36
    return-void
.end method

.method private static blacklist string(ILandroid/content/res/TypedArray;)Ljava/lang/String;
    .registers 3
    .param p0, "attribute"    # I
    .param p1, "sa"    # Landroid/content/res/TypedArray;

    .line 3396
    invoke-virtual {p1, p0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist validateBaseApkTags(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 8
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 1035
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getAttributions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/pm/pkg/component/ParsedAttributionUtils;->isCombinationValid(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 1036
    const/16 v0, -0x65

    const-string v1, "Combination <attribution> tags are not valid"

    invoke-interface {p1, v0, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1042
    :cond_13
    invoke-static {p2}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->declareDuplicatePermission(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)Z

    move-result v0

    const/16 v1, -0x6c

    if-eqz v0, :cond_22

    .line 1043
    const-string v0, "Found duplicate permission with a different attribute value."

    invoke-interface {p1, v1, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 1049
    :cond_22
    invoke-static {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->convertCompatPermissions(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 1051
    invoke-direct {p0, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->convertSplitPermissions(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 1056
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_53

    .line 1057
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isSmallScreensSupported()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1058
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isNormalScreensSupported()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1059
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isLargeScreensSupported()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1060
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isExtraLargeScreensSupported()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1061
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isResizeable()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1062
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isAnyDensity()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1063
    :cond_53
    invoke-static {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->adjustPackageToBeUnresizeableAndUnpipable(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 1067
    :cond_56
    and-int/lit16 v0, p3, 0x400

    if-eqz v0, :cond_5c

    const/4 v0, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v0, 0x0

    .line 1068
    .local v0, "isApex":Z
    :goto_5d
    if-eqz v0, :cond_85

    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPermissions()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_85

    .line 1069
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1071
    invoke-interface {p2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is an APEX package and shouldn\'t declare permissions."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1069
    invoke-interface {p1, v1, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 1076
    :cond_85
    invoke-interface {p1, p2}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist writeKeySetMapping(Landroid/os/Parcel;Ljava/util/Map;)V
    .registers 10
    .param p0, "dest"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/security/PublicKey;",
            ">;>;)V"
        }
    .end annotation

    .line 3413
    .local p1, "keySetMapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/util/ArraySet<Ljava/security/PublicKey;>;>;"
    const/4 v0, -0x1

    if-nez p1, :cond_7

    .line 3414
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3415
    return-void

    .line 3418
    :cond_7
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    .line 3419
    .local v1, "N":I
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3421
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3422
    .local v3, "key":Ljava/lang/String;
    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3423
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    .line 3424
    .local v4, "keys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/security/PublicKey;>;"
    if-nez v4, :cond_31

    .line 3425
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3426
    goto :goto_16

    .line 3429
    :cond_31
    invoke-virtual {v4}, Landroid/util/ArraySet;->size()I

    move-result v5

    .line 3430
    .local v5, "M":I
    invoke-virtual {p0, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 3431
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_39
    if-ge v6, v5, :cond_47

    .line 3432
    invoke-virtual {v4, v6}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/Serializable;

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeSerializable(Ljava/io/Serializable;)V

    .line 3431
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 3434
    .end local v3    # "key":Ljava/lang/String;
    .end local v4    # "keys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/security/PublicKey;>;"
    .end local v5    # "M":I
    .end local v6    # "j":I
    :cond_47
    goto :goto_16

    .line 3435
    :cond_48
    return-void
.end method


# virtual methods
.method public blacklist parsePackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 5
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "packageFile"    # Ljava/io/File;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Ljava/io/File;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 323
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 324
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseClusterPackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 326
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->parseMonolithicPackage(Landroid/content/pm/parsing/result/ParseInput;Ljava/io/File;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePackageFromPackageLite(Landroid/content/pm/parsing/result/ParseInput;Landroid/content/pm/parsing/PackageLite;I)Landroid/content/pm/parsing/result/ParseResult;
    .registers 26
    .param p1, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .param p2, "lite"    # Landroid/content/pm/parsing/PackageLite;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/parsing/result/ParseInput;",
            "Landroid/content/pm/parsing/PackageLite;",
            "I)",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            ">;"
        }
    .end annotation

    .line 453
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 454
    .local v9, "volumeUuid":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 456
    .local v10, "pkgName":Ljava/lang/String;
    const/4 v11, 0x0

    .line 457
    .local v11, "manifestArray":Landroid/content/res/TypedArray;
    iget-object v1, v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 458
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getBaseApkPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->isCoreApp()Z

    move-result v6

    .line 457
    move-object v2, v10

    move-object v5, v11

    invoke-interface/range {v1 .. v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->startParsingPackage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v12

    .line 460
    .local v12, "pkg":Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getTargetSdk()I

    move-result v13

    .line 461
    .local v13, "targetSdk":I
    const/4 v14, 0x0

    .line 462
    .local v14, "versionName":Ljava/lang/String;
    const/4 v15, 0x0

    .line 463
    .local v15, "compileSdkVersion":I
    const/4 v6, 0x0

    .line 464
    .local v6, "compileSdkVersionCodeName":Ljava/lang/String;
    const/16 v16, 0x0

    .line 467
    .local v16, "isolatedSplitLoading":Z
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getVersionCode()I

    move-result v1

    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVersionCode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 468
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getVersionCodeMajor()I

    move-result v1

    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVersionCodeMajor(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 469
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getBaseRevisionCode()I

    move-result v1

    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBaseRevisionCode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 470
    invoke-interface {v12, v14}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVersionName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 471
    const/4 v1, 0x0

    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCompileSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 472
    invoke-interface {v12, v6}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCompileSdkVersionCodeName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 473
    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setIsolatedSplitLoading(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 474
    invoke-interface {v12, v13}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTargetSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 477
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getInstallLocation()I

    move-result v2

    invoke-interface {v12, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setInstallLocation(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 478
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTargetSandboxVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    and-int/lit8 v4, v8, 0x8

    if-eqz v4, :cond_68

    move v4, v3

    goto :goto_69

    :cond_68
    move v4, v1

    .line 480
    :goto_69
    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 482
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getArchivedPackage()Landroid/content/pm/ArchivedPackageParcel;

    move-result-object v5

    .line 483
    .local v5, "archivedPackage":Landroid/content/pm/ArchivedPackageParcel;
    if-nez v5, :cond_7b

    .line 484
    const/16 v1, -0x66

    const-string v2, "archivePackage is missing"

    invoke-interface {v7, v1, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(ILjava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 489
    :cond_7b
    nop

    .line 491
    invoke-interface {v12, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setBackupAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 492
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setClearUserDataAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 493
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setClearUserDataOnFailedRestoreAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 494
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAllowNativeHeapPointerTagging(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 495
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setEnabled(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 496
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setExtractNativeLibrariesRequested(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    const/16 v4, 0x1d

    if-lt v13, v4, :cond_99

    goto :goto_9a

    :cond_99
    move v3, v1

    .line 498
    :goto_9a
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setAllowAudioPlaybackCapture(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    const/16 v3, 0xe

    if-lt v13, v3, :cond_a4

    const/4 v3, 0x1

    goto :goto_a5

    :cond_a4
    move v3, v1

    .line 499
    :goto_a5
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setHardwareAccelerated(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    iget-object v3, v5, Landroid/content/pm/ArchivedPackageParcel;->requestLegacyExternalStorage:Ljava/lang/String;

    if-ge v13, v4, :cond_af

    const/4 v4, 0x1

    goto :goto_b0

    :cond_af
    move v4, v1

    .line 501
    :goto_b0
    invoke-static {v3, v4}, Lcom/android/internal/util/XmlUtils;->convertValueToBoolean(Ljava/lang/CharSequence;Z)Z

    move-result v3

    .line 500
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setRequestLegacyExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    const/16 v3, 0x1c

    if-ge v13, v3, :cond_be

    const/4 v3, 0x1

    goto :goto_bf

    :cond_be
    move v3, v1

    .line 503
    :goto_bf
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCleartextTrafficAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    iget-object v3, v5, Landroid/content/pm/ArchivedPackageParcel;->defaultToDeviceProtectedStorage:Ljava/lang/String;

    .line 505
    invoke-static {v3, v1}, Lcom/android/internal/util/XmlUtils;->convertValueToBoolean(Ljava/lang/CharSequence;Z)Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    iget-object v3, v5, Landroid/content/pm/ArchivedPackageParcel;->userDataFragile:Ljava/lang/String;

    .line 508
    invoke-static {v3, v1}, Lcom/android/internal/util/XmlUtils;->convertValueToBoolean(Ljava/lang/CharSequence;Z)Z

    move-result v3

    .line 507
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setUserDataFragile(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 510
    const/4 v4, -0x1

    invoke-interface {v2, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setCategory(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 512
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMaxAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v2

    .line 513
    invoke-interface {v2, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMinAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 516
    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setDeclaredHavingCode(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 518
    const/4 v3, 0x0

    .line 519
    .local v3, "taskAffinity":Ljava/lang/String;
    invoke-static {v10, v10, v3, v7}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->buildTaskAffinityName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    .line 521
    .local v2, "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_f7

    .line 522
    invoke-interface {v7, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    .line 524
    :cond_f7
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v12, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setTaskAffinity(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 526
    const/16 v17, 0x0

    .line 527
    .local v17, "pname":Ljava/lang/CharSequence;
    const/16 v18, 0x0

    iget-object v1, v0, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->mSeparateProcesses:[Ljava/lang/String;

    move-object/from16 v19, v1

    move-object v1, v10

    move-object/from16 v20, v2

    .end local v2    # "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    .local v20, "taskAffinityResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    move-object/from16 v2, v18

    move-object/from16 v18, v3

    .end local v3    # "taskAffinity":Ljava/lang/String;
    .local v18, "taskAffinity":Ljava/lang/String;
    move-object/from16 v3, v17

    move/from16 v4, p3

    move-object/from16 v21, v5

    .end local v5    # "archivedPackage":Landroid/content/pm/ArchivedPackageParcel;
    .local v21, "archivedPackage":Landroid/content/pm/ArchivedPackageParcel;
    move-object/from16 v5, v19

    move-object/from16 v19, v6

    .end local v6    # "compileSdkVersionCodeName":Ljava/lang/String;
    .local v19, "compileSdkVersionCodeName":Ljava/lang/String;
    move-object/from16 v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->buildProcessName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;I[Ljava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 529
    .local v1, "processNameResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Ljava/lang/String;>;"
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_12a

    .line 530
    invoke-interface {v7, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 532
    :cond_12a
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v12, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setProcessName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 534
    const/4 v2, -0x1

    invoke-interface {v12, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setGwpAsanMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 535
    invoke-interface {v12, v2}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setMemtagMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 537
    invoke-direct {v0, v12}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->afterParseBaseApplication(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;)V

    .line 539
    invoke-direct {v0, v7, v12, v8}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->validateBaseApkTags(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;I)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    .line 540
    .local v2, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/parsing/ParsingPackage;>;"
    invoke-interface {v2}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v3

    if-eqz v3, :cond_148

    .line 541
    return-object v2

    .line 544
    :cond_148
    invoke-interface {v12, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 546
    and-int/lit8 v3, v8, 0x20

    if-eqz v3, :cond_157

    .line 547
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-interface {v12, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    goto :goto_15c

    .line 549
    :cond_157
    sget-object v3, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    invoke-interface {v12, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 552
    :goto_15c
    nop

    .line 553
    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/parsing/PackageLite;->isUse32bitAbi()Z

    move-result v3

    invoke-interface {v12, v3}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->set32BitAbiPreferred(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v3

    .line 552
    invoke-interface {v7, v3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3
.end method
