.class public Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;
.super Ljava/lang/Object;
.source "NativeUmaRecorderJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorder$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 13
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorder$Natives;
    .registers 2

    .line 19
    sget-object v0, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 20
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 21
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorder$Natives;

    return-object v1

    .line 23
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorder$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorder$Natives;

    .line 27
    sget-object v0, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 28
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 30
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/metrics/NativeUmaRecorderJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 31
    return-void
.end method


# virtual methods
.method public blacklist addActionCallbackForTesting(Landroid/net/http/internal/org/chromium/base/Callback;)J
    .registers 4
    .param p1, "callback"    # Landroid/net/http/internal/org/chromium/base/Callback;

    .line 36
    nop

    .line 37
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_addActionCallbackForTesting(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist createHistogramSnapshotForTesting()J
    .registers 3

    .line 43
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_createHistogramSnapshotForTesting()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist destroyHistogramSnapshotForTesting(J)V
    .registers 3
    .param p1, "snapshotPtr"    # J

    .line 48
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_destroyHistogramSnapshotForTesting(J)V

    .line 50
    return-void
.end method

.method public blacklist getHistogramSamplesForTesting(Ljava/lang/String;)[J
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 54
    nop

    .line 55
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramSamplesForTesting(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    return-object v0
.end method

.method public blacklist getHistogramTotalCountForTesting(Ljava/lang/String;J)I
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "snapshotPtr"    # J

    .line 61
    nop

    .line 62
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramTotalCountForTesting(Ljava/lang/Object;J)I

    move-result v0

    return v0
.end method

.method public blacklist getHistogramValueCountForTesting(Ljava/lang/String;IJ)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "sample"    # I
    .param p3, "snapshotPtr"    # J

    .line 69
    nop

    .line 70
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramValueCountForTesting(Ljava/lang/Object;IJ)I

    move-result v0

    return v0
.end method

.method public blacklist recordBooleanHistogram(Ljava/lang/String;JZ)J
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "nativeHint"    # J
    .param p4, "sample"    # Z

    .line 78
    nop

    .line 79
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordBooleanHistogram(Ljava/lang/Object;JZ)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist recordExponentialHistogram(Ljava/lang/String;JIIII)J
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "nativeHint"    # J
    .param p4, "sample"    # I
    .param p5, "min"    # I
    .param p6, "max"    # I
    .param p7, "numBuckets"    # I

    .line 87
    nop

    .line 88
    invoke-static/range {p1 .. p7}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordExponentialHistogram(Ljava/lang/Object;JIIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist recordLinearHistogram(Ljava/lang/String;JIIII)J
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "nativeHint"    # J
    .param p4, "sample"    # I
    .param p5, "min"    # I
    .param p6, "max"    # I
    .param p7, "numBuckets"    # I

    .line 99
    nop

    .line 100
    invoke-static/range {p1 .. p7}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordLinearHistogram(Ljava/lang/Object;JIIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist recordSparseHistogram(Ljava/lang/String;JI)J
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "nativeHint"    # J
    .param p4, "sample"    # I

    .line 111
    nop

    .line 112
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordSparseHistogram(Ljava/lang/Object;JI)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist recordUserAction(Ljava/lang/String;J)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "millisSinceEvent"    # J

    .line 120
    nop

    .line 121
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordUserAction(Ljava/lang/Object;J)V

    .line 124
    return-void
.end method

.method public blacklist removeActionCallbackForTesting(J)V
    .registers 3
    .param p1, "callbackId"    # J

    .line 128
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_removeActionCallbackForTesting(J)V

    .line 130
    return-void
.end method
