.class Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;
.super Ljava/lang/Object;
.source "DeviceInfoJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist fillFields(Ljava/lang/String;ZZZZIZZ)V
    .registers 9
    .param p1, "gmsVersionCode"    # Ljava/lang/String;
    .param p2, "isTV"    # Z
    .param p3, "isAutomotive"    # Z
    .param p4, "isFoldable"    # Z
    .param p5, "isDesktop"    # Z
    .param p6, "vulkanDeqpLevel"    # I
    .param p7, "isXr"    # Z
    .param p8, "wasLaunchedOnLargeDisplay"    # Z

    .line 35
    nop

    .line 36
    invoke-static/range {p1 .. p8}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_DeviceInfo_fillFields(Ljava/lang/Object;ZZZZIZZ)V

    .line 45
    return-void
.end method
