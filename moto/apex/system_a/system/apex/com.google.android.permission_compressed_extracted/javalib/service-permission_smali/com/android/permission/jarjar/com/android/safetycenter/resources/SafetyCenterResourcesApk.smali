.class public final Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;
.super Ljava/lang/Object;
.source "SafetyCenterResourcesApk.java"


# static fields
.field private static final APEX_MODULE_PATH:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFlags:I

.field private final mResourcesApkAction:Ljava/lang/String;

.field private mResourcesApkContext:Landroid/content/Context;

.field private final mResourcesApkPath:Ljava/lang/String;

.field private final mShouldFallbackIfNamedResourceNotFound:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 63
    new-instance v0, Ljava/io/File;

    const-string v1, "/apex"

    const-string v2, "com.android.permission"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->APEX_MODULE_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x1

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 7

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mContext:Landroid/content/Context;

    .line 111
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkAction:Ljava/lang/String;

    .line 112
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkPath:Ljava/lang/String;

    .line 113
    iput p4, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mFlags:I

    .line 114
    iput-boolean p5, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mShouldFallbackIfNamedResourceNotFound:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Z)V
    .registers 9

    .line 95
    sget-object v3, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->APEX_MODULE_PATH:Ljava/lang/String;

    const/high16 v4, 0x100000

    const-string v2, "com.android.safetycenter.intent.action.SAFETY_CENTER_RESOURCES_APK"

    move-object v0, p0

    move-object v1, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static forTests(Landroid/content/Context;)Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;
    .registers 3

    .line 120
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

.method private getPackageContext(Ljava/lang/String;)Landroid/content/Context;
    .registers 4

    .line 204
    :try_start_0
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0
    :try_end_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to load package context for: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SafetyCenterResApk"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getResId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 360
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private getResId(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    .line 349
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 337
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_7

    return v0

    .line 341
    :cond_7
    iget-boolean p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mShouldFallbackIfNamedResourceNotFound:Z

    if-eqz p0, :cond_2c

    .line 344
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Named "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " resource: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterResApk"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 342
    :cond_2c
    new-instance p0, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {p0}, Landroid/content/res/Resources$NotFoundException;-><init>()V

    throw p0
.end method

.method private loadResourcesApkContext()Landroid/content/Context;
    .registers 9

    .line 158
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mContext:Landroid/content/Context;

    .line 159
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkAction:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mFlags:I

    .line 160
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 162
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "SafetyCenterResApk"

    if-le v1, v2, :cond_47

    .line 164
    const-string v1, "Found > 1 APK that can resolve Safety Center resources APK intent:"

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    move v2, v3

    :goto_27
    if-ge v2, v1, :cond_47

    .line 167
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 168
    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    filled-new-array {v6, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 170
    const-string v6, "- pkg:%s at:%s"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 168
    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    .line 179
    :cond_47
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    :goto_4b
    const/4 v2, 0x0

    if-ge v3, v1, :cond_65

    .line 181
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 182
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkPath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_66

    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    :cond_65
    move-object v5, v2

    :cond_66
    if-nez v5, :cond_73

    .line 192
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    const-string v0, "Could not find Safety Center resources APK"

    invoke-static {v4, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2

    .line 196
    :cond_73
    iget-object v0, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Found Safety Center resources APK at: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getPackageContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getColorByName(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    .line 329
    const-string v0, "color"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 333
    :cond_a
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 144
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkContext:Landroid/content/Context;

    if-eqz v0, :cond_5

    return-object v0

    .line 148
    :cond_5
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->loadResourcesApkContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkContext:Landroid/content/Context;

    if-eqz v0, :cond_e

    return-object v0

    .line 150
    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Resources APK context not found"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getIconByDrawableName(Ljava/lang/String;)Landroid/graphics/drawable/Icon;
    .registers 3

    .line 313
    const-string v0, "drawable"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 317
    :cond_a
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object p0

    return-object p0
.end method

.method public getOptionalString(I)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 279
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOptionalStringByName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 285
    const-string v0, "string"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResources()Landroid/content/res/Resources;
    .registers 1

    .line 213
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public getSafetyCenterConfig()Ljava/io/InputStream;
    .registers 2

    .line 222
    const-string v0, "safety_center_config"

    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getSafetyCenterConfig(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method getSafetyCenterConfig(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 3

    .line 228
    const-string v0, "raw"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 232
    :cond_a
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public getString(I)Ljava/lang/String;
    .registers 2

    .line 237
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public varargs getString(I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 242
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStringByName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 252
    const-string v0, "string"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_b

    .line 254
    const-string p0, ""

    return-object p0

    .line 256
    :cond_b
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public varargs getStringByName(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 261
    const-string v0, "string"

    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResIdAndMaybeThrowIfNull(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_b

    .line 263
    const-string p0, ""

    return-object p0

    .line 265
    :cond_b
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public init()Z
    .registers 2

    .line 134
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->loadResourcesApkContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->mResourcesApkContext:Landroid/content/Context;

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method
