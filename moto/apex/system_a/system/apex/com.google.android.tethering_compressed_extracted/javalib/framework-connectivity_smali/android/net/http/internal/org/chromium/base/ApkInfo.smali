.class public final Landroid/net/http/internal/org/chromium/base/ApkInfo;
.super Ljava/lang/Object;
.source "ApkInfo.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android::apk_info"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist CREATION_LOCK:Ljava/lang/Object;

.field private static final blacklist TAG:Ljava/lang/String; = "ApkInfo"

.field private static blacklist sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

.field private static blacklist sHostSigningCertSha256:Ljava/lang/String;

.field private static blacklist sInitialized:Z

.field private static volatile blacklist sInstance:Landroid/net/http/internal/org/chromium/base/ApkInfo;


# instance fields
.field private final blacklist mBrowserApplicationInfo:Landroid/content/pm/ApplicationInfo;

.field private final blacklist mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 33
    nop

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->CREATION_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 19

    .line 187
    move-object/from16 v1, p0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 188
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInitialized:Z

    .line 189
    new-instance v2, Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-direct {v2}, Landroid/net/http/internal/org/chromium/base/IApkInfo;-><init>()V

    iput-object v2, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    .line 190
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 191
    .local v2, "appContext":Landroid/content/Context;
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 192
    .local v3, "appContextPackageName":Ljava/lang/String;
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 194
    .local v4, "pm":Landroid/content/pm/PackageManager;
    const/4 v5, 0x0

    .line 195
    .local v5, "providedHostPackageName":Ljava/lang/String;
    const/4 v6, 0x0

    .line 196
    .local v6, "providedHostPackageLabel":Ljava/lang/String;
    const/4 v7, 0x0

    .line 197
    .local v7, "providedPackageName":Ljava/lang/String;
    const/4 v8, 0x0

    .line 198
    .local v8, "providedPackageVersionName":Ljava/lang/String;
    const/4 v9, 0x0

    .line 199
    .local v9, "providedHostVersionCode":Ljava/lang/Long;
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    sget-wide v11, Landroid/net/http/internal/org/chromium/build/BuildConfig;->VERSION_CODE:J

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionCode:Ljava/lang/String;

    .line 204
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->isInitialized()Z

    move-result v10

    if-eqz v10, :cond_5d

    .line 205
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getInstance()Landroid/net/http/internal/org/chromium/base/CommandLine;

    move-result-object v10

    .line 206
    .local v10, "commandLine":Landroid/net/http/internal/org/chromium/base/CommandLine;
    const-string v11, "host-package-name"

    invoke-virtual {v10, v11}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 207
    const-string v11, "host-package-label"

    invoke-virtual {v10, v11}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 208
    const-string v11, "package-name"

    invoke-virtual {v10, v11}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 209
    nop

    .line 210
    const-string v11, "package-version-name"

    invoke-virtual {v10, v11}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 212
    const-string v11, "host-version-code"

    invoke-virtual {v10, v11}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 214
    .local v11, "flagValue":Ljava/lang/String;
    if-eqz v11, :cond_5d

    .line 215
    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 219
    .end local v10    # "commandLine":Landroid/net/http/internal/org/chromium/base/CommandLine;
    .end local v11    # "flagValue":Ljava/lang/String;
    :cond_5d
    if-eqz v5, :cond_69

    if-eqz v6, :cond_69

    if-eqz v9, :cond_69

    if-eqz v7, :cond_69

    if-eqz v8, :cond_69

    move v11, v0

    goto :goto_6a

    :cond_69
    const/4 v11, 0x0

    .line 229
    .local v11, "hostInformationProvided":Z
    :goto_6a
    move-object v12, v3

    .line 230
    .local v12, "appInstalledPackageName":Ljava/lang/String;
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v13

    .line 231
    .local v13, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v14, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget v15, v13, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v15, v15, 0x2

    if-eqz v15, :cond_78

    goto :goto_79

    :cond_78
    const/4 v0, 0x0

    :goto_79
    iput-boolean v0, v14, Landroid/net/http/internal/org/chromium/base/IApkInfo;->isDebugApp:Z

    .line 233
    if-eqz v11, :cond_b5

    .line 234
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v5}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageName:Ljava/lang/String;

    .line 235
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v6}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageLabel:Ljava/lang/String;

    .line 236
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v9}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostVersionCode:Ljava/lang/String;

    .line 237
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v8}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionName:Ljava/lang/String;

    .line 238
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v7}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageName:Ljava/lang/String;

    .line 239
    iput-object v13, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mBrowserApplicationInfo:Landroid/content/pm/ApplicationInfo;

    goto/16 :goto_15a

    .line 244
    :cond_b5
    move-object v0, v12

    .line 252
    .local v0, "sdkQualifiedName":Ljava/lang/String;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->isSdkSandboxProcess()Z

    move-result v14

    if-eqz v14, :cond_f1

    .line 253
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v14

    add-int/lit16 v14, v14, -0x2710

    .line 254
    .local v14, "hostId":I
    invoke-virtual {v4, v14}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v15

    .line 256
    .local v15, "packageNames":[Ljava/lang/String;
    if-eqz v15, :cond_ec

    const/16 v16, 0x0

    array-length v10, v15

    if-lez v10, :cond_e9

    .line 260
    aget-object v12, v15, v16

    .line 261
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v17, v0

    .end local v0    # "sdkQualifiedName":Ljava/lang/String;
    .local v17, "sdkQualifiedName":Ljava/lang/String;
    const-string v0, ":"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v17    # "sdkQualifiedName":Ljava/lang/String;
    .restart local v0    # "sdkQualifiedName":Ljava/lang/String;
    goto :goto_f7

    .line 256
    :cond_e9
    move-object/from16 v17, v0

    goto :goto_f0

    :cond_ec
    move-object/from16 v17, v0

    const/16 v16, 0x0

    .end local v0    # "sdkQualifiedName":Ljava/lang/String;
    .restart local v17    # "sdkQualifiedName":Ljava/lang/String;
    :goto_f0
    goto :goto_f5

    .line 252
    .end local v14    # "hostId":I
    .end local v15    # "packageNames":[Ljava/lang/String;
    .end local v17    # "sdkQualifiedName":Ljava/lang/String;
    .restart local v0    # "sdkQualifiedName":Ljava/lang/String;
    :cond_f1
    move-object/from16 v17, v0

    const/16 v16, 0x0

    .line 265
    .end local v0    # "sdkQualifiedName":Ljava/lang/String;
    .restart local v17    # "sdkQualifiedName":Ljava/lang/String;
    :goto_f5
    move-object/from16 v0, v17

    .end local v17    # "sdkQualifiedName":Ljava/lang/String;
    .restart local v0    # "sdkQualifiedName":Ljava/lang/String;
    :goto_f7
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iput-object v0, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageName:Ljava/lang/String;

    .line 266
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-virtual {v4, v13}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-static {v14}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageLabel:Ljava/lang/String;

    .line 268
    sget-object v10, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    if-eqz v10, :cond_142

    .line 269
    nop

    .line 270
    move/from16 v10, v16

    invoke-static {v12, v10}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10

    invoke-static {v10}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    .line 271
    .local v10, "pi":Landroid/content/pm/PackageInfo;
    iget-object v14, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v10}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->packageVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostVersionCode:Ljava/lang/String;

    .line 272
    iget-object v14, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    sget-object v15, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v15, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v15, v14, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageName:Ljava/lang/String;

    .line 273
    iget-object v14, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    sget-object v15, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v15, v15, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v15}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionName:Ljava/lang/String;

    .line 274
    sget-object v14, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v14, v14, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object v14, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mBrowserApplicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 275
    const/4 v14, 0x0

    sput-object v14, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    .line 276
    .end local v10    # "pi":Landroid/content/pm/PackageInfo;
    goto :goto_15a

    .line 277
    :cond_142
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iput-object v3, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageName:Ljava/lang/String;

    .line 278
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    sget-wide v14, Landroid/net/http/internal/org/chromium/build/BuildConfig;->VERSION_CODE:J

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostVersionCode:Ljava/lang/String;

    .line 279
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->getProductVersion()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v10, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionName:Ljava/lang/String;

    .line 280
    iput-object v13, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mBrowserApplicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 283
    .end local v0    # "sdkQualifiedName":Ljava/lang/String;
    :goto_15a
    nop

    .line 285
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    .line 286
    invoke-virtual {v4, v12}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->installerPackageName:Ljava/lang/String;

    .line 288
    const-string v10, "Not Enabled"

    .line 290
    .local v10, "currentResourcesVersion":Ljava/lang/String;
    sget v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->R_STRING_PRODUCT_VERSION:I

    if-eqz v0, :cond_17c

    .line 297
    :try_start_16d
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v14, Landroid/net/http/internal/org/chromium/build/BuildConfig;->R_STRING_PRODUCT_VERSION:I

    .line 298
    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_177
    .catch Ljava/lang/Exception; {:try_start_16d .. :try_end_177} :catch_179

    move-object v10, v0

    .line 301
    goto :goto_17c

    .line 299
    :catch_179
    move-exception v0

    .line 300
    .local v0, "e":Ljava/lang/Exception;
    const-string v10, "Not found"

    .line 303
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_17c
    :goto_17c
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iput-object v10, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->resourcesVersion:Ljava/lang/String;

    .line 307
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget v14, v13, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iput v14, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->targetSdkVersion:I

    .line 308
    return-void
.end method

.method public static blacklist getAidlInfo()Landroid/net/http/internal/org/chromium/base/IApkInfo;
    .registers 1

    .line 80
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    return-object v0
.end method

.method public static blacklist getHostPackageLabel()Ljava/lang/String;
    .registers 1

    .line 92
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageLabel:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getHostPackageName()Ljava/lang/String;
    .registers 1

    .line 84
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getHostSigningCertSha256()Ljava/lang/String;
    .registers 4

    .line 312
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->CREATION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_3
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sHostSigningCertSha256:Ljava/lang/String;

    .line 316
    .local v1, "ret":Ljava/lang/String;
    if-nez v1, :cond_18

    .line 318
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getHostPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->computeCertSignatureSha256ForPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 319
    .local v2, "certificate":Ljava/lang/String;
    if-nez v2, :cond_14

    const-string v3, ""

    goto :goto_15

    :cond_14
    move-object v3, v2

    :goto_15
    move-object v1, v3

    .line 320
    sput-object v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sHostSigningCertSha256:Ljava/lang/String;

    .line 322
    .end local v2    # "certificate":Ljava/lang/String;
    :cond_18
    monitor-exit v0

    return-object v1

    .line 323
    .end local v1    # "ret":Ljava/lang/String;
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public static blacklist getHostVersionCode()Ljava/lang/String;
    .registers 1

    .line 88
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getInstallerPackageName()Ljava/lang/String;
    .registers 1

    .line 108
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->installerPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;
    .registers 2

    .line 154
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_FOR_TEST:Z

    if-eqz v0, :cond_a

    .line 155
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ApkInfo;-><init>()V

    return-object v0

    .line 158
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/ApkInfo;

    if-nez v0, :cond_21

    .line 159
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->CREATION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_11
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/ApkInfo;

    if-nez v1, :cond_1c

    .line 161
    new-instance v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/ApkInfo;-><init>()V

    sput-object v1, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/ApkInfo;

    .line 163
    :cond_1c
    monitor-exit v0

    goto :goto_21

    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_1e

    throw v1

    .line 165
    :cond_21
    :goto_21
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/ApkInfo;

    return-object v0
.end method

.method public static blacklist getPackageName()Ljava/lang/String;
    .registers 1

    .line 96
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getPackageVersionCode()Ljava/lang/String;
    .registers 1

    .line 100
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getPackageVersionName()Ljava/lang/String;
    .registers 1

    .line 104
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionName:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getResourcesVersion()Ljava/lang/String;
    .registers 1

    .line 112
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->resourcesVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist isDebugAndroidOrApp()Z
    .registers 1

    .line 124
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->isDebugAndroid()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->isDebugApp()Z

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

.method public static blacklist isDebugApp()Z
    .registers 1

    .line 116
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->isDebugApp:Z

    return v0
.end method

.method public static blacklist isInitializedForTesting()Z
    .registers 1

    .line 148
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sInitialized:Z

    return v0
.end method

.method private static blacklist nativeReadyForFields()V
    .registers 1

    .line 61
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/ApkInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mIApkInfo:Landroid/net/http/internal/org/chromium/base/IApkInfo;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sendToNative(Landroid/net/http/internal/org/chromium/base/IApkInfo;)V

    .line 62
    return-void
.end method

.method private static blacklist nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 2
    .param p0, "seq"    # Ljava/lang/CharSequence;

    .line 184
    if-nez p0, :cond_5

    const-string v0, ""

    goto :goto_9

    :cond_5
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method public static blacklist sendToNative(Landroid/net/http/internal/org/chromium/base/IApkInfo;)V
    .registers 12
    .param p0, "info"    # Landroid/net/http/internal/org/chromium/base/IApkInfo;

    .line 65
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;->get()Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageName:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostVersionCode:Ljava/lang/String;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->hostPackageLabel:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionCode:Ljava/lang/String;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageVersionName:Ljava/lang/String;

    iget-object v6, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->packageName:Ljava/lang/String;

    iget-object v7, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->resourcesVersion:Ljava/lang/String;

    iget-object v8, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->installerPackageName:Ljava/lang/String;

    iget-boolean v9, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->isDebugApp:Z

    iget v10, p0, Landroid/net/http/internal/org/chromium/base/IApkInfo;->targetSdkVersion:I

    .line 66
    invoke-interface/range {v0 .. v10}, Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;->fillFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 77
    return-void
.end method

.method public static blacklist setBrowserPackageInfo(Landroid/content/pm/PackageInfo;)V
    .registers 1
    .param p0, "packageInfo"    # Landroid/content/pm/PackageInfo;

    .line 179
    nop

    .line 180
    sput-object p0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    .line 181
    return-void
.end method

.method public static blacklist targetAtLeastB()Z
    .registers 2

    .line 132
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 140
    .local v0, "target":I
    const/16 v1, 0x24

    if-lt v0, v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method


# virtual methods
.method public blacklist getBrowserApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .registers 2

    .line 172
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ApkInfo;->mBrowserApplicationInfo:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method
