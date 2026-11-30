.class public Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;
.super Ljava/lang/Object;
.source "NonCarrierMergedNetworksStatusTracker.java"


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mDisableStartTimeMs:J

.field private mListener:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;

.field private mMaxDisableDurationMs:J

.field private mMinDisableDurationMs:J

.field private mSubscriptionId:I

.field private final mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

.field private final mTemporarilyDisabledNonCarrierMergedListAtStart:Ljava/util/Set;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/Clock;)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mClock:Lcom/android/server/wifi/Clock;

    .line 63
    new-instance v0, Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;-><init>(ILcom/android/server/wifi/Clock;)V

    iput-object v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    .line 66
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedListAtStart:Ljava/util/Set;

    const/4 p1, -0x1

    .line 67
    iput p1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    return-void
.end method

.method private getKeyFromConfig(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 2

    .line 173
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p0

    if-eqz p0, :cond_9

    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    return-object p0

    :cond_9
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    return-object p0
.end method

.method private shouldDisableAllNonCarrierMergedNetworks()Z
    .registers 5

    .line 177
    iget-object v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mDisableStartTimeMs:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMinDisableDurationMs:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public clear()V
    .registers 4

    .line 132
    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->isRestrictionActive()Z

    move-result v0

    const/4 v1, -0x1

    .line 133
    iput v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    const-wide/16 v1, 0x0

    .line 134
    iput-wide v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mDisableStartTimeMs:J

    .line 135
    iput-wide v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMinDisableDurationMs:J

    .line 136
    iput-wide v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMaxDisableDurationMs:J

    .line 137
    iget-object v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->clear()V

    .line 138
    iget-object v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedListAtStart:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    if-eqz v0, :cond_20

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mListener:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;

    invoke-interface {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;->onRestrictionsStopped()V

    :cond_20
    return-void
.end method

.method public disableAllNonCarrierMergedNetworks(IJJ)V
    .registers 10

    .line 96
    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->isRestrictionActive()Z

    move-result v0

    .line 97
    iget v1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    .line 98
    iput p1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    .line 99
    iget-object v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mDisableStartTimeMs:J

    .line 100
    iput-wide p2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMinDisableDurationMs:J

    .line 101
    iput-wide p4, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMaxDisableDurationMs:J

    if-eqz v0, :cond_1c

    .line 103
    iget p2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    if-eq v1, p2, :cond_1b

    goto :goto_1c

    :cond_1b
    return-void

    .line 104
    :cond_1c
    :goto_1c
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mListener:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;->onRestrictionStarted(I)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 191
    const-string p1, "NonCarrierMergedNetworksStatusTracker - Log Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 192
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mSubscriptionId="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 193
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "dumpTimeMs="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 194
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mDisableStartTimeMs="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mDisableStartTimeMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 195
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMinDisableDurationMs="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMinDisableDurationMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 196
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMaxDisableDurationMs="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMaxDisableDurationMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 197
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mListener="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mListener:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    const-string p1, "mTemporarilyDisabledNonCarrierMergedListAtStart="

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedListAtStart:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_86
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_96

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 200
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_86

    .line 202
    :cond_96
    const-string p0, "NonCarrierMergedNetworksStatusTracker - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getRestrictionSubId()I
    .registers 1

    .line 75
    iget p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    return p0
.end method

.method public isNetworkDisabled(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 153
    iget-object v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mDisableStartTimeMs:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMaxDisableDurationMs:J

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_14

    .line 154
    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->clear()V

    return v1

    .line 158
    :cond_14
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v0, :cond_1f

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    iget v2, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mSubscriptionId:I

    if-ne v0, v2, :cond_1f

    return v1

    .line 161
    :cond_1f
    invoke-direct {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->shouldDisableAllNonCarrierMergedNetworks()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_27

    return v2

    .line 164
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->getKeyFromConfig(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    .line 165
    iget-object v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->isLocked(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    return v2

    .line 168
    :cond_34
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->remove(Ljava/lang/Object;)Z

    return v1
.end method

.method public isRestrictionActive()Z
    .registers 5

    .line 82
    iget-wide v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mMaxDisableDurationMs:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public setListener(Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mListener:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;

    return-void
.end method

.method public temporarilyDisableNetwork(Landroid/net/wifi/WifiConfiguration;JJ)V
    .registers 12

    .line 114
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->getKeyFromConfig(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v1

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->add(Ljava/lang/Object;JJ)V

    .line 116
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedListAtStart:Ljava/util/Set;

    invoke-interface {p0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public update(Ljava/util/Set;)V
    .registers 2

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->mTemporarilyDisabledNonCarrierMergedList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->update(Ljava/util/Set;)V

    return-void
.end method
