.class Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;
.super Ljava/lang/Object;
.source "CronetLibraryLoaderJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;


# static fields
.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist cronetInitOnInitThread(I)V
    .registers 2
    .param p1, "traceNetLogCaptureMode"    # I

    .line 35
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_cronetInitOnInitThread(I)V

    .line 37
    return-void
.end method

.method public blacklist getCronetVersion()Ljava/lang/String;
    .registers 2

    .line 41
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_getCronetVersion()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTraceNetLogCaptureModeForTesting()I
    .registers 2

    .line 46
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_getTraceNetLogCaptureModeForTesting()I

    move-result v0

    return v0
.end method

.method public blacklist nativeInit(Z)V
    .registers 2
    .param p1, "initializePerfetto"    # Z

    .line 51
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_nativeInit(Z)V

    .line 53
    return-void
.end method

.method public blacklist setMinLogLevel(I)V
    .registers 2
    .param p1, "loggingLevel"    # I

    .line 57
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_setMinLogLevel(I)V

    .line 59
    return-void
.end method
