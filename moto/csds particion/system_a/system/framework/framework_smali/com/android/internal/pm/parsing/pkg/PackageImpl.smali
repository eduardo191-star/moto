.class public Lcom/android/internal/pm/parsing/pkg/PackageImpl;
.super Ljava/lang/Object;
.source "PackageImpl.java"

# interfaces
.implements Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
.implements Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;
.implements Lcom/android/internal/pm/parsing/pkg/AndroidPackageHidden;
.implements Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
.implements Lcom/android/internal/pm/pkg/parsing/ParsingPackageHidden;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/pm/parsing/pkg/PackageImpl$Booleans;,
        Lcom/android/internal/pm/parsing/pkg/PackageImpl$Booleans2;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/internal/pm/parsing/pkg/PackageImpl;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist EMPTY_INT_ARRAY_SPARSE_ARRAY:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final blacklist ORDER_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/internal/pm/pkg/component/ParsedMainComponent;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

.field protected static final blacklist sForIntentInfoPairs:Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;

.field public static final blacklist sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

.field public static final blacklist sForInternedStringArray:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

.field public static final blacklist sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

.field public static final blacklist sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

.field public static final blacklist sForInternedStringValueMap:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

.field public static final blacklist sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;


# instance fields
.field protected blacklist activities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedActivity;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist adoptPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist anyDensity:Ljava/lang/Boolean;

.field protected blacklist apexSystemServices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist appComponentFactory:Ljava/lang/String;

.field private blacklist attributions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedAttribution;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist autoRevokePermissions:I

.field private blacklist backupAgentName:Ljava/lang/String;

.field private blacklist banner:I

.field private blacklist baseRevisionCode:I

.field private blacklist category:I

.field private blacklist classLoaderName:Ljava/lang/String;

.field private blacklist className:Ljava/lang/String;

.field private blacklist compatibleWidthLimitDp:I

.field private blacklist compileSdkVersion:I

.field private blacklist compileSdkVersionCodeName:Ljava/lang/String;

.field private blacklist configPreferences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ConfigurationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist dataExtractionRules:I

.field private blacklist descriptionRes:I

.field private blacklist featureGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/FeatureGroupInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist fullBackupContent:I

.field private blacklist gwpAsanMode:I

.field private blacklist iconRes:I

.field private blacklist implicitPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist installLocation:I

.field protected blacklist instrumentations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist keySetMapping:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/security/PublicKey;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist labelRes:I

.field private blacklist largestWidthLimitDp:I

.field private blacklist libraryNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist logo:I

.field private blacklist mAllowCrossUidActivitySwitchFromBelow:Z

.field protected blacklist mBaseApkPath:Ljava/lang/String;

.field private blacklist mBaseAppDataCredentialProtectedDirForSystemUser:Ljava/lang/String;

.field private blacklist mBaseAppDataDeviceProtectedDirForSystemUser:Ljava/lang/String;

.field private blacklist mBaseAppInfoFlags:I

.field private blacklist mBaseAppInfoPrivateFlags:I

.field private blacklist mBaseAppInfoPrivateFlagsExt:I

.field private blacklist mBooleans:J

.field private blacklist mBooleans2:J

.field blacklist mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

.field private blacklist mEmergencyInstaller:Ljava/lang/String;

.field private blacklist mKnownActivityEmbeddingCerts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mLocaleConfigRes:I

.field private blacklist mLongVersionCode:J

.field protected blacklist mPath:Ljava/lang/String;

.field private blacklist mProperties:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageManager$Property;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSplits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/pm/pkg/AndroidPackageSplit;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mStorageUuid:Ljava/util/UUID;

.field private blacklist mUsesLibrariesSorted:[Ljava/lang/String;

.field private blacklist mUsesOptionalLibrariesSorted:[Ljava/lang/String;

.field private blacklist mUsesSdkLibrariesSorted:[Ljava/lang/String;

.field private blacklist mUsesStaticLibrariesSorted:[Ljava/lang/String;

.field private blacklist manageSpaceActivityName:Ljava/lang/String;

.field private final blacklist manifestPackageName:Ljava/lang/String;

.field private blacklist maxAspectRatio:F

.field private blacklist maxSdkVersion:I

.field private blacklist memtagMode:I

.field private blacklist metaData:Landroid/os/Bundle;

.field private blacklist mimeGroups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist minAspectRatio:F

.field private blacklist minExtensionVersions:Landroid/util/SparseIntArray;

.field private blacklist minSdkVersion:I

.field private blacklist nativeHeapZeroInitialized:I

.field protected blacklist nativeLibraryDir:Ljava/lang/String;

.field protected blacklist nativeLibraryRootDir:Ljava/lang/String;

.field private blacklist nativeLibraryRootRequiresIsa:Z

.field private blacklist networkSecurityConfigRes:I

.field private blacklist nonLocalizedLabel:Ljava/lang/CharSequence;

.field protected blacklist originalPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist overlayCategory:Ljava/lang/String;

.field private blacklist overlayPriority:I

.field private blacklist overlayTarget:Ljava/lang/String;

.field private blacklist overlayTargetOverlayableName:Ljava/lang/String;

.field private blacklist overlayables:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist packageName:Ljava/lang/String;

.field private blacklist permission:Ljava/lang/String;

.field protected blacklist permissionGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist permissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedPermission;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist preferredActivityFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field protected blacklist primaryCpuAbi:Ljava/lang/String;

.field private blacklist processName:Ljava/lang/String;

.field private blacklist processes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedProcess;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist protectedBroadcasts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist providers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist queriesIntents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist queriesPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist queriesProviders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist receivers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedActivity;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist reqFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/FeatureInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist requestRawExternalStorageAccess:Ljava/lang/Boolean;

.field protected blacklist requestedPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private blacklist requiredAccountType:Ljava/lang/String;

.field private blacklist requiresSmallestWidthDp:I

.field private blacklist resizeable:Ljava/lang/Boolean;

.field private blacklist resizeableActivity:Ljava/lang/Boolean;

.field private blacklist restrictUpdateHash:[B

.field private blacklist restrictedAccountType:Ljava/lang/String;

.field private blacklist roundIconRes:I

.field private blacklist sdkLibVersionMajor:I

.field private blacklist sdkLibraryName:Ljava/lang/String;

.field protected blacklist secondaryCpuAbi:Ljava/lang/String;

.field protected blacklist secondaryNativeLibraryDir:Ljava/lang/String;

.field protected blacklist services:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedService;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist sharedUserId:Ljava/lang/String;

.field private blacklist sharedUserLabel:I

.field private blacklist signingDetails:Landroid/content/pm/SigningDetails;

.field private blacklist splitClassLoaderNames:[Ljava/lang/String;

.field protected blacklist splitCodePaths:[Ljava/lang/String;

.field private blacklist splitDependencies:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation
.end field

.field private blacklist splitFlags:[I

.field private blacklist splitNames:[Ljava/lang/String;

.field private blacklist splitRevisionCodes:[I

.field private blacklist staticSharedLibVersion:J

.field private blacklist staticSharedLibraryName:Ljava/lang/String;

.field private blacklist supportsExtraLargeScreens:Ljava/lang/Boolean;

.field private blacklist supportsLargeScreens:Ljava/lang/Boolean;

.field private blacklist supportsNormalScreens:Ljava/lang/Boolean;

.field private blacklist supportsSmallScreens:Ljava/lang/Boolean;

.field private blacklist targetSandboxVersion:I

.field private blacklist targetSdkVersion:I

.field private blacklist taskAffinity:Ljava/lang/String;

.field private blacklist theme:I

.field private blacklist uiOptions:I

.field private blacklist uid:I

.field private blacklist upgradeKeySets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist usesLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist usesNativeLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist usesOptionalLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist usesOptionalNativeLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist usesPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist usesSdkLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist usesSdkLibrariesCertDigests:[[Ljava/lang/String;

.field private blacklist usesSdkLibrariesOptional:[Z

.field private blacklist usesSdkLibrariesVersionsMajor:[J

.field private blacklist usesStaticLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist usesStaticLibrariesCertDigests:[[Ljava/lang/String;

.field private blacklist usesStaticLibrariesVersions:[J

.field protected blacklist versionCode:I

.field protected blacklist versionCodeMajor:I

.field private blacklist versionName:Ljava/lang/String;

.field protected blacklist volumeUuid:Ljava/lang/String;

.field private blacklist zygotePreloadName:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 114
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->EMPTY_INT_ARRAY_SPARSE_ARRAY:Landroid/util/SparseArray;

    .line 115
    new-instance v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->ORDER_COMPARATOR:Ljava/util/Comparator;

    .line 117
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    .line 119
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    .line 121
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

    .line 122
    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringArray:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

    .line 123
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    .line 124
    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    .line 125
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

    .line 126
    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringValueMap:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

    .line 127
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    .line 128
    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    .line 129
    const-class v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    .line 130
    invoke-static {v0}, Lcom/android/internal/util/Parcelling$Cache;->getOrCreate(Ljava/lang/Class;)Lcom/android/internal/util/Parcelling;

    move-result-object v0

    check-cast v0, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    .line 131
    new-instance v0, Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;

    invoke-direct {v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;-><init>()V

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForIntentInfoPairs:Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;

    .line 3443
    new-instance v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl$1;

    invoke-direct {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl$1;-><init>()V

    sput-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 3270
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;-><init>(Landroid/os/Parcel;Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V

    .line 3271
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V
    .registers 8
    .param p1, "in"    # Landroid/os/Parcel;
    .param p2, "callback"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 3273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    nop

    .line 142
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 143
    nop

    .line 145
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 146
    nop

    .line 148
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    .line 149
    nop

    .line 151
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 152
    nop

    .line 154
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    .line 155
    nop

    .line 157
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 162
    nop

    .line 165
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 166
    nop

    .line 168
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 169
    nop

    .line 170
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    .line 171
    nop

    .line 172
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    .line 173
    nop

    .line 174
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    .line 175
    nop

    .line 176
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    .line 177
    nop

    .line 178
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    .line 179
    nop

    .line 180
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    .line 181
    nop

    .line 182
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    .line 183
    nop

    .line 184
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    .line 241
    nop

    .line 243
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 252
    nop

    .line 254
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 255
    nop

    .line 257
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 262
    nop

    .line 264
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 275
    nop

    .line 276
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    .line 277
    nop

    .line 278
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    .line 279
    nop

    .line 280
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    .line 283
    nop

    .line 284
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    .line 285
    nop

    .line 287
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 288
    nop

    .line 289
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    .line 290
    nop

    .line 291
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    .line 292
    nop

    .line 293
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    .line 294
    nop

    .line 296
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 300
    nop

    .line 301
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    .line 304
    nop

    .line 305
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    .line 306
    sget-object v0, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    .line 308
    nop

    .line 310
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    .line 311
    nop

    .line 313
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 314
    nop

    .line 316
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    .line 336
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    .line 348
    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    .line 359
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    .line 360
    const v1, 0x7fffffff

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    .line 373
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    .line 398
    nop

    .line 400
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    .line 404
    const-wide v1, 0x100000000000L

    iput-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    .line 405
    const-wide/16 v1, 0x4

    iput-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    .line 406
    nop

    .line 407
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    .line 487
    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    .line 3274
    iput-object p2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 3276
    const-class v0, Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 3277
    .local v0, "boot":Ljava/lang/ClassLoader;
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsSmallScreens:Ljava/lang/Boolean;

    .line 3278
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsNormalScreens:Ljava/lang/Boolean;

    .line 3279
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsLargeScreens:Ljava/lang/Boolean;

    .line 3280
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsExtraLargeScreens:Ljava/lang/Boolean;

    .line 3281
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeable:Ljava/lang/Boolean;

    .line 3282
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->anyDensity:Ljava/lang/Boolean;

    .line 3283
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    .line 3284
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    .line 3285
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->baseRevisionCode:I

    .line 3286
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionName:Ljava/lang/String;

    .line 3287
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersion:I

    .line 3288
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersionCodeName:Ljava/lang/String;

    .line 3289
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    .line 3290
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    .line 3291
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictedAccountType:Ljava/lang/String;

    .line 3292
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiredAccountType:Ljava/lang/String;

    .line 3293
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mEmergencyInstaller:Ljava/lang/String;

    .line 3294
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTarget:Ljava/lang/String;

    .line 3295
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTargetOverlayableName:Ljava/lang/String;

    .line 3296
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayCategory:Ljava/lang/String;

    .line 3297
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayPriority:I

    .line 3298
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringValueMap:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;->unparcel(Landroid/os/Parcel;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 3299
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibraryName:Ljava/lang/String;

    .line 3300
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibVersionMajor:I

    .line 3301
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibraryName:Ljava/lang/String;

    .line 3302
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibVersion:J

    .line 3303
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 3304
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 3305
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 3306
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    .line 3307
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 3309
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 3310
    invoke-virtual {p1}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesVersions:[J

    .line 3312
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3313
    .local v1, "digestsSize":I
    if-ltz v1, :cond_22c

    .line 3314
    new-array v2, v1, [[Ljava/lang/String;

    iput-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    .line 3315
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_21d
    if-ge v2, v1, :cond_22c

    .line 3316
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    sget-object v4, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringArray:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

    invoke-virtual {v4, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;->unparcel(Landroid/os/Parcel;)[Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 3315
    add-int/lit8 v2, v2, 0x1

    goto :goto_21d

    .line 3322
    .end local v1    # "digestsSize":I
    .end local v2    # "index":I
    :cond_22c
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 3323
    invoke-virtual {p1}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesVersionsMajor:[J

    .line 3325
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3326
    .restart local v1    # "digestsSize":I
    if-ltz v1, :cond_254

    .line 3327
    new-array v2, v1, [[Ljava/lang/String;

    iput-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    .line 3328
    const/4 v2, 0x0

    .restart local v2    # "index":I
    :goto_245
    if-ge v2, v1, :cond_254

    .line 3329
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    sget-object v4, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringArray:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;

    invoke-virtual {v4, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringArray;->unparcel(Landroid/os/Parcel;)[Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 3328
    add-int/lit8 v2, v2, 0x1

    goto :goto_245

    .line 3333
    .end local v1    # "digestsSize":I
    .end local v2    # "index":I
    :cond_254
    invoke-virtual {p1}, Landroid/os/Parcel;->createBooleanArray()[Z

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesOptional:[Z

    .line 3335
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserId:Ljava/lang/String;

    .line 3336
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserLabel:I

    .line 3337
    sget-object v1, Landroid/content/pm/ConfigurationInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    .line 3338
    sget-object v1, Landroid/content/pm/FeatureInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    .line 3339
    sget-object v1, Landroid/content/pm/FeatureGroupInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    .line 3340
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictUpdateHash:[B

    .line 3341
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    .line 3342
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 3343
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 3344
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedUsesPermissionImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    .line 3346
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 3347
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    .line 3348
    invoke-static {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->readKeySetMapping(Landroid/os/Parcel;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    .line 3349
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 3351
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedActivityImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    .line 3352
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedApexSystemServiceImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    .line 3354
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedActivityImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    .line 3355
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    .line 3356
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    .line 3357
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedAttributionImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    .line 3359
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedPermissionImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    .line 3360
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroupImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    .line 3362
    sget-object v1, Lcom/android/internal/pm/pkg/component/ParsedInstrumentationImpl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p1, v1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->createTypedInterfaceList(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    .line 3364
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForIntentInfoPairs:Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;

    invoke-virtual {v1, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 3365
    const-class v1, Lcom/android/internal/pm/pkg/component/ParsedProcessImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    .line 3366
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->metaData:Landroid/os/Bundle;

    .line 3367
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    .line 3368
    const-class v1, Landroid/content/pm/SigningDetails;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/SigningDetails;

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    .line 3369
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    .line 3370
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    .line 3371
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->unparcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 3372
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    .line 3373
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->appComponentFactory:Ljava/lang/String;

    .line 3374
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->backupAgentName:Ljava/lang/String;

    .line 3375
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->banner:I

    .line 3376
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    .line 3377
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->classLoaderName:Ljava/lang/String;

    .line 3378
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    .line 3379
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compatibleWidthLimitDp:I

    .line 3380
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->descriptionRes:I

    .line 3381
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->fullBackupContent:I

    .line 3382
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->dataExtractionRules:I

    .line 3383
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    .line 3384
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    .line 3385
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->labelRes:I

    .line 3386
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->largestWidthLimitDp:I

    .line 3387
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->logo:I

    .line 3388
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manageSpaceActivityName:Ljava/lang/String;

    .line 3389
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxAspectRatio:F

    .line 3390
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minAspectRatio:F

    .line 3391
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    .line 3392
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    .line 3393
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->networkSecurityConfigRes:I

    .line 3394
    invoke-virtual {p1}, Landroid/os/Parcel;->readCharSequence()Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 3395
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permission:Ljava/lang/String;

    .line 3396
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processName:Ljava/lang/String;

    .line 3397
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiresSmallestWidthDp:I

    .line 3398
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    .line 3399
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSandboxVersion:I

    .line 3400
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    .line 3401
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->taskAffinity:Ljava/lang/String;

    .line 3402
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->theme:I

    .line 3403
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uiOptions:I

    .line 3404
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->zygotePreloadName:Ljava/lang/String;

    .line 3405
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    .line 3406
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    .line 3407
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readSparseArray(Ljava/lang/ClassLoader;)Landroid/util/SparseArray;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    .line 3408
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    .line 3409
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    .line 3410
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    .line 3411
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeableActivity:Ljava/lang/Boolean;

    .line 3413
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->autoRevokePermissions:I

    .line 3414
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    .line 3415
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->gwpAsanMode:I

    .line 3416
    invoke-virtual {p1}, Landroid/os/Parcel;->readSparseIntArray()Landroid/util/SparseIntArray;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minExtensionVersions:Landroid/util/SparseIntArray;

    .line 3417
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    .line 3418
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->memtagMode:I

    .line 3419
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeHeapZeroInitialized:I

    .line 3420
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->unparcel(Landroid/os/Parcel;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestRawExternalStorageAccess:Ljava/lang/Boolean;

    .line 3421
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLocaleConfigRes:I

    .line 3422
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;->unparcel(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    .line 3423
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manifestPackageName:Ljava/lang/String;

    .line 3424
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryDir:Ljava/lang/String;

    .line 3425
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootDir:Ljava/lang/String;

    .line 3426
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootRequiresIsa:Z

    .line 3427
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->primaryCpuAbi:Ljava/lang/String;

    .line 3428
    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    invoke-virtual {v1, p1}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->unparcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryCpuAbi:Ljava/lang/String;

    .line 3429
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryNativeLibraryDir:Ljava/lang/String;

    .line 3430
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    .line 3431
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    .line 3432
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    .line 3433
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mAllowCrossUidActivitySwitchFromBelow:Z

    .line 3435
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->assignDerivedFields()V

    .line 3436
    invoke-direct {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->assignDerivedFields2()V

    .line 3440
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;ZLcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "baseApkPath"    # Ljava/lang/String;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "manifestArray"    # Landroid/content/res/TypedArray;
    .param p5, "isCoreApp"    # Z
    .param p6, "callback"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 2714
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    nop

    .line 142
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 143
    nop

    .line 145
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 146
    nop

    .line 148
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    .line 149
    nop

    .line 151
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 152
    nop

    .line 154
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    .line 155
    nop

    .line 157
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 162
    nop

    .line 165
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 166
    nop

    .line 168
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 169
    nop

    .line 170
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    .line 171
    nop

    .line 172
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    .line 173
    nop

    .line 174
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    .line 175
    nop

    .line 176
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    .line 177
    nop

    .line 178
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    .line 179
    nop

    .line 180
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    .line 181
    nop

    .line 182
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    .line 183
    nop

    .line 184
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    .line 241
    nop

    .line 243
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 252
    nop

    .line 254
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 255
    nop

    .line 257
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 262
    nop

    .line 264
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 275
    nop

    .line 276
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    .line 277
    nop

    .line 278
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    .line 279
    nop

    .line 280
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    .line 283
    nop

    .line 284
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    .line 285
    nop

    .line 287
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 288
    nop

    .line 289
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    .line 290
    nop

    .line 291
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    .line 292
    nop

    .line 293
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    .line 294
    nop

    .line 296
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 300
    nop

    .line 301
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    .line 304
    nop

    .line 305
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    .line 306
    sget-object v0, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    .line 308
    nop

    .line 310
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    .line 311
    nop

    .line 313
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 314
    nop

    .line 316
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    .line 336
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    .line 348
    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    .line 359
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    .line 360
    const v2, 0x7fffffff

    iput v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    .line 373
    const/4 v2, 0x0

    iput v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    .line 398
    nop

    .line 400
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    iput-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    .line 404
    const-wide v3, 0x100000000000L

    iput-wide v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    .line 405
    const-wide/16 v3, 0x4

    iput-wide v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    .line 406
    nop

    .line 407
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    iput-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    .line 487
    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    .line 2715
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    .line 2716
    iput-object p2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    .line 2717
    iput-object p3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    .line 2718
    iput-object p6, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 2720
    if-eqz p4, :cond_167

    .line 2721
    invoke-virtual {p4, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    .line 2722
    const/16 v0, 0xb

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    .line 2724
    nop

    .line 2725
    const/4 v0, 0x5

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    .line 2724
    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBaseRevisionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2726
    const/4 v0, 0x2

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2729
    const/16 v0, 0x9

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCompileSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2731
    const/16 v0, 0xa

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCompileSdkVersionCodeName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    .line 2734
    const/4 v0, 0x6

    invoke-virtual {p4, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setIsolatedSplitLoading(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2738
    :cond_167
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manifestPackageName:Ljava/lang/String;

    .line 2739
    const-wide/high16 v0, 0x10000000000000L

    invoke-direct {p0, v0, v1, p5}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2740
    return-void
.end method

.method private blacklist addMimeGroupsFromComponent(Lcom/android/internal/pm/pkg/component/ParsedComponent;)V
    .registers 7
    .param p1, "component"    # Lcom/android/internal/pm/pkg/component/ParsedComponent;

    .line 566
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/component/ParsedComponent;->getIntents()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_a
    if-ltz v0, :cond_4b

    .line 567
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/component/ParsedComponent;->getIntents()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;

    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v1

    .line 568
    .local v1, "filter":Landroid/content/IntentFilter;
    invoke-virtual {v1}, Landroid/content/IntentFilter;->countMimeGroups()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "groupIndex":I
    :goto_20
    if-ltz v2, :cond_48

    .line 569
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    if-eqz v3, :cond_39

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v4, 0x1f4

    if-gt v3, v4, :cond_31

    goto :goto_39

    .line 570
    :cond_31
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Max limit on number of MIME Groups reached"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 572
    :cond_39
    :goto_39
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->getMimeGroup(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    iput-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    .line 568
    add-int/lit8 v2, v2, -0x1

    goto :goto_20

    .line 566
    .end local v1    # "filter":Landroid/content/IntentFilter;
    .end local v2    # "groupIndex":I
    :cond_48
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    .line 575
    .end local v0    # "i":I
    :cond_4b
    return-void
.end method

.method private blacklist assignDerivedFields2()V
    .registers 5

    .line 2769
    invoke-static {p0}, Lcom/android/internal/pm/parsing/AppInfoUtils;->appInfoFlags(Lcom/android/server/pm/pkg/AndroidPackage;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoFlags:I

    .line 2770
    invoke-static {p0}, Lcom/android/internal/pm/parsing/AppInfoUtils;->appInfoPrivateFlags(Lcom/android/server/pm/pkg/AndroidPackage;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoPrivateFlags:I

    .line 2771
    nop

    .line 2772
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    move v0, v1

    goto :goto_20

    .line 2773
    :cond_14
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mCallback:Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    invoke-interface {v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;->getHiddenApiWhitelistedApps()Ljava/util/Set;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 2771
    :goto_20
    invoke-static {p0, v0}, Lcom/android/internal/pm/parsing/AppInfoUtils;->appInfoPrivateFlagsExt(Lcom/android/server/pm/pkg/AndroidPackage;Z)I

    move-result v0

    iput v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoPrivateFlagsExt:I

    .line 2774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getVolumeUuid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/os/Environment;->getDataDirectoryPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2775
    .local v0, "baseAppDataDir":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2776
    .local v1, "systemUserSuffix":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "user"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppDataCredentialProtectedDirForSystemUser:Ljava/lang/String;

    .line 2778
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "user_de"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppDataDeviceProtectedDirForSystemUser:Ljava/lang/String;

    .line 2780
    return-void
.end method

.method private blacklist buildAppClassNamesByProcess()Landroid/util/ArrayMap;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 786
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Map;)I

    move-result v0

    if-nez v0, :cond_a

    .line 787
    const/4 v0, 0x0

    return-object v0

    .line 789
    :cond_a
    new-instance v0, Landroid/util/ArrayMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 790
    .local v0, "ret":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 791
    .local v2, "processName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedProcess;

    .line 792
    .local v3, "process":Lcom/android/internal/pm/pkg/component/ParsedProcess;
    nop

    .line 793
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedProcess;->getAppClassNamesByPackage()Landroid/util/ArrayMap;

    move-result-object v4

    .line 795
    .local v4, "appClassesByPackage":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_34
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v6

    if-ge v5, v6, :cond_5a

    .line 796
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 798
    .local v6, "packageName":Ljava/lang/String;
    iget-object v7, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_57

    .line 799
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 800
    .local v7, "appClassName":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_57

    .line 801
    invoke-virtual {v0, v2, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 795
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v7    # "appClassName":Ljava/lang/String;
    :cond_57
    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    .line 805
    .end local v2    # "processName":Ljava/lang/String;
    .end local v3    # "process":Lcom/android/internal/pm/pkg/component/ParsedProcess;
    .end local v4    # "appClassesByPackage":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v5    # "i":I
    :cond_5a
    goto :goto_1a

    .line 806
    :cond_5b
    return-object v0
.end method

.method public static blacklist buildFakeForDeletion(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "volumeUuid"    # Ljava/lang/String;

    .line 444
    invoke-static {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->forTesting(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 445
    invoke-interface {v0, p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    .line 446
    invoke-interface {v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->hideAsParsed()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v0

    .line 447
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->hideAsFinal()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    .line 444
    return-object v0
.end method

.method public static blacklist forParsing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;ZLcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 14
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "baseCodePath"    # Ljava/lang/String;
    .param p2, "codePath"    # Ljava/lang/String;
    .param p3, "manifestArray"    # Landroid/content/res/TypedArray;
    .param p4, "isCoreApp"    # Z
    .param p5, "callback"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;

    .line 428
    new-instance v7, Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;ZLcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V

    return-object v7
.end method

.method public static blacklist forTesting(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .param p0, "packageName"    # Ljava/lang/String;

    .line 453
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->forTesting(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist forTesting(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 10
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "baseCodePath"    # Ljava/lang/String;

    .line 459
    new-instance v7, Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/TypedArray;ZLcom/android/internal/pm/pkg/parsing/ParsingPackageUtils$Callback;)V

    return-object v7
.end method

.method private blacklist getBoolean(J)Z
    .registers 7
    .param p1, "flag"    # J

    .line 2686
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private blacklist getBoolean2(J)Z
    .registers 7
    .param p1, "flag"    # J

    .line 2699
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method static synthetic blacklist lambda$static$0(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Lcom/android/internal/pm/pkg/component/ParsedMainComponent;)I
    .registers 4
    .param p0, "first"    # Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    .param p1, "second"    # Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    .line 116
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getOrder()I

    move-result v0

    invoke-interface {p0}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getOrder()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    return v0
.end method

.method private blacklist makeImmutable()V
    .registers 2

    .line 2783
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 2784
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 2785
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    .line 2786
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 2787
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    .line 2788
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 2789
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 2790
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 2791
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    .line 2793
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    .line 2794
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    .line 2795
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    .line 2796
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    .line 2797
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    .line 2798
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    .line 2799
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    .line 2801
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 2802
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 2803
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 2804
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 2805
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    .line 2806
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    .line 2807
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    .line 2808
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    .line 2809
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 2810
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 2811
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    .line 2812
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    .line 2813
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    .line 2814
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 2815
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    .line 2816
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    .line 2817
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    .line 2818
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 2819
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    .line 2820
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    .line 2821
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    .line 2822
    return-void
.end method

.method private blacklist setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 8
    .param p1, "flag"    # J
    .param p3, "value"    # Z

    .line 2677
    if-eqz p3, :cond_8

    .line 2678
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    or-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    goto :goto_e

    .line 2680
    :cond_8
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    not-long v2, p1

    and-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    .line 2682
    :goto_e
    return-object p0
.end method

.method private blacklist setBoolean2(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 8
    .param p1, "flag"    # J
    .param p3, "value"    # Z

    .line 2690
    if-eqz p3, :cond_8

    .line 2691
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    or-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    goto :goto_e

    .line 2693
    :cond_8
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    not-long v2, p1

    and-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    .line 2695
    :goto_e
    return-object p0
.end method

.method private static blacklist sortLibraries(Ljava/util/List;)[Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2759
    .local p0, "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 2760
    .local v0, "size":I
    if-nez v0, :cond_9

    .line 2761
    sget-object v1, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    return-object v1

    .line 2763
    :cond_9
    sget-object v1, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 2764
    .local v1, "arr":[Ljava/lang/String;
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 2765
    return-object v1
.end method


# virtual methods
.method public blacklist addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "parsedActivity"    # Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 495
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    .line 496
    invoke-direct {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addMimeGroupsFromComponent(Lcom/android/internal/pm/pkg/component/ParsedComponent;)V

    .line 497
    return-object p0
.end method

.method public bridge synthetic blacklist addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addActivity(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addAdoptPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "adoptPermission"    # Ljava/lang/String;

    .line 502
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 503
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 502
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    .line 504
    return-object p0
.end method

.method public bridge synthetic blacklist addAdoptPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addAdoptPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public final blacklist addApexSystemService(Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "parsedApexSystemService"    # Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;

    .line 510
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    .line 512
    return-object p0
.end method

.method public bridge synthetic blacklist addApexSystemService(Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addApexSystemService(Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addAttribution(Lcom/android/internal/pm/pkg/component/ParsedAttribution;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "attribution"    # Lcom/android/internal/pm/pkg/component/ParsedAttribution;

    .line 517
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    .line 518
    return-object p0
.end method

.method public bridge synthetic blacklist addAttribution(Lcom/android/internal/pm/pkg/component/ParsedAttribution;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addAttribution(Lcom/android/internal/pm/pkg/component/ParsedAttribution;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addConfigPreference(Landroid/content/pm/ConfigurationInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "configPreference"    # Landroid/content/pm/ConfigurationInfo;

    .line 523
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    .line 524
    return-object p0
.end method

.method public bridge synthetic blacklist addConfigPreference(Landroid/content/pm/ConfigurationInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addConfigPreference(Landroid/content/pm/ConfigurationInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addFeatureGroup(Landroid/content/pm/FeatureGroupInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "featureGroup"    # Landroid/content/pm/FeatureGroupInfo;

    .line 529
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    .line 530
    return-object p0
.end method

.method public bridge synthetic blacklist addFeatureGroup(Landroid/content/pm/FeatureGroupInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addFeatureGroup(Landroid/content/pm/FeatureGroupInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addImplicitPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "permission"    # Ljava/lang/String;

    .line 535
    new-instance v0, Lcom/android/internal/pm/pkg/component/ParsedUsesPermissionImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/internal/pm/pkg/component/ParsedUsesPermissionImpl;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesPermission(Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 536
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 537
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    .line 538
    return-object p0
.end method

.method public bridge synthetic blacklist addImplicitPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addImplicitPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addInstrumentation(Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "instrumentation"    # Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;

    .line 543
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    .line 544
    return-object p0
.end method

.method public bridge synthetic blacklist addInstrumentation(Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addInstrumentation(Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addKeySet(Ljava/lang/String;Ljava/security/PublicKey;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "keySetName"    # Ljava/lang/String;
    .param p2, "publicKey"    # Ljava/security/PublicKey;

    .line 549
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArraySet;

    .line 550
    .local v0, "publicKeys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/security/PublicKey;>;"
    if-nez v0, :cond_10

    .line 551
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v0, v1

    .line 553
    :cond_10
    invoke-virtual {v0, p2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 554
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    invoke-static {v1, p1, v0}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    .line 555
    return-object p0
.end method

.method public bridge synthetic blacklist addKeySet(Ljava/lang/String;Ljava/security/PublicKey;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addKeySet(Ljava/lang/String;Ljava/security/PublicKey;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 560
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 561
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 560
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    .line 562
    return-object p0
.end method

.method public bridge synthetic blacklist addLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addOriginalPackage(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "originalPackage"    # Ljava/lang/String;

    .line 579
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    .line 580
    return-object p0
.end method

.method public bridge synthetic blacklist addOriginalPackage(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addOriginalPackage(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addOverlayable(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 5
    .param p1, "overlayableName"    # Ljava/lang/String;
    .param p2, "actorName"    # Ljava/lang/String;

    .line 585
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 586
    invoke-static {p2}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 585
    invoke-static {v0, p1, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    .line 587
    return-object p0
.end method

.method public blacklist addPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "permission"    # Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 592
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    .line 593
    return-object p0
.end method

.method public bridge synthetic blacklist addPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "permissionGroup"    # Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    .line 598
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    .line 599
    return-object p0
.end method

.method public bridge synthetic blacklist addPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addPreferredActivityFilter(Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "intentInfo"    # Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;

    .line 605
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 606
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    .line 605
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    .line 607
    return-object p0
.end method

.method public bridge synthetic blacklist addPreferredActivityFilter(Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addPreferredActivityFilter(Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addProperty(Landroid/content/pm/PackageManager$Property;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "property"    # Landroid/content/pm/PackageManager$Property;

    .line 612
    if-nez p1, :cond_3

    .line 613
    return-object p0

    .line 615
    :cond_3
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$Property;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    .line 616
    return-object p0
.end method

.method public bridge synthetic blacklist addProperty(Landroid/content/pm/PackageManager$Property;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addProperty(Landroid/content/pm/PackageManager$Property;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addProtectedBroadcast(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "protectedBroadcast"    # Ljava/lang/String;

    .line 621
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 622
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 623
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 622
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    .line 625
    :cond_14
    return-object p0
.end method

.method public bridge synthetic blacklist addProtectedBroadcast(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addProtectedBroadcast(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addProvider(Lcom/android/internal/pm/pkg/component/ParsedProvider;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "parsedProvider"    # Lcom/android/internal/pm/pkg/component/ParsedProvider;

    .line 630
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    .line 631
    invoke-direct {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addMimeGroupsFromComponent(Lcom/android/internal/pm/pkg/component/ParsedComponent;)V

    .line 632
    return-object p0
.end method

.method public bridge synthetic blacklist addProvider(Lcom/android/internal/pm/pkg/component/ParsedProvider;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addProvider(Lcom/android/internal/pm/pkg/component/ParsedProvider;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addQueriesIntent(Landroid/content/Intent;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 637
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    .line 638
    return-object p0
.end method

.method public bridge synthetic blacklist addQueriesIntent(Landroid/content/Intent;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addQueriesIntent(Landroid/content/Intent;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addQueriesPackage(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 643
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 644
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 643
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    .line 645
    return-object p0
.end method

.method public bridge synthetic blacklist addQueriesPackage(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addQueriesPackage(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addQueriesProvider(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "authority"    # Ljava/lang/String;

    .line 650
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    .line 651
    return-object p0
.end method

.method public bridge synthetic blacklist addQueriesProvider(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addQueriesProvider(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addReceiver(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "parsedReceiver"    # Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 656
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    .line 657
    invoke-direct {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addMimeGroupsFromComponent(Lcom/android/internal/pm/pkg/component/ParsedComponent;)V

    .line 658
    return-object p0
.end method

.method public bridge synthetic blacklist addReceiver(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addReceiver(Lcom/android/internal/pm/pkg/component/ParsedActivity;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addReqFeature(Landroid/content/pm/FeatureInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "reqFeature"    # Landroid/content/pm/FeatureInfo;

    .line 663
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    .line 664
    return-object p0
.end method

.method public bridge synthetic blacklist addReqFeature(Landroid/content/pm/FeatureInfo;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addReqFeature(Landroid/content/pm/FeatureInfo;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addService(Lcom/android/internal/pm/pkg/component/ParsedService;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "parsedService"    # Lcom/android/internal/pm/pkg/component/ParsedService;

    .line 669
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    .line 670
    invoke-direct {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addMimeGroupsFromComponent(Lcom/android/internal/pm/pkg/component/ParsedComponent;)V

    .line 671
    return-object p0
.end method

.method public bridge synthetic blacklist addService(Lcom/android/internal/pm/pkg/component/ParsedService;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addService(Lcom/android/internal/pm/pkg/component/ParsedService;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addUsesLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "index"    # I
    .param p2, "libraryName"    # Ljava/lang/String;

    .line 2844
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 2845
    invoke-static {p2}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2844
    invoke-static {v0, p1, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 2846
    return-object p0
.end method

.method public blacklist addUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 676
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 677
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 678
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 680
    :cond_14
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist addUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public final blacklist addUsesNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 685
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 686
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 687
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    .line 689
    :cond_14
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addUsesOptionalLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "index"    # I
    .param p2, "libraryName"    # Ljava/lang/String;

    .line 2837
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 2838
    invoke-static {p2}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2837
    invoke-static {v0, p1, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 2839
    return-object p0
.end method

.method public blacklist addUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 694
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 695
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 696
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 699
    :cond_14
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesOptionalLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesOptionalLibrary(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist addUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public final blacklist addUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 704
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 705
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 706
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 709
    :cond_14
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addUsesPermission(Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "permission"    # Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;

    .line 714
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    .line 718
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 719
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;->getName()Ljava/lang/String;

    move-result-object v1

    .line 718
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    .line 721
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesPermission(Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesPermission(Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addUsesSdkLibrary(Ljava/lang/String;J[Ljava/lang/String;Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 9
    .param p1, "libraryName"    # Ljava/lang/String;
    .param p2, "versionMajor"    # J
    .param p4, "certSha256Digests"    # [Ljava/lang/String;
    .param p5, "usesSdkLibrariesOptional"    # Z

    .line 727
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 728
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 727
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    .line 729
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesVersionsMajor:[J

    const/4 v1, 0x1

    invoke-static {v0, p2, p3, v1}, Lcom/android/internal/util/ArrayUtils;->appendLong([JJZ)[J

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesVersionsMajor:[J

    .line 731
    const-class v0, [Ljava/lang/String;

    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    invoke-static {v0, v2, p4, v1}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    .line 733
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesOptional:[Z

    invoke-static {v0, p5}, Lcom/android/internal/util/ArrayUtils;->appendBoolean([ZZ)[Z

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesOptional:[Z

    .line 735
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesSdkLibrary(Ljava/lang/String;J[Ljava/lang/String;Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual/range {p0 .. p5}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesSdkLibrary(Ljava/lang/String;J[Ljava/lang/String;Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addUsesStaticLibrary(Ljava/lang/String;J[Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 8
    .param p1, "libraryName"    # Ljava/lang/String;
    .param p2, "version"    # J
    .param p4, "certSha256Digests"    # [Ljava/lang/String;

    .line 741
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 742
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 741
    invoke-static {v0, v1}, Lcom/android/internal/util/CollectionUtils;->add(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    .line 743
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesVersions:[J

    const/4 v1, 0x1

    invoke-static {v0, p2, p3, v1}, Lcom/android/internal/util/ArrayUtils;->appendLong([JJZ)[J

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesVersions:[J

    .line 745
    const-class v0, [Ljava/lang/String;

    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    invoke-static {v0, v2, p4, v1}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    .line 747
    return-object p0
.end method

.method public bridge synthetic blacklist addUsesStaticLibrary(Ljava/lang/String;J[Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->addUsesStaticLibrary(Ljava/lang/String;J[Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist asSplit([Ljava/lang/String;[Ljava/lang/String;[ILandroid/util/SparseArray;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 7
    .param p1, "splitNames"    # [Ljava/lang/String;
    .param p2, "splitCodePaths"    # [Ljava/lang/String;
    .param p3, "splitRevisionCodes"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[I",
            "Landroid/util/SparseArray<",
            "[I>;)",
            "Lcom/android/internal/pm/parsing/pkg/PackageImpl;"
        }
    .end annotation

    .line 758
    .local p4, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    .line 759
    iput-object p2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    .line 760
    iput-object p3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    .line 761
    iput-object p4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    .line 763
    array-length v0, p1

    .line 764
    .local v0, "count":I
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    .line 765
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    .line 766
    return-object p0
.end method

.method public bridge synthetic blacklist asSplit([Ljava/lang/String;[Ljava/lang/String;[ILandroid/util/SparseArray;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->asSplit([Ljava/lang/String;[Ljava/lang/String;[ILandroid/util/SparseArray;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method protected blacklist assignDerivedFields()V
    .registers 3

    .line 770
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/storage/StorageManager;->convert(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mStorageUuid:Ljava/util/UUID;

    .line 771
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    invoke-static {v0, v1}, Landroid/content/pm/PackageInfo;->composeLongVersionCode(II)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLongVersionCode:J

    .line 772
    return-void
.end method

.method public blacklist capPermissionPriorities()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5

    .line 3039
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 3040
    .local v0, "size":I
    add-int/lit8 v1, v0, -0x1

    .local v1, "index":I
    :goto_8
    if-ltz v1, :cond_19

    .line 3042
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPriority(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;I)V

    .line 3040
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    .line 3044
    .end local v1    # "index":I
    :cond_19
    return-object p0
.end method

.method public bridge synthetic blacklist capPermissionPriorities()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->capPermissionPriorities()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clearAdoptPermissions()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2

    .line 2906
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2907
    return-object p0
.end method

.method public bridge synthetic blacklist clearAdoptPermissions()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->clearAdoptPermissions()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clearOriginalPackages()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2

    .line 2900
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2901
    return-object p0
.end method

.method public bridge synthetic blacklist clearOriginalPackages()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->clearOriginalPackages()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clearProtectedBroadcasts()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2

    .line 2894
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2895
    return-object p0
.end method

.method public bridge synthetic blacklist clearProtectedBroadcasts()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->clearProtectedBroadcasts()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 3115
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getActivities()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedActivity;",
            ">;"
        }
    .end annotation

    .line 864
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getAdoptPermissions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 870
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getApexSystemServices()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedApexSystemService;",
            ">;"
        }
    .end annotation

    .line 876
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getAppComponentFactory()Ljava/lang/String;
    .registers 2

    .line 882
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->appComponentFactory:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getApplicationClassName()Ljava/lang/String;
    .registers 2

    .line 932
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getAttributions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedAttribution;",
            ">;"
        }
    .end annotation

    .line 888
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getAutoRevokePermissions()I
    .registers 2

    .line 893
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->autoRevokePermissions:I

    return v0
.end method

.method public blacklist getBackupAgentName()Ljava/lang/String;
    .registers 2

    .line 899
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->backupAgentName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getBannerResourceId()I
    .registers 2

    .line 904
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->banner:I

    return v0
.end method

.method public blacklist getBaseApkPath()Ljava/lang/String;
    .registers 2

    .line 910
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getBaseAppDataCredentialProtectedDirForSystemUser()Ljava/lang/String;
    .registers 2

    .line 3655
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppDataCredentialProtectedDirForSystemUser:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getBaseAppDataDeviceProtectedDirForSystemUser()Ljava/lang/String;
    .registers 2

    .line 3659
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppDataDeviceProtectedDirForSystemUser:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getBaseRevisionCode()I
    .registers 2

    .line 915
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->baseRevisionCode:I

    return v0
.end method

.method public blacklist getCategory()I
    .registers 2

    .line 920
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    return v0
.end method

.method public blacklist getClassLoaderName()Ljava/lang/String;
    .registers 2

    .line 926
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->classLoaderName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getCompatibleWidthLimitDp()I
    .registers 2

    .line 937
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compatibleWidthLimitDp:I

    return v0
.end method

.method public blacklist getCompileSdkVersion()I
    .registers 2

    .line 942
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersion:I

    return v0
.end method

.method public blacklist getCompileSdkVersionCodeName()Ljava/lang/String;
    .registers 2

    .line 948
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersionCodeName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getConfigPreferences()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ConfigurationInfo;",
            ">;"
        }
    .end annotation

    .line 954
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getDataExtractionRulesResourceId()I
    .registers 2

    .line 959
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->dataExtractionRules:I

    return v0
.end method

.method public blacklist getDescriptionResourceId()I
    .registers 2

    .line 964
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->descriptionRes:I

    return v0
.end method

.method public blacklist getEmergencyInstaller()Ljava/lang/String;
    .registers 2

    .line 1285
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mEmergencyInstaller:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getFeatureGroups()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/FeatureGroupInfo;",
            ">;"
        }
    .end annotation

    .line 970
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getFullBackupContentResourceId()I
    .registers 2

    .line 975
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->fullBackupContent:I

    return v0
.end method

.method public blacklist getGwpAsanMode()I
    .registers 2

    .line 981
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->gwpAsanMode:I

    return v0
.end method

.method public blacklist getIconResourceId()I
    .registers 2

    .line 986
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    return v0
.end method

.method public blacklist getImplicitPermissions()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 992
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getInstallLocation()I
    .registers 2

    .line 997
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    return v0
.end method

.method public blacklist getInstrumentations()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;",
            ">;"
        }
    .end annotation

    .line 1003
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getKeySetMapping()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/security/PublicKey;",
            ">;>;"
        }
    .end annotation

    .line 1009
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getKnownActivityEmbeddingCerts()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1015
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getLabelResourceId()I
    .registers 2

    .line 1020
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->labelRes:I

    return v0
.end method

.method public blacklist getLargestWidthLimitDp()I
    .registers 2

    .line 1025
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->largestWidthLimitDp:I

    return v0
.end method

.method public blacklist getLibraryNames()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1031
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getLocaleConfigResourceId()I
    .registers 2

    .line 1036
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLocaleConfigRes:I

    return v0
.end method

.method public blacklist getLogoResourceId()I
    .registers 2

    .line 1041
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->logo:I

    return v0
.end method

.method public blacklist getLongVersionCode()J
    .registers 3

    .line 2826
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    invoke-static {v0, v1}, Landroid/content/pm/PackageInfo;->composeLongVersionCode(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getManageSpaceActivityName()Ljava/lang/String;
    .registers 2

    .line 1047
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manageSpaceActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getManifestPackageName()Ljava/lang/String;
    .registers 2

    .line 3458
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manifestPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMaxAspectRatio()F
    .registers 2

    .line 1052
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxAspectRatio:F

    return v0
.end method

.method public blacklist getMaxSdkVersion()I
    .registers 2

    .line 1057
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    return v0
.end method

.method public blacklist getMemtagMode()I
    .registers 2

    .line 1063
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->memtagMode:I

    return v0
.end method

.method public blacklist getMetaData()Landroid/os/Bundle;
    .registers 2

    .line 1069
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->metaData:Landroid/os/Bundle;

    return-object v0
.end method

.method public blacklist getMimeGroups()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1075
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getMinAspectRatio()F
    .registers 2

    .line 1080
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minAspectRatio:F

    return v0
.end method

.method public blacklist getMinExtensionVersions()Landroid/util/SparseIntArray;
    .registers 2

    .line 1086
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minExtensionVersions:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method public blacklist getMinSdkVersion()I
    .registers 2

    .line 1091
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    return v0
.end method

.method public blacklist getNativeHeapZeroInitialized()I
    .registers 2

    .line 1097
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeHeapZeroInitialized:I

    return v0
.end method

.method public blacklist getNativeLibraryDir()Ljava/lang/String;
    .registers 2

    .line 3468
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryDir:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getNativeLibraryRootDir()Ljava/lang/String;
    .registers 2

    .line 3474
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootDir:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getNetworkSecurityConfigResourceId()I
    .registers 2

    .line 1102
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->networkSecurityConfigRes:I

    return v0
.end method

.method public blacklist getNonLocalizedLabel()Ljava/lang/CharSequence;
    .registers 2

    .line 1108
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nonLocalizedLabel:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public blacklist getOriginalPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1114
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getOverlayCategory()Ljava/lang/String;
    .registers 2

    .line 1120
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayCategory:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getOverlayPriority()I
    .registers 2

    .line 1125
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayPriority:I

    return v0
.end method

.method public blacklist getOverlayTarget()Ljava/lang/String;
    .registers 2

    .line 1131
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTarget:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getOverlayTargetOverlayableName()Ljava/lang/String;
    .registers 2

    .line 1137
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTargetOverlayableName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getOverlayables()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1143
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 1149
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPath()Ljava/lang/String;
    .registers 2

    .line 1155
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPermission()Ljava/lang/String;
    .registers 2

    .line 1161
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permission:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPermissionGroups()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;",
            ">;"
        }
    .end annotation

    .line 1167
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getPermissions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedPermission;",
            ">;"
        }
    .end annotation

    .line 1173
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getPreferredActivityFilters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            ">;>;"
        }
    .end annotation

    .line 1179
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getPrimaryCpuAbi()Ljava/lang/String;
    .registers 2

    .line 3485
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->primaryCpuAbi:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getProcessName()Ljava/lang/String;
    .registers 2

    .line 1185
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processName:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processName:Ljava/lang/String;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    :goto_9
    return-object v0
.end method

.method public blacklist getProcesses()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedProcess;",
            ">;"
        }
    .end annotation

    .line 1191
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getProperties()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageManager$Property;",
            ">;"
        }
    .end annotation

    .line 1197
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getProtectedBroadcasts()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1203
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getProviders()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation

    .line 1209
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getQueriesIntents()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .line 1215
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getQueriesPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1221
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getQueriesProviders()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1227
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getReceivers()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedActivity;",
            ">;"
        }
    .end annotation

    .line 1233
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getRequestedFeatures()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/FeatureInfo;",
            ">;"
        }
    .end annotation

    .line 1239
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getRequestedPermissions()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1250
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getRequiredAccountType()Ljava/lang/String;
    .registers 2

    .line 1256
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiredAccountType:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRequiresSmallestWidthDp()I
    .registers 2

    .line 1261
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiresSmallestWidthDp:I

    return v0
.end method

.method public blacklist getResizeableActivity()Ljava/lang/Boolean;
    .registers 2

    .line 1267
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeableActivity:Ljava/lang/Boolean;

    return-object v0
.end method

.method public blacklist getRestrictUpdateHash()[B
    .registers 2

    .line 1273
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictUpdateHash:[B

    return-object v0
.end method

.method public blacklist getRestrictedAccountType()Ljava/lang/String;
    .registers 2

    .line 1279
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictedAccountType:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRoundIconResourceId()I
    .registers 2

    .line 1290
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    return v0
.end method

.method public blacklist getSdkLibVersionMajor()I
    .registers 2

    .line 1301
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibVersionMajor:I

    return v0
.end method

.method public blacklist getSdkLibraryName()Ljava/lang/String;
    .registers 2

    .line 1296
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibraryName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSecondaryCpuAbi()Ljava/lang/String;
    .registers 2

    .line 3491
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryCpuAbi:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSecondaryNativeLibraryDir()Ljava/lang/String;
    .registers 2

    .line 3497
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryNativeLibraryDir:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getServices()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedService;",
            ">;"
        }
    .end annotation

    .line 1307
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getSharedUserId()Ljava/lang/String;
    .registers 2

    .line 1313
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSharedUserLabelResourceId()I
    .registers 2

    .line 1318
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserLabel:I

    return v0
.end method

.method public blacklist getSigningDetails()Landroid/content/pm/SigningDetails;
    .registers 2

    .line 1324
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    return-object v0
.end method

.method public blacklist getSplitClassLoaderNames()[Ljava/lang/String;
    .registers 2

    .line 1330
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object v0, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    :goto_9
    return-object v0
.end method

.method public blacklist getSplitCodePaths()[Ljava/lang/String;
    .registers 2

    .line 1336
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object v0, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    :goto_9
    return-object v0
.end method

.method public blacklist getSplitDependencies()Landroid/util/SparseArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation

    .line 1342
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    if-nez v0, :cond_7

    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->EMPTY_INT_ARRAY_SPARSE_ARRAY:Landroid/util/SparseArray;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    :goto_9
    return-object v0
.end method

.method public blacklist getSplitFlags()[I
    .registers 2

    .line 1348
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    return-object v0
.end method

.method public blacklist getSplitNames()[Ljava/lang/String;
    .registers 2

    .line 1354
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object v0, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    :goto_9
    return-object v0
.end method

.method public blacklist getSplitRevisionCodes()[I
    .registers 2

    .line 1360
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    if-nez v0, :cond_7

    sget-object v0, Llibcore/util/EmptyArray;->INT:[I

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    :goto_9
    return-object v0
.end method

.method public blacklist getSplits()Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/pm/pkg/AndroidPackageSplit;",
            ">;"
        }
    .end annotation

    .line 811
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mSplits:Ljava/util/List;

    if-nez v0, :cond_9e

    .line 812
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 813
    .local v0, "splits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackageSplit;>;"
    new-instance v7, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;

    .line 815
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBaseApkPath()Ljava/lang/String;

    move-result-object v3

    .line 816
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBaseRevisionCode()I

    move-result v4

    .line 817
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->isDeclaredHavingCode()Z

    move-result v1

    const/4 v8, 0x0

    if-eqz v1, :cond_1d

    const/4 v1, 0x4

    move v5, v1

    goto :goto_1e

    :cond_1d
    move v5, v8

    .line 818
    :goto_1e
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getClassLoaderName()Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 813
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 821
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    if-eqz v1, :cond_54

    .line 822
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_2f
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_54

    .line 823
    new-instance v2, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    aget-object v10, v3, v1

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    aget-object v11, v3, v1

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    aget v12, v3, v1

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    aget v13, v3, v1

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    aget-object v14, v3, v1

    move-object v9, v2

    invoke-direct/range {v9 .. v14}, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 822
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 833
    .end local v1    # "index":I
    :cond_54
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    if-eqz v1, :cond_98

    .line 834
    const/4 v1, 0x0

    .restart local v1    # "index":I
    :goto_59
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_98

    .line 835
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 836
    .local v2, "splitIndex":I
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 837
    .local v3, "dependenciesByIndex":[I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 838
    .local v4, "dependencies":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackageSplit;>;"
    array-length v5, v3

    move v6, v8

    :goto_76
    if-ge v6, v5, :cond_88

    aget v7, v3, v6

    .line 840
    .local v7, "dependencyIndex":I
    if-ltz v7, :cond_85

    .line 841
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 838
    .end local v7    # "dependencyIndex":I
    :cond_85
    add-int/lit8 v6, v6, 0x1

    goto :goto_76

    .line 844
    :cond_88
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;

    .line 845
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/internal/pm/pkg/AndroidPackageSplitImpl;->fillDependencies(Ljava/util/List;)V

    .line 834
    .end local v2    # "splitIndex":I
    .end local v3    # "dependenciesByIndex":[I
    .end local v4    # "dependencies":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackageSplit;>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    .line 849
    .end local v1    # "index":I
    :cond_98
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mSplits:Ljava/util/List;

    .line 851
    .end local v0    # "splits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackageSplit;>;"
    :cond_9e
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mSplits:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getStaticSharedLibraryName()Ljava/lang/String;
    .registers 2

    .line 1366
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibraryName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getStaticSharedLibraryVersion()J
    .registers 3

    .line 1371
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibVersion:J

    return-wide v0
.end method

.method public blacklist getStorageUuid()Ljava/util/UUID;
    .registers 2

    .line 1376
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mStorageUuid:Ljava/util/UUID;

    return-object v0
.end method

.method public blacklist getTargetSandboxVersion()I
    .registers 2

    .line 1381
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSandboxVersion:I

    return v0
.end method

.method public blacklist getTargetSdkVersion()I
    .registers 2

    .line 1386
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    return v0
.end method

.method public blacklist getTaskAffinity()Ljava/lang/String;
    .registers 2

    .line 1392
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->taskAffinity:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getThemeResourceId()I
    .registers 2

    .line 1397
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->theme:I

    return v0
.end method

.method public blacklist getUiOptions()I
    .registers 2

    .line 1402
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uiOptions:I

    return v0
.end method

.method public blacklist getUid()I
    .registers 2

    .line 3565
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    return v0
.end method

.method public blacklist getUpgradeKeySets()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1408
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getUsesLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1414
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesLibrariesSorted()[Ljava/lang/String;
    .registers 2

    .line 1420
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesLibrariesSorted:[Ljava/lang/String;

    if-nez v0, :cond_c

    .line 1425
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-static {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortLibraries(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesLibrariesSorted:[Ljava/lang/String;

    .line 1427
    :cond_c
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesLibrariesSorted:[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesNativeLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1433
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesOptionalLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1439
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesOptionalLibrariesSorted()[Ljava/lang/String;
    .registers 2

    .line 1445
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesOptionalLibrariesSorted:[Ljava/lang/String;

    if-nez v0, :cond_c

    .line 1446
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-static {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortLibraries(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesOptionalLibrariesSorted:[Ljava/lang/String;

    .line 1448
    :cond_c
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesOptionalLibrariesSorted:[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesOptionalNativeLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1454
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesPermissions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/pm/pkg/component/ParsedUsesPermission;",
            ">;"
        }
    .end annotation

    .line 1460
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesSdkLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1465
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesSdkLibrariesCertDigests()[[Ljava/lang/String;
    .registers 2

    .line 1478
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesSdkLibrariesOptional()[Z
    .registers 2

    .line 1487
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesOptional:[Z

    return-object v0
.end method

.method public blacklist getUsesSdkLibrariesSorted()[Ljava/lang/String;
    .registers 2

    .line 1470
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesSdkLibrariesSorted:[Ljava/lang/String;

    if-nez v0, :cond_c

    .line 1471
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    invoke-static {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortLibraries(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesSdkLibrariesSorted:[Ljava/lang/String;

    .line 1473
    :cond_c
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesSdkLibrariesSorted:[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesSdkLibrariesVersionsMajor()[J
    .registers 2

    .line 1482
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesVersionsMajor:[J

    return-object v0
.end method

.method public blacklist getUsesStaticLibraries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1493
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getUsesStaticLibrariesCertDigests()[[Ljava/lang/String;
    .registers 2

    .line 1508
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesStaticLibrariesSorted()[Ljava/lang/String;
    .registers 2

    .line 1499
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesStaticLibrariesSorted:[Ljava/lang/String;

    if-nez v0, :cond_c

    .line 1500
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    invoke-static {v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortLibraries(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesStaticLibrariesSorted:[Ljava/lang/String;

    .line 1502
    :cond_c
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mUsesStaticLibrariesSorted:[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUsesStaticLibrariesVersions()[J
    .registers 2

    .line 1514
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesVersions:[J

    return-object v0
.end method

.method public blacklist getVersionCode()I
    .registers 2

    .line 1519
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    return v0
.end method

.method public blacklist getVersionCodeMajor()I
    .registers 2

    .line 1524
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    return v0
.end method

.method public blacklist getVersionName()Ljava/lang/String;
    .registers 2

    .line 1530
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getVolumeUuid()Ljava/lang/String;
    .registers 2

    .line 1536
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getZygotePreloadName()Ljava/lang/String;
    .registers 2

    .line 1542
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->zygotePreloadName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist hasPreserveLegacyExternalStorage()Z
    .registers 3

    .line 1552
    const-wide v0, 0x2000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist hasRequestForegroundServiceExemption()Z
    .registers 3

    .line 1557
    const-wide v0, 0x400000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist hasRequestRawExternalStorageAccess()Ljava/lang/Boolean;
    .registers 2

    .line 1563
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestRawExternalStorageAccess:Ljava/lang/Boolean;

    return-object v0
.end method

.method public blacklist hideAsFinal()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;
    .registers 2

    .line 2750
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mStorageUuid:Ljava/util/UUID;

    if-nez v0, :cond_7

    .line 2751
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->assignDerivedFields()V

    .line 2753
    :cond_7
    invoke-direct {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->assignDerivedFields2()V

    .line 2754
    invoke-direct {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->makeImmutable()V

    .line 2755
    return-object p0
.end method

.method public blacklist hideAsParsed()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 1

    .line 2744
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->assignDerivedFields()V

    .line 2745
    return-object p0
.end method

.method public bridge synthetic blacklist hideAsParsed()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->hideAsParsed()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist is32BitAbiPreferred()Z
    .registers 3

    .line 1827
    const-wide v0, 0x10000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isAllowAudioPlaybackCapture()Z
    .registers 3

    .line 1568
    const-wide v0, 0x80000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isAllowCrossUidActivitySwitchFromBelow()Z
    .registers 2

    .line 1547
    iget-boolean v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mAllowCrossUidActivitySwitchFromBelow:Z

    return v0
.end method

.method public blacklist isAllowNativeHeapPointerTagging()Z
    .registers 3

    .line 1588
    const-wide v0, 0x1000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isAnyDensity()Z
    .registers 3

    .line 1597
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->anyDensity:Ljava/lang/Boolean;

    if-nez v0, :cond_d

    .line 1598
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0

    .line 1601
    :cond_d
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->anyDensity:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist isApex()Z
    .registers 3

    .line 3522
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean2(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isAttributionsUserVisible()Z
    .registers 3

    .line 752
    const-wide v0, 0x800000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isBackupAllowed()Z
    .registers 3

    .line 1573
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isBackupInForeground()Z
    .registers 3

    .line 1606
    const-wide/32 v0, 0x1000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isClearUserDataAllowed()Z
    .registers 3

    .line 1578
    const-wide/16 v0, 0x800

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isClearUserDataOnFailedRestoreAllowed()Z
    .registers 3

    .line 1583
    const-wide/32 v0, 0x40000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isCleartextTrafficAllowed()Z
    .registers 3

    .line 1837
    const-wide/16 v0, 0x2000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isCoreApp()Z
    .registers 3

    .line 3502
    const-wide/high16 v0, 0x10000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isCrossProfile()Z
    .registers 3

    .line 1621
    const-wide v0, 0x80000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isDebuggable()Z
    .registers 3

    .line 1626
    const-wide/16 v0, 0x80

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isDeclaredHavingCode()Z
    .registers 3

    .line 1671
    const-wide/16 v0, 0x200

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isDefaultToDeviceProtectedStorage()Z
    .registers 3

    .line 1631
    const-wide/32 v0, 0x4000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isDirectBootAware()Z
    .registers 3

    .line 1636
    const-wide/32 v0, 0x8000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isEnabled()Z
    .registers 3

    .line 1641
    const-wide v0, 0x100000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isExternalStorage()Z
    .registers 3

    .line 1646
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isExtraLargeScreensSupported()Z
    .registers 3

    .line 1788
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsExtraLargeScreens:Ljava/lang/Boolean;

    if-nez v0, :cond_e

    .line 1789
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0

    .line 1792
    :cond_e
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsExtraLargeScreens:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist isExtractNativeLibrariesRequested()Z
    .registers 3

    .line 1651
    const-wide/32 v0, 0x20000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isFactoryTest()Z
    .registers 3

    .line 3517
    const-wide/high16 v0, 0x40000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isForceQueryable()Z
    .registers 3

    .line 1656
    const-wide v0, 0x40000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isFullBackupOnly()Z
    .registers 3

    .line 1661
    const-wide/16 v0, 0x20

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isGame()Z
    .registers 3

    .line 1666
    const-wide/32 v0, 0x40000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isHardwareAccelerated()Z
    .registers 3

    .line 1611
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isHasDomainUrls()Z
    .registers 3

    .line 1676
    const-wide/32 v0, 0x400000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isIsolatedSplitLoading()Z
    .registers 3

    .line 1686
    const-wide/32 v0, 0x200000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isKillAfterRestoreAllowed()Z
    .registers 3

    .line 1691
    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isLargeHeap()Z
    .registers 3

    .line 1696
    const-wide/16 v0, 0x1000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isLargeScreensSupported()Z
    .registers 3

    .line 1796
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsLargeScreens:Ljava/lang/Boolean;

    if-nez v0, :cond_d

    .line 1797
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0

    .line 1800
    :cond_d
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsLargeScreens:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist isLeavingSharedUser()Z
    .registers 3

    .line 1701
    const-wide/high16 v0, 0x8000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isMultiArch()Z
    .registers 3

    .line 1706
    const-wide/32 v0, 0x10000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isNativeLibraryRootRequiresIsa()Z
    .registers 2

    .line 3479
    iget-boolean v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootRequiresIsa:Z

    return v0
.end method

.method public blacklist isNonSdkApiRequested()Z
    .registers 3

    .line 1842
    const-wide v0, 0x200000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isNormalScreensSupported()Z
    .registers 2

    .line 1804
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsNormalScreens:Ljava/lang/Boolean;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsNormalScreens:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method public blacklist isOdm()Z
    .registers 3

    .line 3552
    const-wide/high16 v0, 0x2000000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isOem()Z
    .registers 3

    .line 3537
    const-wide/high16 v0, 0x400000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isOnBackInvokedCallbackEnabled()Z
    .registers 3

    .line 1711
    const-wide/high16 v0, 0x4000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isOverlayIsStatic()Z
    .registers 3

    .line 1721
    const-wide v0, 0x8000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isPartiallyDirectBootAware()Z
    .registers 3

    .line 1726
    const-wide/32 v0, 0x10000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isPersistent()Z
    .registers 3

    .line 1731
    const-wide/16 v0, 0x40

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isPrivileged()Z
    .registers 3

    .line 3532
    const-wide/high16 v0, 0x200000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isProduct()Z
    .registers 3

    .line 3547
    const-wide/high16 v0, 0x1000000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isProfileable()Z
    .registers 3

    .line 1736
    const-wide v0, 0x200000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public blacklist isProfileableByShell()Z
    .registers 3

    .line 1741
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->isProfileable()Z

    move-result v0

    if-eqz v0, :cond_11

    const-wide/32 v0, 0x800000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0
.end method

.method public blacklist isRequestLegacyExternalStorage()Z
    .registers 3

    .line 1746
    const-wide v0, 0x100000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isRequiredForAllUsers()Z
    .registers 3

    .line 1751
    const-wide v0, 0x4000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isResetEnabledSettingsOnAppDataCleared()Z
    .registers 3

    .line 1756
    const-wide/high16 v0, 0x1000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isResizeable()Z
    .registers 3

    .line 1760
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeable:Ljava/lang/Boolean;

    if-nez v0, :cond_d

    .line 1761
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0

    .line 1764
    :cond_d
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeable:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist isResizeableActivityViaSdkVersion()Z
    .registers 3

    .line 1769
    const-wide/32 v0, 0x20000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isResourceOverlay()Z
    .registers 3

    .line 1716
    const-wide/32 v0, 0x100000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isRestoreAnyVersion()Z
    .registers 3

    .line 1774
    const-wide/16 v0, 0x10

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isRtlSupported()Z
    .registers 3

    .line 1809
    const-wide/16 v0, 0x4000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSaveStateDisallowed()Z
    .registers 3

    .line 1616
    const-wide v0, 0x800000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSdkLibrary()Z
    .registers 3

    .line 1779
    const-wide/high16 v0, 0x2000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSignedWithPlatformKey()Z
    .registers 3

    .line 3557
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSmallScreensSupported()Z
    .registers 3

    .line 1813
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsSmallScreens:Ljava/lang/Boolean;

    if-nez v0, :cond_d

    .line 1814
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0

    .line 1817
    :cond_d
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsSmallScreens:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist isStaticSharedLibrary()Z
    .registers 3

    .line 1784
    const-wide/32 v0, 0x80000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isStub()Z
    .registers 3

    .line 3462
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean2(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSystem()Z
    .registers 3

    .line 3507
    const-wide/high16 v0, 0x20000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isSystemExt()Z
    .registers 3

    .line 3527
    const-wide/high16 v0, 0x100000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isTaskReparentingAllowed()Z
    .registers 3

    .line 1593
    const-wide/16 v0, 0x400

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isTestOnly()Z
    .registers 3

    .line 1822
    const-wide/32 v0, 0x8000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isUpdatableSystem()Z
    .registers 3

    .line 3512
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean2(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isUseEmbeddedDex()Z
    .registers 3

    .line 1832
    const-wide/32 v0, 0x2000000

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isUserDataFragile()Z
    .registers 3

    .line 1681
    const-wide v0, 0x400000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isVendor()Z
    .registers 3

    .line 3542
    const-wide/high16 v0, 0x800000000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isVisibleToInstantApps()Z
    .registers 3

    .line 1847
    const-wide v0, 0x20000000000L

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist isVmSafeMode()Z
    .registers 3

    .line 1852
    const-wide/16 v0, 0x100

    invoke-direct {p0, v0, v1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v0

    return v0
.end method

.method public blacklist markNotActivitiesAsNotExportedIfSingleUser()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 9

    .line 3050
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 3051
    .local v0, "receiversSize":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_7
    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-ge v1, v0, :cond_21

    .line 3052
    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 3053
    .local v4, "receiver":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getFlags()I

    move-result v5

    and-int/2addr v3, v5

    if-eqz v3, :cond_1e

    .line 3054
    invoke-static {v4, v2}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setExported(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 3051
    .end local v4    # "receiver":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 3059
    .end local v1    # "index":I
    :cond_21
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 3060
    .local v1, "servicesSize":I
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_28
    if-ge v4, v1, :cond_3f

    .line 3061
    iget-object v5, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/pm/pkg/component/ParsedService;

    .line 3062
    .local v5, "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    invoke-interface {v5}, Lcom/android/internal/pm/pkg/component/ParsedService;->getFlags()I

    move-result v6

    and-int/2addr v6, v3

    if-eqz v6, :cond_3c

    .line 3063
    invoke-static {v5, v2}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setExported(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 3060
    .end local v5    # "service":Lcom/android/internal/pm/pkg/component/ParsedService;
    :cond_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    .line 3068
    .end local v4    # "index":I
    :cond_3f
    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 3069
    .local v4, "providersSize":I
    const/4 v5, 0x0

    .local v5, "index":I
    :goto_46
    if-ge v5, v4, :cond_5d

    .line 3070
    iget-object v6, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/pm/pkg/component/ParsedProvider;

    .line 3071
    .local v6, "provider":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    invoke-interface {v6}, Lcom/android/internal/pm/pkg/component/ParsedProvider;->getFlags()I

    move-result v7

    and-int/2addr v7, v3

    if-eqz v7, :cond_5a

    .line 3072
    invoke-static {v6, v2}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setExported(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 3069
    .end local v6    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    :cond_5a
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 3076
    .end local v5    # "index":I
    :cond_5d
    return-object p0
.end method

.method public bridge synthetic blacklist markNotActivitiesAsNotExportedIfSingleUser()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->markNotActivitiesAsNotExportedIfSingleUser()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist removePermission(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "index"    # I

    .line 2831
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2832
    return-object p0
.end method

.method public bridge synthetic blacklist removePermission(I)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->removePermission(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist removeUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 2851
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->remove(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    .line 2852
    return-object p0
.end method

.method public bridge synthetic blacklist removeUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->removeUsesLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 2857
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->remove(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    .line 2859
    return-object p0
.end method

.method public bridge synthetic blacklist removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->removeUsesOptionalLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist removeUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "libraryName"    # Ljava/lang/String;

    .line 1856
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/internal/util/CollectionUtils;->remove(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    .line 1858
    return-object p0
.end method

.method public bridge synthetic blacklist removeUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->removeUsesOptionalNativeLibrary(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist set32BitAbiPreferred(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2519
    const-wide v0, 0x10000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist set32BitAbiPreferred(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->set32BitAbiPreferred(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAllComponentsDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 8
    .param p1, "allComponentsDirectBootAware"    # Z

    .line 2962
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 2963
    .local v0, "activitiesSize":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_7
    if-ge v1, v0, :cond_17

    .line 2964
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    invoke-static {v2, p1}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setDirectBootAware(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 2963
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 2968
    .end local v1    # "index":I
    :cond_17
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 2969
    .local v1, "receiversSize":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_1e
    if-ge v2, v1, :cond_2e

    .line 2970
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    invoke-static {v3, p1}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setDirectBootAware(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 2969
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 2974
    .end local v2    # "index":I
    :cond_2e
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 2975
    .local v2, "providersSize":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_35
    if-ge v3, v2, :cond_45

    .line 2976
    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    invoke-static {v4, p1}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setDirectBootAware(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 2975
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 2980
    .end local v3    # "index":I
    :cond_45
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 2981
    .local v3, "servicesSize":I
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_4c
    if-ge v4, v3, :cond_5c

    .line 2982
    iget-object v5, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    invoke-static {v5, p1}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setDirectBootAware(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 2981
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    .line 2986
    .end local v4    # "index":I
    :cond_5c
    return-object p0
.end method

.method public bridge synthetic blacklist setAllComponentsDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAllComponentsDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAllowAudioPlaybackCapture(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1863
    const-wide v0, 0x80000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setAllowAudioPlaybackCapture(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAllowAudioPlaybackCapture(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAllowCrossUidActivitySwitchFromBelow(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .param p1, "value"    # Z

    .line 2209
    iput-boolean p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mAllowCrossUidActivitySwitchFromBelow:Z

    .line 2210
    return-object p0
.end method

.method public blacklist setAllowNativeHeapPointerTagging(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1883
    const-wide v0, 0x1000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setAllowNativeHeapPointerTagging(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAllowNativeHeapPointerTagging(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAnyDensity(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "anyDensity"    # I

    .line 1893
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 1894
    return-object p0

    .line 1897
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->anyDensity:Ljava/lang/Boolean;

    .line 1898
    return-object p0
.end method

.method public bridge synthetic blacklist setAnyDensity(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAnyDensity(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setApex(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "isApex"    # Z

    .line 3599
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean2(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3600
    return-object p0
.end method

.method public bridge synthetic blacklist setApex(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setApex(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAppComponentFactory(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "appComponentFactory"    # Ljava/lang/String;

    .line 1903
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->appComponentFactory:Ljava/lang/String;

    .line 1904
    return-object p0
.end method

.method public bridge synthetic blacklist setAppComponentFactory(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAppComponentFactory(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setApplicationClassName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "className"    # Ljava/lang/String;

    .line 1966
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_8
    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    .line 1967
    return-object p0
.end method

.method public bridge synthetic blacklist setApplicationClassName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setApplicationClassName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setAttributionsAreUserVisible(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 4
    .param p1, "attributionsAreUserVisible"    # Z

    .line 1909
    const-wide v0, 0x800000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 1910
    return-object p0
.end method

.method public blacklist setAutoRevokePermissions(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1915
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->autoRevokePermissions:I

    .line 1916
    return-object p0
.end method

.method public bridge synthetic blacklist setAutoRevokePermissions(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setAutoRevokePermissions(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBackupAgentName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "backupAgentName"    # Ljava/lang/String;

    .line 1921
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->backupAgentName:Ljava/lang/String;

    .line 1922
    return-object p0
.end method

.method public bridge synthetic blacklist setBackupAgentName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBackupAgentName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBackupAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1868
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setBackupAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBackupAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBackupInForeground(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1927
    const-wide/32 v0, 0x1000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setBackupInForeground(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBackupInForeground(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBannerResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1932
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->banner:I

    .line 1933
    return-object p0
.end method

.method public bridge synthetic blacklist setBannerResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBannerResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBaseApkPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "baseApkPath"    # Ljava/lang/String;

    .line 2991
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    .line 2992
    return-object p0
.end method

.method public bridge synthetic blacklist setBaseApkPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBaseApkPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setBaseRevisionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1943
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->baseRevisionCode:I

    .line 1944
    return-object p0
.end method

.method public bridge synthetic blacklist setBaseRevisionCode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBaseRevisionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCategory(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1954
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    .line 1955
    return-object p0
.end method

.method public bridge synthetic blacklist setCategory(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCategory(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setClassLoaderName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "classLoaderName"    # Ljava/lang/String;

    .line 1960
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->classLoaderName:Ljava/lang/String;

    .line 1961
    return-object p0
.end method

.method public bridge synthetic blacklist setClassLoaderName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setClassLoaderName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setClearUserDataAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1873
    const-wide/16 v0, 0x800

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setClearUserDataAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setClearUserDataAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setClearUserDataOnFailedRestoreAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1878
    const-wide/32 v0, 0x40000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setClearUserDataOnFailedRestoreAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setClearUserDataOnFailedRestoreAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCleartextTrafficAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2529
    const-wide/16 v0, 0x2000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setCleartextTrafficAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCleartextTrafficAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCompatibleWidthLimitDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1972
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compatibleWidthLimitDp:I

    .line 1973
    return-object p0
.end method

.method public bridge synthetic blacklist setCompatibleWidthLimitDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCompatibleWidthLimitDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCompileSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1978
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersion:I

    .line 1979
    return-object p0
.end method

.method public bridge synthetic blacklist setCompileSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCompileSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCompileSdkVersionCodeName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .param p1, "compileSdkVersionCodeName"    # Ljava/lang/String;

    .line 1984
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersionCodeName:Ljava/lang/String;

    .line 1985
    return-object p0
.end method

.method public blacklist setCoreApp(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "coreApp"    # Z

    .line 3081
    const-wide/high16 v0, 0x10000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setCoreApp(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCoreApp(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setCrossProfile(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1990
    const-wide v0, 0x80000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setCrossProfile(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setCrossProfile(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDataExtractionRulesResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 1995
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->dataExtractionRules:I

    .line 1996
    return-object p0
.end method

.method public bridge synthetic blacklist setDataExtractionRulesResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDataExtractionRulesResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDebuggable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2001
    const-wide/16 v0, 0x80

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setDebuggable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDebuggable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDeclaredHavingCode(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2054
    const-wide/16 v0, 0x200

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setDeclaredHavingCode(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDeclaredHavingCode(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2882
    const-wide/32 v0, 0x4000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2883
    return-object p0
.end method

.method public bridge synthetic blacklist setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDescriptionResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2006
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->descriptionRes:I

    .line 2007
    return-object p0
.end method

.method public bridge synthetic blacklist setDescriptionResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDescriptionResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2888
    const-wide/32 v0, 0x8000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2889
    return-object p0
.end method

.method public bridge synthetic blacklist setDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setDirectBootAware(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "emergencyInstaller"    # Ljava/lang/String;

    .line 2361
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mEmergencyInstaller:Ljava/lang/String;

    .line 2362
    return-object p0
.end method

.method public bridge synthetic blacklist setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setEmergencyInstaller(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setEnabled(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2012
    const-wide v0, 0x100000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setEnabled(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setEnabled(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2017
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setExtraLargeScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "supportsExtraLargeScreens"    # I

    .line 2433
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 2434
    return-object p0

    .line 2437
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsExtraLargeScreens:Ljava/lang/Boolean;

    .line 2438
    return-object p0
.end method

.method public bridge synthetic blacklist setExtraLargeScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setExtraLargeScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setExtractNativeLibrariesRequested(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2022
    const-wide/32 v0, 0x20000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setExtractNativeLibrariesRequested(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setExtractNativeLibrariesRequested(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setFactoryTest(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3593
    const-wide/high16 v0, 0x40000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3594
    return-object p0
.end method

.method public bridge synthetic blacklist setFactoryTest(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setFactoryTest(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setForceQueryable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2027
    const-wide v0, 0x40000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setForceQueryable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setForceQueryable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setFullBackupContentResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2032
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->fullBackupContent:I

    .line 2033
    return-object p0
.end method

.method public bridge synthetic blacklist setFullBackupContentResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setFullBackupContentResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setFullBackupOnly(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2038
    const-wide/16 v0, 0x20

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setFullBackupOnly(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setFullBackupOnly(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setGame(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2043
    const-wide/32 v0, 0x40000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setGame(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setGame(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setGwpAsanMode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2048
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->gwpAsanMode:I

    .line 2049
    return-object p0
.end method

.method public bridge synthetic blacklist setGwpAsanMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setGwpAsanMode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setHardwareAccelerated(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1938
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setHardwareAccelerated(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setHardwareAccelerated(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setHasDomainUrls(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2059
    const-wide/32 v0, 0x400000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setHasDomainUrls(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setHasDomainUrls(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setIconResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2069
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    .line 2070
    return-object p0
.end method

.method public bridge synthetic blacklist setIconResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setIconResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setInstallLocation(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2075
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    .line 2076
    return-object p0
.end method

.method public bridge synthetic blacklist setInstallLocation(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setInstallLocation(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setIsolatedSplitLoading(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2081
    const-wide/32 v0, 0x200000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setIsolatedSplitLoading(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setIsolatedSplitLoading(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setKillAfterRestoreAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2086
    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setKillAfterRestoreAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setKillAfterRestoreAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setKnownActivityEmbeddingCerts(Ljava/util/Set;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;"
        }
    .end annotation

    .line 2091
    .local p1, "knownEmbeddingCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    .line 2092
    return-object p0
.end method

.method public blacklist setLabelResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2097
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->labelRes:I

    .line 2098
    return-object p0
.end method

.method public bridge synthetic blacklist setLabelResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLabelResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLargeHeap(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2103
    const-wide/16 v0, 0x1000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setLargeHeap(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLargeHeap(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLargeScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "supportsLargeScreens"    # I

    .line 2443
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 2444
    return-object p0

    .line 2447
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsLargeScreens:Ljava/lang/Boolean;

    .line 2448
    return-object p0
.end method

.method public bridge synthetic blacklist setLargeScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLargeScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLargestWidthLimitDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2108
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->largestWidthLimitDp:I

    .line 2109
    return-object p0
.end method

.method public bridge synthetic blacklist setLargestWidthLimitDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLargestWidthLimitDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLeavingSharedUser(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2114
    const-wide/high16 v0, 0x8000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setLeavingSharedUser(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLeavingSharedUser(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLocaleConfigResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2119
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLocaleConfigRes:I

    .line 2120
    return-object p0
.end method

.method public bridge synthetic blacklist setLocaleConfigResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLocaleConfigResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLogoResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2125
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->logo:I

    .line 2126
    return-object p0
.end method

.method public bridge synthetic blacklist setLogoResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setLogoResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setManageSpaceActivityName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "manageSpaceActivityName"    # Ljava/lang/String;

    .line 2131
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manageSpaceActivityName:Ljava/lang/String;

    .line 2132
    return-object p0
.end method

.method public bridge synthetic blacklist setManageSpaceActivityName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setManageSpaceActivityName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMaxAspectRatio(F)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # F

    .line 2137
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxAspectRatio:F

    .line 2138
    return-object p0
.end method

.method public bridge synthetic blacklist setMaxAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMaxAspectRatio(F)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMaxSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2143
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    .line 2144
    return-object p0
.end method

.method public bridge synthetic blacklist setMaxSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMaxSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMemtagMode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2149
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->memtagMode:I

    .line 2150
    return-object p0
.end method

.method public bridge synthetic blacklist setMemtagMode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMemtagMode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMetaData(Landroid/os/Bundle;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Landroid/os/Bundle;

    .line 2155
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->metaData:Landroid/os/Bundle;

    .line 2156
    return-object p0
.end method

.method public bridge synthetic blacklist setMetaData(Landroid/os/Bundle;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMetaData(Landroid/os/Bundle;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMinAspectRatio(F)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # F

    .line 2161
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minAspectRatio:F

    .line 2162
    return-object p0
.end method

.method public bridge synthetic blacklist setMinAspectRatio(F)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMinAspectRatio(F)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMinExtensionVersions(Landroid/util/SparseIntArray;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Landroid/util/SparseIntArray;

    .line 2167
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minExtensionVersions:Landroid/util/SparseIntArray;

    .line 2168
    return-object p0
.end method

.method public bridge synthetic blacklist setMinExtensionVersions(Landroid/util/SparseIntArray;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMinExtensionVersions(Landroid/util/SparseIntArray;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMinSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2173
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    .line 2174
    return-object p0
.end method

.method public bridge synthetic blacklist setMinSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMinSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setMultiArch(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2179
    const-wide/32 v0, 0x10000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setMultiArch(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setMultiArch(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNativeHeapZeroInitialized(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2185
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeHeapZeroInitialized:I

    .line 2186
    return-object p0
.end method

.method public bridge synthetic blacklist setNativeHeapZeroInitialized(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNativeHeapZeroInitialized(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "nativeLibraryDir"    # Ljava/lang/String;

    .line 2997
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryDir:Ljava/lang/String;

    .line 2998
    return-object p0
.end method

.method public bridge synthetic blacklist setNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNativeLibraryRootDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "nativeLibraryRootDir"    # Ljava/lang/String;

    .line 3003
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootDir:Ljava/lang/String;

    .line 3004
    return-object p0
.end method

.method public bridge synthetic blacklist setNativeLibraryRootDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNativeLibraryRootDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNativeLibraryRootRequiresIsa(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Z

    .line 3576
    iput-boolean p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootRequiresIsa:Z

    .line 3577
    return-object p0
.end method

.method public bridge synthetic blacklist setNativeLibraryRootRequiresIsa(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNativeLibraryRootRequiresIsa(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNetworkSecurityConfigResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2191
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->networkSecurityConfigRes:I

    .line 2192
    return-object p0
.end method

.method public bridge synthetic blacklist setNetworkSecurityConfigResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNetworkSecurityConfigResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNonLocalizedLabel(Ljava/lang/CharSequence;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "value"    # Ljava/lang/CharSequence;

    .line 2197
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_c

    :cond_4
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_c
    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 2198
    return-object p0
.end method

.method public bridge synthetic blacklist setNonLocalizedLabel(Ljava/lang/CharSequence;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNonLocalizedLabel(Ljava/lang/CharSequence;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNonSdkApiRequested(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2534
    const-wide v0, 0x200000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setNonSdkApiRequested(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNonSdkApiRequested(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setNormalScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "supportsNormalScreens"    # I

    .line 2453
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 2454
    return-object p0

    .line 2457
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsNormalScreens:Ljava/lang/Boolean;

    .line 2458
    return-object p0
.end method

.method public bridge synthetic blacklist setNormalScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setNormalScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOdm(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3635
    const-wide/high16 v0, 0x2000000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3636
    return-object p0
.end method

.method public bridge synthetic blacklist setOdm(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOdm(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3617
    const-wide/high16 v0, 0x400000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3618
    return-object p0
.end method

.method public bridge synthetic blacklist setOem(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOnBackInvokedCallbackEnabled(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 4
    .param p1, "value"    # Z

    .line 2203
    const-wide/high16 v0, 0x4000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2204
    return-object p0
.end method

.method public blacklist setOverlayCategory(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "overlayCategory"    # Ljava/lang/String;

    .line 2220
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayCategory:Ljava/lang/String;

    .line 2221
    return-object p0
.end method

.method public bridge synthetic blacklist setOverlayCategory(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOverlayCategory(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOverlayIsStatic(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2226
    const-wide v0, 0x8000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setOverlayIsStatic(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOverlayIsStatic(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOverlayPriority(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2231
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayPriority:I

    .line 2232
    return-object p0
.end method

.method public bridge synthetic blacklist setOverlayPriority(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOverlayPriority(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOverlayTarget(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "overlayTarget"    # Ljava/lang/String;

    .line 2237
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTarget:Ljava/lang/String;

    .line 2238
    return-object p0
.end method

.method public bridge synthetic blacklist setOverlayTarget(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOverlayTarget(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setOverlayTargetOverlayableName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "overlayTargetOverlayableName"    # Ljava/lang/String;

    .line 2244
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTargetOverlayableName:Ljava/lang/String;

    .line 2245
    return-object p0
.end method

.method public bridge synthetic blacklist setOverlayTargetOverlayableName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setOverlayTargetOverlayableName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;

    .line 2920
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    .line 2922
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 2923
    .local v0, "permissionsSize":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_d
    if-ge v1, v0, :cond_1f

    .line 2924
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2923
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 2927
    .end local v1    # "index":I
    :cond_1f
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 2928
    .local v1, "permissionGroupsSize":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_26
    if-ge v2, v1, :cond_38

    .line 2929
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2928
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 2932
    .end local v2    # "index":I
    :cond_38
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 2933
    .local v2, "activitiesSize":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_3f
    if-ge v3, v2, :cond_51

    .line 2934
    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v5, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2933
    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    .line 2937
    .end local v3    # "index":I
    :cond_51
    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 2938
    .local v3, "receiversSize":I
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_58
    if-ge v4, v3, :cond_6a

    .line 2939
    iget-object v5, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v6, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2938
    add-int/lit8 v4, v4, 0x1

    goto :goto_58

    .line 2942
    .end local v4    # "index":I
    :cond_6a
    iget-object v4, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 2943
    .local v4, "providersSize":I
    const/4 v5, 0x0

    .local v5, "index":I
    :goto_71
    if-ge v5, v4, :cond_83

    .line 2944
    iget-object v6, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v7, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v6, v7}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2943
    add-int/lit8 v5, v5, 0x1

    goto :goto_71

    .line 2947
    .end local v5    # "index":I
    :cond_83
    iget-object v5, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 2948
    .local v5, "servicesSize":I
    const/4 v6, 0x0

    .local v6, "index":I
    :goto_8a
    if-ge v6, v5, :cond_9c

    .line 2949
    iget-object v7, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v8, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2948
    add-int/lit8 v6, v6, 0x1

    goto :goto_8a

    .line 2952
    .end local v6    # "index":I
    :cond_9c
    iget-object v6, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    .line 2953
    .local v6, "instrumentationsSize":I
    const/4 v7, 0x0

    .local v7, "index":I
    :goto_a3
    if-ge v7, v6, :cond_b5

    .line 2954
    iget-object v8, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/pm/pkg/component/ParsedComponent;

    iget-object v9, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-static {v8, v9}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/internal/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    .line 2953
    add-int/lit8 v7, v7, 0x1

    goto :goto_a3

    .line 2957
    .end local v7    # "index":I
    :cond_b5
    return-object p0
.end method

.method public bridge synthetic blacklist setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPartiallyDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2250
    const-wide/32 v0, 0x10000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setPartiallyDirectBootAware(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPartiallyDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "path"    # Ljava/lang/String;

    .line 2912
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    .line 2913
    return-object p0
.end method

.method public bridge synthetic blacklist setPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPath(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "permission"    # Ljava/lang/String;

    .line 2255
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permission:Ljava/lang/String;

    .line 2256
    return-object p0
.end method

.method public bridge synthetic blacklist setPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPermission(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPersistent(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2876
    const-wide/16 v0, 0x40

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2877
    return-object p0
.end method

.method public bridge synthetic blacklist setPersistent(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPersistent(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setPersistent(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPersistent(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPreserveLegacyExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2261
    const-wide v0, 0x2000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setPreserveLegacyExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPreserveLegacyExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "primaryCpuAbi"    # Ljava/lang/String;

    .line 3009
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->primaryCpuAbi:Ljava/lang/String;

    .line 3010
    return-object p0
.end method

.method public bridge synthetic blacklist setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setPrivileged(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3611
    const-wide/high16 v0, 0x200000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3612
    return-object p0
.end method

.method public bridge synthetic blacklist setPrivileged(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setPrivileged(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setProcessName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "processName"    # Ljava/lang/String;

    .line 2266
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processName:Ljava/lang/String;

    .line 2267
    return-object p0
.end method

.method public bridge synthetic blacklist setProcessName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setProcessName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setProcesses(Ljava/util/Map;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedProcess;",
            ">;)",
            "Lcom/android/internal/pm/parsing/pkg/PackageImpl;"
        }
    .end annotation

    .line 2272
    .local p1, "value":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedProcess;>;"
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    .line 2273
    return-object p0
.end method

.method public bridge synthetic blacklist setProcesses(Ljava/util/Map;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setProcesses(Ljava/util/Map;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setProduct(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3629
    const-wide/high16 v0, 0x1000000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3630
    return-object p0
.end method

.method public bridge synthetic blacklist setProduct(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setProduct(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setProfileable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "value"    # Z

    .line 2278
    xor-int/lit8 v0, p1, 0x1

    const-wide v1, 0x200000000000L

    invoke-direct {p0, v1, v2, v0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setProfileable(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setProfileable(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setProfileableByShell(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2283
    const-wide/32 v0, 0x800000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setProfileableByShell(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setProfileableByShell(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequestForegroundServiceExemption(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2288
    const-wide v0, 0x400000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setRequestForegroundServiceExemption(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequestForegroundServiceExemption(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequestLegacyExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2293
    const-wide v0, 0x100000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setRequestLegacyExternalStorage(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequestLegacyExternalStorage(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequestRawExternalStorageAccess(Ljava/lang/Boolean;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Ljava/lang/Boolean;

    .line 2298
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestRawExternalStorageAccess:Ljava/lang/Boolean;

    .line 2299
    return-object p0
.end method

.method public bridge synthetic blacklist setRequestRawExternalStorageAccess(Ljava/lang/Boolean;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequestRawExternalStorageAccess(Ljava/lang/Boolean;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequiredAccountType(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "requiredAccountType"    # Ljava/lang/String;

    .line 2304
    invoke-static {p1}, Landroid/text/TextUtils;->nullIfEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiredAccountType:Ljava/lang/String;

    .line 2305
    return-object p0
.end method

.method public bridge synthetic blacklist setRequiredAccountType(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequiredAccountType(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequiredForAllUsers(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2310
    const-wide v0, 0x4000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setRequiredForAllUsers(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequiredForAllUsers(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRequiresSmallestWidthDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2315
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiresSmallestWidthDp:I

    .line 2316
    return-object p0
.end method

.method public bridge synthetic blacklist setRequiresSmallestWidthDp(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRequiresSmallestWidthDp(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setResetEnabledSettingsOnAppDataCleared(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 4
    .param p1, "resetEnabledSettingsOnAppDataCleared"    # Z

    .line 2322
    const-wide/high16 v0, 0x1000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 2324
    return-object p0
.end method

.method public blacklist setResizeable(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "resizeable"    # I

    .line 2329
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 2330
    return-object p0

    .line 2333
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeable:Ljava/lang/Boolean;

    .line 2334
    return-object p0
.end method

.method public bridge synthetic blacklist setResizeable(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setResizeable(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setResizeableActivity(Ljava/lang/Boolean;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Ljava/lang/Boolean;

    .line 2339
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeableActivity:Ljava/lang/Boolean;

    .line 2340
    return-object p0
.end method

.method public bridge synthetic blacklist setResizeableActivity(Ljava/lang/Boolean;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setResizeableActivity(Ljava/lang/Boolean;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setResizeableActivityViaSdkVersion(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2345
    const-wide/32 v0, 0x20000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setResizeableActivityViaSdkVersion(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setResizeableActivityViaSdkVersion(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setResourceOverlay(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2215
    const-wide/32 v0, 0x100000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setResourceOverlay(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setResourceOverlay(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRestoreAnyVersion(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2350
    const-wide/16 v0, 0x10

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setRestoreAnyVersion(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRestoreAnyVersion(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public varargs blacklist setRestrictUpdateHash([B)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # [B

    .line 2870
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictUpdateHash:[B

    .line 2871
    return-object p0
.end method

.method public bridge synthetic blacklist setRestrictUpdateHash([B)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRestrictUpdateHash([B)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setRestrictUpdateHash([B)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRestrictUpdateHash([B)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRestrictedAccountType(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "restrictedAccountType"    # Ljava/lang/String;

    .line 2355
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictedAccountType:Ljava/lang/String;

    .line 2356
    return-object p0
.end method

.method public bridge synthetic blacklist setRestrictedAccountType(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRestrictedAccountType(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRoundIconResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2367
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    .line 2368
    return-object p0
.end method

.method public bridge synthetic blacklist setRoundIconResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRoundIconResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setRtlSupported(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2463
    const-wide/16 v0, 0x4000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setRtlSupported(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setRtlSupported(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSaveStateDisallowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1949
    const-wide v0, 0x800000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setSaveStateDisallowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSaveStateDisallowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSdkLibVersionMajor(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "sdkLibVersionMajor"    # I

    .line 2379
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibVersionMajor:I

    .line 2380
    return-object p0
.end method

.method public bridge synthetic blacklist setSdkLibVersionMajor(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSdkLibVersionMajor(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSdkLibrary(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2385
    const-wide/high16 v0, 0x2000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setSdkLibrary(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSdkLibrary(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSdkLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "sdkLibraryName"    # Ljava/lang/String;

    .line 2373
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibraryName:Ljava/lang/String;

    .line 2374
    return-object p0
.end method

.method public bridge synthetic blacklist setSdkLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSdkLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "secondaryCpuAbi"    # Ljava/lang/String;

    .line 3015
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryCpuAbi:Ljava/lang/String;

    .line 3016
    return-object p0
.end method

.method public bridge synthetic blacklist setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSecondaryNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "secondaryNativeLibraryDir"    # Ljava/lang/String;

    .line 3021
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryNativeLibraryDir:Ljava/lang/String;

    .line 3022
    return-object p0
.end method

.method public bridge synthetic blacklist setSecondaryNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSecondaryNativeLibraryDir(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSharedUserId(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "sharedUserId"    # Ljava/lang/String;

    .line 2390
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserId:Ljava/lang/String;

    .line 2391
    return-object p0
.end method

.method public bridge synthetic blacklist setSharedUserId(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSharedUserId(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSharedUserLabelResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2396
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserLabel:I

    .line 2397
    return-object p0
.end method

.method public bridge synthetic blacklist setSharedUserLabelResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSharedUserLabelResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3641
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3642
    return-object p0
.end method

.method public bridge synthetic blacklist setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # Landroid/content/pm/SigningDetails;

    .line 2864
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    .line 2865
    return-object p0
.end method

.method public bridge synthetic blacklist setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSmallScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "supportsSmallScreens"    # I

    .line 2468
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 2469
    return-object p0

    .line 2472
    :cond_4
    if-gez p1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsSmallScreens:Ljava/lang/Boolean;

    .line 2473
    return-object p0
.end method

.method public bridge synthetic blacklist setSmallScreensSupported(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSmallScreensSupported(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSplitClassLoaderName(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "splitIndex"    # I
    .param p2, "classLoaderName"    # Ljava/lang/String;

    .line 2402
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 2403
    return-object p0
.end method

.method public bridge synthetic blacklist setSplitClassLoaderName(ILjava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSplitClassLoaderName(ILjava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSplitCodePaths([Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 6
    .param p1, "splitCodePaths"    # [Ljava/lang/String;

    .line 3027
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    .line 3028
    if-eqz p1, :cond_17

    .line 3029
    array-length v0, p1

    .line 3030
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_6
    if-ge v1, v0, :cond_17

    .line 3031
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    iget-object v3, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    .line 3030
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 3034
    .end local v0    # "size":I
    .end local v1    # "index":I
    :cond_17
    return-object p0
.end method

.method public bridge synthetic blacklist setSplitCodePaths([Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSplitCodePaths([Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSplitHasCode(IZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 5
    .param p1, "splitIndex"    # I
    .param p2, "splitHasCode"    # Z

    .line 2408
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    if-eqz p2, :cond_b

    .line 2409
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    aget v1, v1, p1

    or-int/lit8 v1, v1, 0x4

    goto :goto_11

    .line 2410
    :cond_b
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    aget v1, v1, p1

    and-int/lit8 v1, v1, -0x5

    :goto_11
    aput v1, v0, p1

    .line 2411
    return-object p0
.end method

.method public bridge synthetic blacklist setSplitHasCode(IZ)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSplitHasCode(IZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setStaticSharedLibrary(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2428
    const-wide/32 v0, 0x80000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setStaticSharedLibrary(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setStaticSharedLibrary(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setStaticSharedLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "staticSharedLibraryName"    # Ljava/lang/String;

    .line 2416
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibraryName:Ljava/lang/String;

    .line 2417
    return-object p0
.end method

.method public bridge synthetic blacklist setStaticSharedLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setStaticSharedLibraryName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setStaticSharedLibraryVersion(J)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "value"    # J

    .line 2422
    iput-wide p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibVersion:J

    .line 2423
    return-object p0
.end method

.method public bridge synthetic blacklist setStaticSharedLibraryVersion(J)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setStaticSharedLibraryVersion(J)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setStub(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3570
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean2(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3571
    return-object p0
.end method

.method public bridge synthetic blacklist setStub(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setStub(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSystem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3582
    const-wide/high16 v0, 0x20000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3583
    return-object p0
.end method

.method public bridge synthetic blacklist setSystem(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSystem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setSystemExt(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3605
    const-wide/high16 v0, 0x100000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3606
    return-object p0
.end method

.method public bridge synthetic blacklist setSystemExt(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setSystemExt(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setTargetSandboxVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2478
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSandboxVersion:I

    .line 2479
    return-object p0
.end method

.method public bridge synthetic blacklist setTargetSandboxVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setTargetSandboxVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setTargetSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2484
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    .line 2485
    return-object p0
.end method

.method public bridge synthetic blacklist setTargetSdkVersion(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setTargetSdkVersion(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setTaskAffinity(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "taskAffinity"    # Ljava/lang/String;

    .line 2490
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->taskAffinity:Ljava/lang/String;

    .line 2491
    return-object p0
.end method

.method public bridge synthetic blacklist setTaskAffinity(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setTaskAffinity(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setTaskReparentingAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 1888
    const-wide/16 v0, 0x400

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setTaskReparentingAllowed(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setTaskReparentingAllowed(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setTestOnly(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2496
    const-wide/32 v0, 0x8000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setTestOnly(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setTestOnly(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setThemeResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2501
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->theme:I

    .line 2502
    return-object p0
.end method

.method public bridge synthetic blacklist setThemeResourceId(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setThemeResourceId(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUiOptions(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 2507
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uiOptions:I

    .line 2508
    return-object p0
.end method

.method public bridge synthetic blacklist setUiOptions(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUiOptions(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUid(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "value"    # I

    .line 3647
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    .line 3648
    return-object p0
.end method

.method public bridge synthetic blacklist setUid(I)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUid(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUpdatableSystem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3588
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean2(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setUpdatableSystem(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUpdatableSystem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setUpdatableSystem(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUpdatableSystem(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUpgradeKeySets(Ljava/util/Set;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/internal/pm/parsing/pkg/PackageImpl;"
        }
    .end annotation

    .line 2513
    .local p1, "value":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    .line 2514
    return-object p0
.end method

.method public bridge synthetic blacklist setUpgradeKeySets(Ljava/util/Set;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUpgradeKeySets(Ljava/util/Set;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUseEmbeddedDex(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2524
    const-wide/32 v0, 0x2000000

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setUseEmbeddedDex(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUseEmbeddedDex(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUserDataFragile(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2064
    const-wide v0, 0x400000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setUserDataFragile(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setUserDataFragile(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVendor(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 3623
    const-wide/high16 v0, 0x800000000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    .line 3624
    return-object p0
.end method

.method public bridge synthetic blacklist setVendor(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVendor(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVersionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "versionCode"    # I

    .line 3086
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    .line 3087
    return-object p0
.end method

.method public bridge synthetic blacklist setVersionCode(I)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setVersionCode(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionCode(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVersionCodeMajor(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "versionCodeMajor"    # I

    .line 3092
    iput p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    .line 3093
    return-object p0
.end method

.method public bridge synthetic blacklist setVersionCodeMajor(I)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionCodeMajor(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist setVersionCodeMajor(I)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionCodeMajor(I)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVersionName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "versionName"    # Ljava/lang/String;

    .line 2539
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionName:Ljava/lang/String;

    .line 2540
    return-object p0
.end method

.method public bridge synthetic blacklist setVersionName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVersionName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVisibleToInstantApps(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2545
    const-wide v0, 0x20000000000L

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setVisibleToInstantApps(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVisibleToInstantApps(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVmSafeMode(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 4
    .param p1, "value"    # Z

    .line 2550
    const-wide/16 v0, 0x100

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setBoolean(JZ)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist setVmSafeMode(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVmSafeMode(Z)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3
    .param p1, "volumeUuid"    # Ljava/lang/String;

    .line 2555
    invoke-static {p1}, Landroid/text/TextUtils;->safeIntern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    .line 2556
    return-object p0
.end method

.method public bridge synthetic blacklist setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setVolumeUuid(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setZygotePreloadName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 2
    .param p1, "zygotePreloadName"    # Ljava/lang/String;

    .line 2561
    iput-object p1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->zygotePreloadName:Ljava/lang/String;

    .line 2562
    return-object p0
.end method

.method public bridge synthetic blacklist setZygotePreloadName(Ljava/lang/String;)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->setZygotePreloadName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist sortActivities()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3

    .line 2567
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->ORDER_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2568
    return-object p0
.end method

.method public bridge synthetic blacklist sortActivities()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortActivities()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist sortReceivers()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3

    .line 2573
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->ORDER_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2574
    return-object p0
.end method

.method public bridge synthetic blacklist sortReceivers()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortReceivers()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist sortServices()Lcom/android/internal/pm/parsing/pkg/PackageImpl;
    .registers 3

    .line 2579
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    sget-object v1, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->ORDER_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2580
    return-object p0
.end method

.method public bridge synthetic blacklist sortServices()Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sortServices()Lcom/android/internal/pm/parsing/pkg/PackageImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toAppInfoWithoutState()Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 3098
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->toAppInfoWithoutStateWithoutFlags()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 3099
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoFlags:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 3100
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoPrivateFlags:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->privateFlags:I

    .line 3101
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseAppInfoPrivateFlagsExt:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->privateFlagsExt:I

    .line 3102
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryDir:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 3103
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootDir:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootDir:Ljava/lang/String;

    .line 3104
    iget-boolean v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootRequiresIsa:Z

    iput-boolean v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootRequiresIsa:Z

    .line 3105
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->primaryCpuAbi:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->primaryCpuAbi:Ljava/lang/String;

    .line 3106
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryCpuAbi:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->secondaryCpuAbi:Ljava/lang/String;

    .line 3107
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryNativeLibraryDir:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->secondaryNativeLibraryDir:Ljava/lang/String;

    .line 3108
    const-string v1, ":complete"

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->seInfoUser:Ljava/lang/String;

    .line 3109
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 3110
    return-object v0
.end method

.method public blacklist toAppInfoWithoutStateWithoutFlags()Landroid/content/pm/ApplicationInfo;
    .registers 4

    .line 2584
    new-instance v0, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v0}, Landroid/content/pm/ApplicationInfo;-><init>()V

    .line 2589
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->appComponentFactory:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->appComponentFactory:Ljava/lang/String;

    .line 2590
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->backupAgentName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->backupAgentName:Ljava/lang/String;

    .line 2591
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->banner:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->banner:I

    .line 2592
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->category:I

    .line 2593
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->classLoaderName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->classLoaderName:Ljava/lang/String;

    .line 2594
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    .line 2595
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compatibleWidthLimitDp:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->compatibleWidthLimitDp:I

    .line 2596
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersion:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->compileSdkVersion:I

    .line 2597
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersionCodeName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->compileSdkVersionCodename:Ljava/lang/String;

    .line 2599
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->isCrossProfile()Z

    move-result v1

    iput-boolean v1, v0, Landroid/content/pm/ApplicationInfo;->crossProfile:Z

    .line 2601
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->descriptionRes:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->descriptionRes:I

    .line 2603
    const-wide v1, 0x100000000000L

    invoke-direct {p0, v1, v2}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getBoolean(J)Z

    move-result v1

    iput-boolean v1, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    .line 2605
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->fullBackupContent:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->fullBackupContent:I

    .line 2606
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->dataExtractionRules:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->dataExtractionRulesRes:I

    .line 2610
    nop

    .line 2611
    sget-boolean v1, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    if-eqz v1, :cond_52

    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    if-eqz v1, :cond_52

    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    goto :goto_54

    :cond_52
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    :goto_54
    iput v1, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 2612
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->iconRes:I

    .line 2613
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->roundIconRes:I

    .line 2614
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->installLocation:I

    .line 2615
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->labelRes:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 2616
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->largestWidthLimitDp:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->largestWidthLimitDp:I

    .line 2617
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->logo:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->logo:I

    .line 2618
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manageSpaceActivityName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->manageSpaceActivityName:Ljava/lang/String;

    .line 2619
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxAspectRatio:F

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->maxAspectRatio:F

    .line 2620
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->metaData:Landroid/os/Bundle;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 2621
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minAspectRatio:F

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->minAspectRatio:F

    .line 2622
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->minSdkVersion:I

    .line 2623
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->name:Ljava/lang/String;

    .line 2627
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->networkSecurityConfigRes:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->networkSecurityConfigRes:I

    .line 2628
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nonLocalizedLabel:Ljava/lang/CharSequence;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 2629
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 2630
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permission:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->permission:Ljava/lang/String;

    .line 2632
    invoke-virtual {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->getProcessName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    .line 2633
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiresSmallestWidthDp:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->requiresSmallestWidthDp:I

    .line 2642
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->splitClassLoaderNames:[Ljava/lang/String;

    .line 2643
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    const/4 v2, 0x0

    if-eqz v1, :cond_b5

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_b2

    goto :goto_b5

    .line 2644
    :cond_b2
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    goto :goto_b6

    :cond_b5
    :goto_b5
    move-object v1, v2

    :goto_b6
    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->splitDependencies:Landroid/util/SparseArray;

    .line 2645
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    .line 2646
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mStorageUuid:Ljava/util/UUID;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->storageUuid:Ljava/util/UUID;

    .line 2647
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSandboxVersion:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->targetSandboxVersion:I

    .line 2648
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 2649
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->taskAffinity:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->taskAffinity:Ljava/lang/String;

    .line 2650
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->theme:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->theme:I

    .line 2652
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uiOptions:I

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->uiOptions:I

    .line 2653
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->volumeUuid:Ljava/lang/String;

    .line 2654
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->zygotePreloadName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->zygotePreloadName:Ljava/lang/String;

    .line 2655
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->gwpAsanMode:I

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setGwpAsanMode(I)V

    .line 2656
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->memtagMode:I

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setMemtagMode(I)V

    .line 2657
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeHeapZeroInitialized:I

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setNativeHeapZeroInitialized(I)V

    .line 2658
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestRawExternalStorageAccess:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setRequestRawExternalStorageAccess(Ljava/lang/Boolean;)V

    .line 2659
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setBaseCodePath(Ljava/lang/String;)V

    .line 2660
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setBaseResourcePath(Ljava/lang/String;)V

    .line 2661
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setCodePath(Ljava/lang/String;)V

    .line 2662
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setResourcePath(Ljava/lang/String;)V

    .line 2663
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size([Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_10e

    move-object v1, v2

    goto :goto_110

    :cond_10e
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    :goto_110
    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setSplitCodePaths([Ljava/lang/String;)V

    .line 2664
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size([Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_11c

    goto :goto_11e

    :cond_11c
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    :goto_11e
    invoke-virtual {v0, v2}, Landroid/content/pm/ApplicationInfo;->setSplitResourcePaths([Ljava/lang/String;)V

    .line 2665
    iget-wide v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLongVersionCode:J

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/ApplicationInfo;->setVersionCode(J)V

    .line 2666
    invoke-direct {p0}, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->buildAppClassNamesByProcess()Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setAppClassNamesByProcess(Landroid/util/ArrayMap;)V

    .line 2667
    iget v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLocaleConfigRes:I

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setLocaleConfigRes(I)V

    .line 2668
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13f

    .line 2669
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->setKnownActivityEmbeddingCerts(Ljava/util/Set;)V

    .line 2671
    :cond_13f
    iget-boolean v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mAllowCrossUidActivitySwitchFromBelow:Z

    iput-boolean v1, v0, Landroid/content/pm/ApplicationInfo;->allowCrossUidActivitySwitchFromBelow:Z

    .line 2673
    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 856
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Package{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 857
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 856
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 3120
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsSmallScreens:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3121
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsNormalScreens:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3122
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsLargeScreens:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3123
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->supportsExtraLargeScreens:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3124
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeable:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3125
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->anyDensity:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3126
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3127
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionCodeMajor:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3128
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->baseRevisionCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3129
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3130
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3131
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compileSdkVersionCodeName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3132
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3133
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBaseApkPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3134
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictedAccountType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3135
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiredAccountType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3136
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mEmergencyInstaller:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3137
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTarget:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3138
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayTargetOverlayableName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3139
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayCategory:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3140
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayPriority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3141
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringValueMap:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->overlayables:Ljava/util/Map;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringValueMap;->parcel(Ljava/util/Map;Landroid/os/Parcel;I)V

    .line 3142
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibraryName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3143
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sdkLibVersionMajor:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3144
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibraryName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3145
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->staticSharedLibVersion:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 3146
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->libraryNames:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3147
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesLibraries:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3148
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalLibraries:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3149
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesNativeLibraries:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3150
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesOptionalNativeLibraries:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3152
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibraries:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3153
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesVersions:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 3154
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    const/4 v1, -0x1

    if-nez v0, :cond_d2

    .line 3155
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_e8

    .line 3157
    :cond_d2
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3158
    const/4 v0, 0x0

    .local v0, "index":I
    :goto_d9
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_e8

    .line 3159
    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesStaticLibrariesCertDigests:[[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3158
    add-int/lit8 v0, v0, 0x1

    goto :goto_d9

    .line 3163
    .end local v0    # "index":I
    :cond_e8
    :goto_e8
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v2, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibraries:Ljava/util/List;

    invoke-virtual {v0, v2, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3164
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesVersionsMajor:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 3165
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    if-nez v0, :cond_fc

    .line 3166
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_112

    .line 3168
    :cond_fc
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3169
    const/4 v0, 0x0

    .restart local v0    # "index":I
    :goto_103
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_112

    .line 3170
    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesCertDigests:[[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3169
    add-int/lit8 v0, v0, 0x1

    goto :goto_103

    .line 3173
    .end local v0    # "index":I
    :cond_112
    :goto_112
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesSdkLibrariesOptional:[Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 3175
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserId:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3176
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sharedUserLabel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3177
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->configPreferences:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 3178
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->reqFeatures:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 3179
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->featureGroups:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 3180
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->restrictUpdateHash:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 3181
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->originalPackages:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 3182
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->adoptPermissions:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3183
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestedPermissions:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3184
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->usesPermissions:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3185
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->implicitPermissions:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3186
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->upgradeKeySets:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3187
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->keySetMapping:Ljava/util/Map;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->writeKeySetMapping(Landroid/os/Parcel;Ljava/util/Map;)V

    .line 3188
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->protectedBroadcasts:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3189
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->activities:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3190
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->apexSystemServices:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3191
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->receivers:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3192
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->services:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3193
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->providers:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3194
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->attributions:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3195
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissions:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3196
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permissionGroups:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3197
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->instrumentations:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->writeParcelableList(Landroid/os/Parcel;Ljava/util/List;)V

    .line 3198
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForIntentInfoPairs:Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->preferredActivityFilters:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils$StringPairListParceler;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3199
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processes:Ljava/util/Map;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 3200
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->metaData:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 3201
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->volumeUuid:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3202
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->signingDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 3203
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3204
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesIntents:Ljava/util/List;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 3205
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringList:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesPackages:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringList;->parcel(Ljava/util/List;Landroid/os/Parcel;I)V

    .line 3206
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->queriesProviders:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3207
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->appComponentFactory:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3208
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->backupAgentName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3209
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->banner:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3210
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->category:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3211
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->classLoaderName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3212
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->className:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3213
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->compatibleWidthLimitDp:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3214
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->descriptionRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3215
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->fullBackupContent:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3216
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->dataExtractionRules:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3217
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->iconRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3218
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->installLocation:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3219
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->labelRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3220
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->largestWidthLimitDp:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3221
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->logo:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3222
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manageSpaceActivityName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3223
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxAspectRatio:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 3224
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minAspectRatio:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 3225
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minSdkVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3226
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->maxSdkVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3227
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->networkSecurityConfigRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3228
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nonLocalizedLabel:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeCharSequence(Ljava/lang/CharSequence;)V

    .line 3229
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->permission:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3230
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->processName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3231
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requiresSmallestWidthDp:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3232
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->roundIconRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3233
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSandboxVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3234
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->targetSdkVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3235
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->taskAffinity:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3236
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->theme:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3237
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uiOptions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3238
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->zygotePreloadName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3239
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitClassLoaderNames:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3240
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitCodePaths:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3241
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitDependencies:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSparseArray(Landroid/util/SparseArray;)V

    .line 3242
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitFlags:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 3243
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitNames:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3244
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->splitRevisionCodes:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 3245
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->resizeableActivity:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3246
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->autoRevokePermissions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3247
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mimeGroups:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3248
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->gwpAsanMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3249
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->minExtensionVersions:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSparseIntArray(Landroid/util/SparseIntArray;)V

    .line 3250
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mProperties:Ljava/util/Map;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 3251
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->memtagMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3252
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeHeapZeroInitialized:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3253
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForBoolean:Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->requestRawExternalStorageAccess:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForBoolean;->parcel(Ljava/lang/Boolean;Landroid/os/Parcel;I)V

    .line 3254
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mLocaleConfigRes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3255
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForStringSet:Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mKnownActivityEmbeddingCerts:Ljava/util/Set;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForStringSet;->parcel(Ljava/util/Set;Landroid/os/Parcel;I)V

    .line 3256
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->manifestPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3257
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3258
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootDir:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3259
    iget-boolean v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->nativeLibraryRootRequiresIsa:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3260
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->primaryCpuAbi:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3261
    sget-object v0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->sForInternedString:Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;

    iget-object v1, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryCpuAbi:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/util/Parcelling$BuiltIn$ForInternedString;->parcel(Ljava/lang/String;Landroid/os/Parcel;I)V

    .line 3262
    iget-object v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->secondaryNativeLibraryDir:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3263
    iget v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->uid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3264
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 3265
    iget-wide v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mBooleans2:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 3266
    iget-boolean v0, p0, Lcom/android/internal/pm/parsing/pkg/PackageImpl;->mAllowCrossUidActivitySwitchFromBelow:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3267
    return-void
.end method
