.class Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;
.super Ljava/lang/Object;
.source "CronetBidirectionalStreamJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 14
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;
    .registers 2

    .line 20
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 21
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 22
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    return-object v1

    .line 24
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    .line 28
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 29
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 31
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 32
    return-void
.end method


# virtual methods
.method public blacklist createBidirectionalStream(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;JZZIZIJ)J
    .registers 13
    .param p1, "self"    # Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .param p2, "urlRequestContextAdapter"    # J
    .param p4, "sendRequestHeadersAutomatically"    # Z
    .param p5, "trafficStatsTagSet"    # Z
    .param p6, "trafficStatsTag"    # I
    .param p7, "trafficStatsUidSet"    # Z
    .param p8, "trafficStatsUid"    # I
    .param p9, "networkHandle"    # J

    .line 37
    invoke-static/range {p1 .. p10}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_createBidirectionalStream(Ljava/lang/Object;JZZIZIJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist destroy(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 50
    nop

    .line 51
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_destroy(J)V

    .line 53
    return-void
.end method

.method public blacklist readData(JLjava/nio/ByteBuffer;II)Z
    .registers 7
    .param p1, "nativePtr"    # J
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p4, "position"    # I
    .param p5, "limit"    # I

    .line 57
    nop

    .line 58
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_readData(JLjava/lang/Object;II)Z

    move-result v0

    return v0
.end method

.method public blacklist sendRequestHeaders(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 67
    nop

    .line 68
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_sendRequestHeaders(J)V

    .line 70
    return-void
.end method

.method public blacklist start(JLjava/lang/String;ILjava/lang/String;[Ljava/lang/String;Z)I
    .registers 9
    .param p1, "nativePtr"    # J
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "priority"    # I
    .param p5, "method"    # Ljava/lang/String;
    .param p6, "headers"    # [Ljava/lang/String;
    .param p7, "endOfStream"    # Z

    .line 74
    nop

    .line 75
    invoke-static/range {p1 .. p7}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_start(JLjava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;Z)I

    move-result v0

    return v0
.end method

.method public blacklist writevData(J[Ljava/nio/ByteBuffer;[I[IZ)Z
    .registers 8
    .param p1, "nativePtr"    # J
    .param p3, "buffers"    # [Ljava/nio/ByteBuffer;
    .param p4, "positions"    # [I
    .param p5, "limits"    # [I
    .param p6, "endOfStream"    # Z

    .line 86
    nop

    .line 87
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_writevData(JLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method
