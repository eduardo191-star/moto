.class Landroid/net/http/internal/org/chromium/base/ApkInfoJni;
.super Ljava/lang/Object;
.source "ApkInfoJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 12
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/ApkInfo$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApkInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist fillFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .registers 11
    .param p1, "hostPackageName"    # Ljava/lang/String;
    .param p2, "hostVersionCode"    # Ljava/lang/String;
    .param p3, "hostPackageLabel"    # Ljava/lang/String;
    .param p4, "packageVersionCode"    # Ljava/lang/String;
    .param p5, "packageVersionName"    # Ljava/lang/String;
    .param p6, "packageName"    # Ljava/lang/String;
    .param p7, "resourcesVersion"    # Ljava/lang/String;
    .param p8, "installerPackageName"    # Ljava/lang/String;
    .param p9, "isDebugApp"    # Z
    .param p10, "targetSdkVersion"    # I

    .line 35
    nop

    .line 36
    nop

    .line 37
    nop

    .line 38
    nop

    .line 39
    nop

    .line 40
    nop

    .line 41
    nop

    .line 42
    nop

    .line 43
    invoke-static/range {p1 .. p10}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_ApkInfo_fillFields(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ZI)V

    .line 54
    return-void
.end method
