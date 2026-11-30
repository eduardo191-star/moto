.class Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;
.super Ljava/lang/Object;
.source "MissingCounterTimerLockList.java"


# instance fields
.field private mCount:I

.field private final mExpiryMs:J

.field private mMaxDisableDurationMs:J

.field private mStartTimeStamp:J

.field private mTimeFirstAddedMs:J

.field final synthetic this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/util/MissingCounterTimerLockList;JJ)V
    .registers 7

    .line 125
    iput-object p1, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    invoke-static {p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmConsecutiveMissingCountToTriggerTimer(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mCount:I

    .line 127
    iput-wide p2, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mExpiryMs:J

    .line 128
    invoke-static {p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmClock(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mStartTimeStamp:J

    .line 129
    iput-wide p1, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mTimeFirstAddedMs:J

    .line 130
    iput-wide p4, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mMaxDisableDurationMs:J

    return-void
.end method


# virtual methods
.method isExpired()Z
    .registers 10

    .line 155
    iget-object v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-static {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmClock(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 156
    iget-wide v2, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mTimeFirstAddedMs:J

    iget-wide v4, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mMaxDisableDurationMs:J

    add-long/2addr v2, v4

    cmp-long v2, v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gez v2, :cond_17

    move v2, v4

    goto :goto_18

    :cond_17
    move v2, v3

    .line 158
    :goto_18
    iget v5, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mCount:I

    if-nez v5, :cond_27

    iget-wide v5, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mStartTimeStamp:J

    iget-wide v7, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mExpiryMs:J

    add-long/2addr v5, v7

    cmp-long p0, v5, v0

    if-gez p0, :cond_27

    move p0, v4

    goto :goto_28

    :cond_27
    move p0, v3

    :goto_28
    if-nez v2, :cond_2e

    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    return v3

    :cond_2e
    :goto_2e
    return v4
.end method

.method onAbsent()V
    .registers 3

    .line 142
    iget v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mCount:I

    if-nez v0, :cond_5

    goto :goto_b

    :cond_5
    add-int/lit8 v0, v0, -0x1

    .line 146
    iput v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mCount:I

    if-lez v0, :cond_c

    :goto_b
    return-void

    .line 151
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-static {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmClock(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mStartTimeStamp:J

    return-void
.end method

.method onPresent()V
    .registers 3

    .line 134
    invoke-virtual {p0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->isExpired()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 137
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-static {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmConsecutiveMissingCountToTriggerTimer(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mCount:I

    .line 138
    iget-object v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->this$0:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-static {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->-$$Nest$fgetmClock(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->mStartTimeStamp:J

    return-void
.end method
