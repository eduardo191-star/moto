.class Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;
.super Ljava/lang/Object;
.source "CronetUrlRequestContextJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 13
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;
    .registers 2

    .line 19
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 20
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 21
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    return-object v1

    .line 23
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    .line 27
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 28
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 30
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 31
    return-void
.end method


# virtual methods
.method public blacklist addPkp(JLjava/lang/String;[[BZJ)V
    .registers 8
    .param p1, "urlRequestContextConfig"    # J
    .param p3, "host"    # Ljava/lang/String;
    .param p4, "hashes"    # [[B
    .param p5, "includeSubdomains"    # Z
    .param p6, "expirationTime"    # J

    .line 36
    invoke-static/range {p1 .. p7}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_addPkp(JLjava/lang/Object;Ljava/lang/Object;ZJ)V

    .line 42
    return-void
.end method

.method public blacklist addQuicHint(JLjava/lang/String;II)V
    .registers 6
    .param p1, "urlRequestContextConfig"    # J
    .param p3, "host"    # Ljava/lang/String;
    .param p4, "port"    # I
    .param p5, "alternatePort"    # I

    .line 46
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_addQuicHint(JLjava/lang/Object;II)V

    .line 51
    return-void
.end method

.method public blacklist configureNetworkQualityEstimatorForTesting(JZZZ)V
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "useLocalHostRequests"    # Z
    .param p4, "useSmallerResponses"    # Z
    .param p5, "disableOfflineCheck"    # Z

    .line 55
    nop

    .line 56
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_configureNetworkQualityEstimatorForTesting(JZZZ)V

    .line 61
    return-void
.end method

.method public blacklist createRequestContextAdapter(J)J
    .registers 5
    .param p1, "urlRequestContextConfig"    # J

    .line 65
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_createRequestContextAdapter(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist createRequestContextConfig([B)J
    .registers 4
    .param p1, "serializedRequestContextConfigOptions"    # [B

    .line 71
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_createRequestContextConfig(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist destroy(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 77
    nop

    .line 78
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_destroy(J)V

    .line 80
    return-void
.end method

.method public blacklist flushWritePropertiesForTesting(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 84
    nop

    .line 85
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_flushWritePropertiesForTesting(J)V

    .line 87
    return-void
.end method

.method public blacklist initRequestContextOnInitThread(JLandroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "self"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 91
    nop

    .line 92
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_initRequestContextOnInitThread(JLjava/lang/Object;)V

    .line 95
    return-void
.end method

.method public blacklist provideRTTObservations(JZ)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "should"    # Z

    .line 99
    nop

    .line 100
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_provideRTTObservations(JZ)V

    .line 103
    return-void
.end method

.method public blacklist provideThroughputObservations(JZ)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "should"    # Z

    .line 107
    nop

    .line 108
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_provideThroughputObservations(JZ)V

    .line 111
    return-void
.end method

.method public blacklist startNetLogToDisk(JLjava/lang/String;ZI)V
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "dirPath"    # Ljava/lang/String;
    .param p4, "logAll"    # Z
    .param p5, "maxSize"    # I

    .line 115
    nop

    .line 116
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_startNetLogToDisk(JLjava/lang/Object;ZI)V

    .line 121
    return-void
.end method

.method public blacklist startNetLogToFile(JLjava/lang/String;Z)Z
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "fileName"    # Ljava/lang/String;
    .param p4, "logAll"    # Z

    .line 125
    nop

    .line 126
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_startNetLogToFile(JLjava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public blacklist stopNetLog(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 134
    nop

    .line 135
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_stopNetLog(J)V

    .line 137
    return-void
.end method
