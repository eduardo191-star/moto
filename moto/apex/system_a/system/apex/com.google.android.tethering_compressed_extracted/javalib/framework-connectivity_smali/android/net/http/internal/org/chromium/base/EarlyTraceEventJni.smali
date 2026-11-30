.class Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;
.super Ljava/lang/Object;
.source "EarlyTraceEventJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist recordEarlyAsyncBeginEvent(Ljava/lang/String;JJ)V
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "id"    # J
    .param p4, "timeNanos"    # J

    .line 35
    nop

    .line 36
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyAsyncBeginEvent(Ljava/lang/Object;JJ)V

    .line 40
    return-void
.end method

.method public blacklist recordEarlyAsyncEndEvent(JJ)V
    .registers 5
    .param p1, "id"    # J
    .param p3, "timeNanos"    # J

    .line 44
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyAsyncEndEvent(JJ)V

    .line 47
    return-void
.end method

.method public blacklist recordEarlyBeginEvent(Ljava/lang/String;JIJ)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "timeNanos"    # J
    .param p4, "threadId"    # I
    .param p5, "threadMillis"    # J

    .line 51
    nop

    .line 52
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyBeginEvent(Ljava/lang/Object;JIJ)V

    .line 57
    return-void
.end method

.method public blacklist recordEarlyEndEvent(Ljava/lang/String;JIJ)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "timeNanos"    # J
    .param p4, "threadId"    # I
    .param p5, "threadMillis"    # J

    .line 61
    nop

    .line 62
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyEndEvent(Ljava/lang/Object;JIJ)V

    .line 67
    return-void
.end method

.method public blacklist recordEarlyToplevelBeginEvent(Ljava/lang/String;JIJ)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "timeNanos"    # J
    .param p4, "threadId"    # I
    .param p5, "threadMillis"    # J

    .line 71
    nop

    .line 72
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyToplevelBeginEvent(Ljava/lang/Object;JIJ)V

    .line 77
    return-void
.end method

.method public blacklist recordEarlyToplevelEndEvent(Ljava/lang/String;JIJ)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "timeNanos"    # J
    .param p4, "threadId"    # I
    .param p5, "threadMillis"    # J

    .line 81
    nop

    .line 82
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyToplevelEndEvent(Ljava/lang/Object;JIJ)V

    .line 87
    return-void
.end method
