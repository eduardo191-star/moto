.class Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;
.super Ljava/lang/Object;
.source "ProxyCallbackRequestImplJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist cancel(J)V
    .registers 3
    .param p1, "nativeProxyCallbackRequestAdapter"    # J

    .line 35
    nop

    .line 36
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_ProxyCallbackRequestImpl_cancel(J)V

    .line 38
    return-void
.end method

.method public blacklist proceed(J[Ljava/lang/String;)Z
    .registers 5
    .param p1, "nativeProxyCallbackRequestAdapter"    # J
    .param p3, "extraHeaders"    # [Ljava/lang/String;

    .line 42
    nop

    .line 43
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_ProxyCallbackRequestImpl_proceed(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method
