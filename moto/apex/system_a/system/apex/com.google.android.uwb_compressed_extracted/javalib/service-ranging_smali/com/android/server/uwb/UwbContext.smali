.class public Lcom/android/server/uwb/UwbContext;
.super Landroid/content/ContextWrapper;
.source "UwbContext.java"


# static fields
.field private static final UWB_APEX_PATH:Ljava/lang/String;


# instance fields
.field private mUwbAssetsFromApk:Landroid/content/res/AssetManager;

.field private mUwbOverlayApkPkgName:Ljava/lang/String;

.field private mUwbResourcesFromApk:Landroid/content/res/Resources;

.field private mUwbThemeFromApk:Landroid/content/res/Resources$Theme;


# direct methods
.method public static synthetic $r8$lambda$69P-9MgFzLAvfwlbTwMzl3jkjik(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 1

    .line 98
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$XVR6spHM95uL1_xXiSzuAvn5I-Y(Landroid/content/pm/ResolveInfo;)Z
    .registers 1

    .line 85
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {p0}, Lcom/android/server/uwb/UwbContext;->isAppInUwbApex(Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 51
    new-instance v0, Ljava/io/File;

    const-string v1, "/apex"

    const-string v2, "com.android.uwb"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbContext;->UWB_APEX_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 62
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private getResourcesApkContext()Landroid/content/Context;
    .registers 5

    .line 117
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbContext;->getUwbOverlayApkPkgName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 118
    const-string v2, "UwbContext"

    if-nez v0, :cond_f

    .line 119
    const-string p0, "Failed to get Uwb overlay APK package name"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_f
    const/4 v3, 0x0

    .line 124
    :try_start_10
    invoke-virtual {p0, v0, v3}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0
    :try_end_14
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    .line 126
    const-string v0, "Failed to load resources"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static isAppInUwbApex(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 70
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    sget-object v0, Lcom/android/server/uwb/UwbContext;->UWB_APEX_PATH:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getAssets()Landroid/content/res/AssetManager;
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbAssetsFromApk:Landroid/content/res/AssetManager;

    if-nez v0, :cond_10

    .line 137
    invoke-direct {p0}, Lcom/android/server/uwb/UwbContext;->getResourcesApkContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 139
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbAssetsFromApk:Landroid/content/res/AssetManager;

    .line 142
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/UwbContext;->mUwbAssetsFromApk:Landroid/content/res/AssetManager;

    return-object p0
.end method

.method public getResources()Landroid/content/res/Resources;
    .registers 2

    .line 150
    iget-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbResourcesFromApk:Landroid/content/res/Resources;

    if-nez v0, :cond_10

    .line 151
    invoke-direct {p0}, Lcom/android/server/uwb/UwbContext;->getResourcesApkContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 153
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbResourcesFromApk:Landroid/content/res/Resources;

    .line 156
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/UwbContext;->mUwbResourcesFromApk:Landroid/content/res/Resources;

    return-object p0
.end method

.method public getTheme()Landroid/content/res/Resources$Theme;
    .registers 2

    .line 164
    iget-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbThemeFromApk:Landroid/content/res/Resources$Theme;

    if-nez v0, :cond_10

    .line 165
    invoke-direct {p0}, Lcom/android/server/uwb/UwbContext;->getResourcesApkContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 167
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbThemeFromApk:Landroid/content/res/Resources$Theme;

    .line 170
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/UwbContext;->mUwbThemeFromApk:Landroid/content/res/Resources$Theme;

    return-object p0
.end method

.method public getUwbOverlayApkPkgName()Ljava/lang/String;
    .registers 7

    .line 75
    iget-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 79
    :cond_5
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.server.uwb.intent.action.SERVICE_UWB_RESOURCES_APK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v2, 0x100200

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 84
    new-instance v1, Lcom/android/server/uwb/UwbContext$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/uwb/UwbContext$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 87
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, "UwbContext"

    if-eqz v1, :cond_33

    .line 89
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    const-string v0, "Attempted to fetch resources before Uwb Resources APK is loaded!"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_33
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_64

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Found > 1 APK that can resolve Uwb Resources APK intent: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/uwb/UwbContext$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/android/server/uwb/UwbContext$$ExternalSyntheticLambda1;-><init>()V

    .line 98
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    const-string v5, ", "

    .line 99
    invoke-static {v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_64
    const/4 v1, 0x0

    .line 103
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 104
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Found Uwb Resources APK at: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v4, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v3, :cond_b1

    .line 108
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Uwb resources APK disabled, state: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". Trying to re-enable"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V

    .line 113
    :cond_b1
    iget-object p0, p0, Lcom/android/server/uwb/UwbContext;->mUwbOverlayApkPkgName:Ljava/lang/String;

    return-object p0
.end method
