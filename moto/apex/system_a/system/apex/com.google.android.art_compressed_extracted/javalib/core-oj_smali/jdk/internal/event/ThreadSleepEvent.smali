.class public final Ljdk/internal/event/ThreadSleepEvent;
.super Ljdk/internal/event/Event;
.source "ThreadSleepEvent.java"


# static fields
.field private static final blacklist EVENT:Ljdk/internal/event/ThreadSleepEvent;


# instance fields
.field public blacklist time:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 33
    new-instance v0, Ljdk/internal/event/ThreadSleepEvent;

    invoke-direct {v0}, Ljdk/internal/event/ThreadSleepEvent;-><init>()V

    sput-object v0, Ljdk/internal/event/ThreadSleepEvent;->EVENT:Ljdk/internal/event/ThreadSleepEvent;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljdk/internal/event/Event;-><init>()V

    return-void
.end method

.method public static blacklist isTurnedOn()Z
    .registers 1

    .line 39
    sget-object v0, Ljdk/internal/event/ThreadSleepEvent;->EVENT:Ljdk/internal/event/ThreadSleepEvent;

    invoke-virtual {v0}, Ljdk/internal/event/Event;->isEnabled()Z

    move-result v0

    return v0
.end method
