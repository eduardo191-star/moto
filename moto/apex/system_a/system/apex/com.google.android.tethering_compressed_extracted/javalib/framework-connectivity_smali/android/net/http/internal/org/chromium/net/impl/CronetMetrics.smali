.class public final Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
.super Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;
.source "CronetMetrics.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mConnectEndMs:J

.field private final blacklist mConnectStartMs:J

.field private final blacklist mDnsEndMs:J

.field private final blacklist mDnsStartMs:J

.field private final blacklist mPushEndMs:J

.field private final blacklist mPushStartMs:J

.field private final blacklist mReceivedByteCount:Ljava/lang/Long;

.field private final blacklist mRequestEndMs:J

.field private final blacklist mRequestStartMs:J

.field private final blacklist mResponseStartMs:J

.field private final blacklist mSendingEndMs:J

.field private final blacklist mSendingStartMs:J

.field private final blacklist mSentByteCount:Ljava/lang/Long;

.field private final blacklist mSocketReused:Z

.field private final blacklist mSslEndMs:J

.field private final blacklist mSslStartMs:J

.field private final blacklist mTotalTimeMs:Ljava/lang/Long;

.field private final blacklist mTtfbMs:Ljava/lang/Long;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 18
    return-void
.end method

.method public constructor blacklist <init>(JJJJJJJJJJJJJZJJ)V
    .registers 53
    .param p1, "requestStartMs"    # J
    .param p3, "dnsStartMs"    # J
    .param p5, "dnsEndMs"    # J
    .param p7, "connectStartMs"    # J
    .param p9, "connectEndMs"    # J
    .param p11, "sslStartMs"    # J
    .param p13, "sslEndMs"    # J
    .param p15, "sendingStartMs"    # J
    .param p17, "sendingEndMs"    # J
    .param p19, "pushStartMs"    # J
    .param p21, "pushEndMs"    # J
    .param p23, "responseStartMs"    # J
    .param p25, "requestEndMs"    # J
    .param p27, "socketReused"    # Z
    .param p28, "sentByteCount"    # J
    .param p30, "receivedByteCount"    # J

    .line 90
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p23

    move-wide/from16 v5, p25

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;-><init>()V

    .line 93
    nop

    .line 94
    nop

    .line 95
    nop

    .line 96
    nop

    .line 97
    nop

    .line 99
    nop

    .line 101
    nop

    .line 102
    nop

    .line 103
    nop

    .line 104
    nop

    .line 105
    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mRequestStartMs:J

    .line 106
    move-wide/from16 v7, p3

    iput-wide v7, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mDnsStartMs:J

    .line 107
    move-wide/from16 v9, p5

    iput-wide v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mDnsEndMs:J

    .line 108
    move-wide/from16 v11, p7

    iput-wide v11, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mConnectStartMs:J

    .line 109
    move-wide/from16 v13, p9

    iput-wide v13, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mConnectEndMs:J

    .line 110
    move-wide/from16 v1, p11

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSslStartMs:J

    .line 111
    move-wide/from16 v1, p13

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSslEndMs:J

    .line 112
    move-wide/from16 v1, p15

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSendingStartMs:J

    .line 113
    move-wide/from16 v1, p17

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSendingEndMs:J

    .line 114
    move-wide/from16 v1, p19

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mPushStartMs:J

    .line 115
    move-wide/from16 v1, p21

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mPushEndMs:J

    .line 116
    iput-wide v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mResponseStartMs:J

    .line 117
    iput-wide v5, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mRequestEndMs:J

    .line 118
    move/from16 v15, p27

    iput-boolean v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSocketReused:Z

    .line 119
    invoke-static/range {p28 .. p29}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSentByteCount:Ljava/lang/Long;

    .line 120
    invoke-static/range {p30 .. p31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mReceivedByteCount:Ljava/lang/Long;

    .line 123
    const-wide/16 v1, -0x1

    cmp-long v16, p1, v1

    move-wide/from16 v17, v1

    const/4 v1, 0x0

    if-eqz v16, :cond_69

    cmp-long v2, v3, v17

    if-eqz v2, :cond_69

    .line 124
    sub-long v19, v3, p1

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTtfbMs:Ljava/lang/Long;

    goto :goto_6b

    .line 126
    :cond_69
    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTtfbMs:Ljava/lang/Long;

    .line 128
    :goto_6b
    cmp-long v2, p1, v17

    if-eqz v2, :cond_7c

    cmp-long v2, v5, v17

    if-eqz v2, :cond_7c

    .line 129
    sub-long v1, v5, p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTotalTimeMs:Ljava/lang/Long;

    goto :goto_7e

    .line 131
    :cond_7c
    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTotalTimeMs:Ljava/lang/Long;

    .line 133
    :goto_7e
    return-void
.end method

.method private static blacklist checkOrder(JJ)Z
    .registers 7
    .param p0, "start"    # J
    .param p2, "end"    # J

    .line 59
    cmp-long v0, p2, p0

    const-wide/16 v1, -0x1

    if-ltz v0, :cond_a

    cmp-long v0, p0, v1

    if-nez v0, :cond_e

    :cond_a
    cmp-long v0, p2, v1

    if-nez v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist empty()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
    .registers 32

    .line 69
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v1, -0x1

    const-wide/16 v3, -0x1

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    const-wide/16 v11, -0x1

    const-wide/16 v13, -0x1

    const-wide/16 v15, -0x1

    const-wide/16 v17, -0x1

    const-wide/16 v19, -0x1

    const-wide/16 v21, -0x1

    const-wide/16 v23, -0x1

    const-wide/16 v25, -0x1

    const/16 v27, 0x0

    invoke-direct/range {v0 .. v31}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;-><init>(JJJJJJJJJJJJJZJJ)V

    return-object v0
.end method

.method static blacklist getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J
    .registers 8
    .param p0, "before"    # Ljava/util/Date;
    .param p1, "after"    # Ljava/util/Date;
    .param p2, "defaultValue"    # J

    .line 52
    if-eqz p0, :cond_f

    if-nez p1, :cond_5

    goto :goto_f

    .line 53
    :cond_5
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0

    .line 52
    :cond_f
    :goto_f
    return-wide p2
.end method

.method private static blacklist toDate(J)Ljava/util/Date;
    .registers 4
    .param p0, "timestamp"    # J

    .line 45
    const-wide/16 v0, -0x1

    cmp-long v0, p0, v0

    if-eqz v0, :cond_c

    .line 46
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    return-object v0

    .line 48
    :cond_c
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public blacklist getConnectEnd()Ljava/util/Date;
    .registers 3

    .line 162
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mConnectEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getConnectStart()Ljava/util/Date;
    .registers 3

    .line 156
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mConnectStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getDnsEnd()Ljava/util/Date;
    .registers 3

    .line 150
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mDnsEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getDnsStart()Ljava/util/Date;
    .registers 3

    .line 144
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mDnsStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getPushEnd()Ljava/util/Date;
    .registers 3

    .line 198
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mPushEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getPushStart()Ljava/util/Date;
    .registers 3

    .line 192
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mPushStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getReceivedByteCount()Ljava/lang/Long;
    .registers 2

    .line 239
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mReceivedByteCount:Ljava/lang/Long;

    return-object v0
.end method

.method public blacklist getRequestEnd()Ljava/util/Date;
    .registers 3

    .line 210
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mRequestEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getRequestStart()Ljava/util/Date;
    .registers 3

    .line 138
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mRequestStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getResponseStart()Ljava/util/Date;
    .registers 3

    .line 204
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mResponseStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSendingEnd()Ljava/util/Date;
    .registers 3

    .line 186
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSendingEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSendingStart()Ljava/util/Date;
    .registers 3

    .line 180
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSendingStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSentByteCount()Ljava/lang/Long;
    .registers 2

    .line 233
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSentByteCount:Ljava/lang/Long;

    return-object v0
.end method

.method public blacklist getSocketReused()Z
    .registers 2

    .line 215
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSocketReused:Z

    return v0
.end method

.method public blacklist getSslEnd()Ljava/util/Date;
    .registers 3

    .line 174
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSslEndMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSslStart()Ljava/util/Date;
    .registers 3

    .line 168
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mSslStartMs:J

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->toDate(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getTotalTimeMs()Ljava/lang/Long;
    .registers 2

    .line 227
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTotalTimeMs:Ljava/lang/Long;

    return-object v0
.end method

.method public blacklist getTtfbMs()Ljava/lang/Long;
    .registers 2

    .line 221
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->mTtfbMs:Ljava/lang/Long;

    return-object v0
.end method
