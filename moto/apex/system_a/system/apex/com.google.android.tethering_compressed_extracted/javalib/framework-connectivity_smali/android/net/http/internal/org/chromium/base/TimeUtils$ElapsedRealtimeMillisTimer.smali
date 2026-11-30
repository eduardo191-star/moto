.class public Landroid/net/http/internal/org/chromium/base/TimeUtils$ElapsedRealtimeMillisTimer;
.super Ljava/lang/Object;
.source "TimeUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/TimeUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ElapsedRealtimeMillisTimer"
.end annotation


# instance fields
.field private final blacklist mStart:J


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/TimeUtils$ElapsedRealtimeMillisTimer;->mStart:J

    return-void
.end method


# virtual methods
.method public blacklist getElapsedMillis()J
    .registers 5

    .line 41
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/TimeUtils$ElapsedRealtimeMillisTimer;->mStart:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
