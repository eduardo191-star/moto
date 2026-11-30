.class public final Landroid/net/http/internal/org/chromium/base/AndroidInfo;
.super Ljava/lang/Object;
.source "AndroidInfo.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android::android_info"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/AndroidInfo$Natives;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "AndroidInfo"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getAidlInfo()Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
    .registers 3

    .line 55
    new-instance v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;-><init>()V

    .line 56
    .local v0, "info":Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->getAndroidSupportedAbis()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->abiName:Ljava/lang/String;

    .line 57
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->getAndroidBuildFingerprint()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->androidBuildFp:Ljava/lang/String;

    .line 58
    sget-object v1, Landroid/os/Build;->ID:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->androidBuildId:Ljava/lang/String;

    .line 59
    sget-object v1, Landroid/os/Build;->BOARD:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->board:Ljava/lang/String;

    .line 60
    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->brand:Ljava/lang/String;

    .line 61
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->buildType:Ljava/lang/String;

    .line 62
    sget-object v1, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->codename:Ljava/lang/String;

    .line 63
    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->device:Ljava/lang/String;

    .line 64
    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->hardware:Ljava/lang/String;

    .line 65
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->isDebugAndroid()Z

    move-result v1

    iput-boolean v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->isDebugAndroid:Z

    .line 66
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->manufacturer:Ljava/lang/String;

    .line 67
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->model:Ljava/lang/String;

    .line 68
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    iput v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->sdkInt:I

    .line 69
    sget-object v1, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->securityPatch:Ljava/lang/String;

    .line 70
    nop

    .line 71
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_4d

    sget-object v1, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    goto :goto_4f

    :cond_4d
    const-string v1, ""

    :goto_4f
    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->socManufacturer:Ljava/lang/String;

    .line 72
    sget-object v1, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->versionIncremental:Ljava/lang/String;

    .line 73
    return-object v0
.end method

.method public static blacklist getAndroidBuildFingerprint()Ljava/lang/String;
    .registers 3

    .line 78
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x80

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getAndroidSupportedAbis()Ljava/lang/String;
    .registers 2

    .line 82
    const-string v0, ", "

    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist isDebugAndroid()Z
    .registers 2

    .line 95
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "userdebug"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method private static blacklist nativeReadyForFields()V
    .registers 1

    .line 30
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->getAidlInfo()Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/AndroidInfo;->sendToNative(Landroid/net/http/internal/org/chromium/base/IAndroidInfo;)V

    .line 31
    return-void
.end method

.method public static blacklist sendToNative(Landroid/net/http/internal/org/chromium/base/IAndroidInfo;)V
    .registers 20
    .param p0, "info"    # Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    .line 34
    move-object/from16 v0, p0

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/AndroidInfoJni;->get()Landroid/net/http/internal/org/chromium/base/AndroidInfo$Natives;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->brand:Ljava/lang/String;

    iget-object v3, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->device:Ljava/lang/String;

    iget-object v4, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->androidBuildId:Ljava/lang/String;

    iget-object v5, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->manufacturer:Ljava/lang/String;

    iget-object v6, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->model:Ljava/lang/String;

    iget-object v7, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->buildType:Ljava/lang/String;

    iget-object v8, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->board:Ljava/lang/String;

    iget-object v9, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->androidBuildFp:Ljava/lang/String;

    iget-object v10, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->versionIncremental:Ljava/lang/String;

    iget-object v11, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->hardware:Ljava/lang/String;

    iget-object v12, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->codename:Ljava/lang/String;

    iget-object v13, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->socManufacturer:Ljava/lang/String;

    iget-object v14, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->abiName:Ljava/lang/String;

    iget v15, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->sdkInt:I

    move-object/from16 v16, v1

    iget-boolean v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->isDebugAndroid:Z

    move/from16 v17, v1

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->securityPatch:Ljava/lang/String;

    .line 35
    move/from16 v18, v17

    move-object/from16 v17, v1

    move-object/from16 v1, v16

    move/from16 v16, v18

    invoke-interface/range {v1 .. v17}, Landroid/net/http/internal/org/chromium/base/AndroidInfo$Natives;->fillFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V

    .line 52
    return-void
.end method
