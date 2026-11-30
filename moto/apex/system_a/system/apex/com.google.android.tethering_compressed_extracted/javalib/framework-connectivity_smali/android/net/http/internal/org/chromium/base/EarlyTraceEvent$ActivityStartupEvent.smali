.class final Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$ActivityStartupEvent;
.super Ljava/lang/Object;
.source "EarlyTraceEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ActivityStartupEvent"
.end annotation


# instance fields
.field final blacklist mId:J

.field final blacklist mTimeMs:J


# direct methods
.method constructor blacklist <init>(JJ)V
    .registers 5
    .param p1, "id"    # J
    .param p3, "timeMs"    # J

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$ActivityStartupEvent;->mId:J

    .line 89
    iput-wide p3, p0, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent$ActivityStartupEvent;->mTimeMs:J

    .line 90
    return-void
.end method
