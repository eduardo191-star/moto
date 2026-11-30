.class Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;
.super Ljava/lang/Object;
.source "CronetUrlRequestJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 15
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;
    .registers 2

    .line 21
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 22
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 23
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    return-object v1

    .line 25
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    .line 29
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 30
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 32
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist addRequestHeader(JLjava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "value"    # Ljava/lang/String;

    .line 38
    nop

    .line 39
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_addRequestHeader(JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist createRequestAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;JLjava/lang/String;IZZZIZII[BLjava/nio/ByteBuffer;IILjava/lang/String;J)J
    .registers 22
    .param p1, "self"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    .param p2, "urlRequestContextAdapter"    # J
    .param p4, "url"    # Ljava/lang/String;
    .param p5, "priority"    # I
    .param p6, "disableCache"    # Z
    .param p7, "disableConnectionMigration"    # Z
    .param p8, "trafficStatsTagSet"    # Z
    .param p9, "trafficStatsTag"    # I
    .param p10, "trafficStatsUidSet"    # Z
    .param p11, "trafficStatsUid"    # I
    .param p12, "idempotency"    # I
    .param p13, "dictionarySha256Hash"    # [B
    .param p14, "dictionary"    # Ljava/nio/ByteBuffer;
    .param p15, "dictionaryPosition"    # I
    .param p16, "dictionaryCapacity"    # I
    .param p17, "dictionaryId"    # Ljava/lang/String;
    .param p18, "networkHandle"    # J

    .line 47
    invoke-static/range {p1 .. p19}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_createRequestAdapter(Ljava/lang/Object;JLjava/lang/Object;IZZZIZIILjava/lang/Object;Ljava/lang/Object;IILjava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist destroy(JZ)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "sendOnCanceled"    # Z

    .line 69
    nop

    .line 70
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_destroy(JZ)V

    .line 73
    return-void
.end method

.method public blacklist followDeferredRedirect(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 77
    nop

    .line 78
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_followDeferredRedirect(J)V

    .line 80
    return-void
.end method

.method public blacklist getStatus(JLandroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "listener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;

    .line 84
    nop

    .line 85
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_getStatus(JLjava/lang/Object;)V

    .line 88
    return-void
.end method

.method public blacklist readData(JLjava/nio/ByteBuffer;II)Z
    .registers 7
    .param p1, "nativePtr"    # J
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p4, "position"    # I
    .param p5, "capacity"    # I

    .line 92
    nop

    .line 93
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_readData(JLjava/lang/Object;II)Z

    move-result v0

    return v0
.end method

.method public blacklist setHttpMethod(JLjava/lang/String;)Z
    .registers 5
    .param p1, "nativePtr"    # J
    .param p3, "method"    # Ljava/lang/String;

    .line 102
    nop

    .line 103
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_setHttpMethod(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist start(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 110
    nop

    .line 111
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_start(J)V

    .line 112
    return-void
.end method
