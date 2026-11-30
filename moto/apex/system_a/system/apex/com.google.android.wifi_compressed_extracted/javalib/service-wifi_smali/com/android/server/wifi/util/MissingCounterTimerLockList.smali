.class public Lcom/android/server/wifi/util/MissingCounterTimerLockList;
.super Ljava/lang/Object;
.source "MissingCounterTimerLockList.java"


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConsecutiveMissingCountToTriggerTimer:I

.field private final mEntries:Ljava/util/Map;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConsecutiveMissingCountToTriggerTimer(Lcom/android/server/wifi/util/MissingCounterTimerLockList;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mConsecutiveMissingCountToTriggerTimer:I

    return p0
.end method

.method public constructor <init>(ILcom/android/server/wifi/Clock;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mConsecutiveMissingCountToTriggerTimer:I

    .line 45
    iput-object p2, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mClock:Lcom/android/server/wifi/Clock;

    .line 46
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;JJ)V
    .registers 13

    if-nez p1, :cond_3

    return-void

    .line 79
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    new-instance v1, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;

    move-object v2, p0

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;-><init>(Lcom/android/server/wifi/util/MissingCounterTimerLockList;JJ)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clear()V
    .registers 1

    .line 115
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public isLocked(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 100
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;

    if-eqz p0, :cond_16

    .line 101
    invoke-virtual {p0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->isExpired()Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 2

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public size()I
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public update(Ljava/util/Set;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_44

    .line 57
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->mEntries:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 58
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->isExpired()Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_d

    .line 61
    :cond_26
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 62
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->onPresent()V

    goto :goto_d

    .line 64
    :cond_3a
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList$LockListEntry;->onAbsent()V

    goto :goto_d

    :cond_44
    :goto_44
    return-void
.end method
