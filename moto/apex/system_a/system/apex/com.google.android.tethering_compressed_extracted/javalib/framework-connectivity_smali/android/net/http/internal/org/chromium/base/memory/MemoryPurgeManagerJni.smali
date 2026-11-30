.class Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;
.super Ljava/lang/Object;
.source "MemoryPurgeManagerJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;


# static fields
.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist isOnPreFreezeMemoryTrimEnabled()Z
    .registers 2

    .line 35
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_memory_MemoryPurgeManager_isOnPreFreezeMemoryTrimEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist postDelayedPurgeTaskOnUiThread(J)V
    .registers 3
    .param p1, "delayMillis"    # J

    .line 40
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_memory_MemoryPurgeManager_postDelayedPurgeTaskOnUiThread(J)V

    .line 42
    return-void
.end method
