.class Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;
.super Ljava/lang/Object;
.source "CronetUploadDataStreamJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;
    .registers 2

    .line 19
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 20
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 21
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    return-object v1

    .line 23
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    .line 27
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 28
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 30
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 31
    return-void
.end method


# virtual methods
.method public blacklist attachUploadDataToRequest(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J
    .registers 8
    .param p1, "caller"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .param p2, "urlRequestAdapter"    # J
    .param p4, "length"    # J

    .line 36
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_attachUploadDataToRequest(Ljava/lang/Object;JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist createAdapterForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)J
    .registers 4
    .param p1, "caller"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    .line 44
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_createAdapterForTesting(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist createUploadDataStreamForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J
    .registers 8
    .param p1, "caller"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .param p2, "length"    # J
    .param p4, "adapter"    # J

    .line 50
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_createUploadDataStreamForTesting(Ljava/lang/Object;JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist destroy(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 58
    nop

    .line 59
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_destroy(J)V

    .line 61
    return-void
.end method

.method public blacklist onReadSucceeded(JIZ)V
    .registers 5
    .param p1, "nativePtr"    # J
    .param p3, "bytesRead"    # I
    .param p4, "finalChunk"    # Z

    .line 65
    nop

    .line 66
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_onReadSucceeded(JIZ)V

    .line 70
    return-void
.end method

.method public blacklist onRewindSucceeded(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 74
    nop

    .line 75
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_onRewindSucceeded(J)V

    .line 77
    return-void
.end method
