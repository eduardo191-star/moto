.class public Landroid/net/http/internal/org/chromium/base/TimeUtils;
.super Ljava/lang/Object;
.source "TimeUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;,
        Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;,
        Landroid/net/http/internal/org/chromium/base/TimeUtils$ElapsedRealtimeNanosTimer;,
        Landroid/net/http/internal/org/chromium/base/TimeUtils$ElapsedRealtimeMillisTimer;,
        Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;
    }
.end annotation


# static fields
.field public static final blacklist MILLISECONDS_PER_DAY:J = 0x5265c00L

.field public static final blacklist MILLISECONDS_PER_MINUTE:J = 0xea60L

.field public static final blacklist MILLISECONDS_PER_YEAR:J = 0x757b12c00L

.field public static final blacklist NANOSECONDS_PER_MICROSECOND:J = 0x3e8L

.field public static final blacklist NANOSECONDS_PER_MILLISECOND:J = 0xf4240L

.field public static final blacklist SECONDS_PER_DAY:J = 0x15180L

.field public static final blacklist SECONDS_PER_HOUR:J = 0xe10L

.field public static final blacklist SECONDS_PER_MINUTE:J = 0x3cL

.field static blacklist sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist currentThreadTimeMillis()J
    .registers 2

    .line 162
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    if-eqz v0, :cond_b

    .line 163
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;->currentThreadTimeMillis()J

    move-result-wide v0

    return-wide v0

    .line 165
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist currentTimeMillis()J
    .registers 2

    .line 110
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    if-eqz v0, :cond_b

    .line 111
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0

    .line 113
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist elapsedRealtimeMillis()J
    .registers 4

    .line 149
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    if-eqz v0, :cond_f

    .line 150
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0

    .line 152
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist elapsedRealtimeNanos()J
    .registers 2

    .line 136
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    if-eqz v0, :cond_b

    .line 137
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    return-wide v0

    .line 139
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist uptimeMillis()J
    .registers 2

    .line 123
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    if-eqz v0, :cond_b

    .line 124
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TimeUtils;->sFakeClock:Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TimeUtils$FakeClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0

    .line 126
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
