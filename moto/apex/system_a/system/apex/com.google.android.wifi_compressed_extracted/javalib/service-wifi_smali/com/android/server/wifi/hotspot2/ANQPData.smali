.class public Lcom/android/server/wifi/hotspot2/ANQPData;
.super Ljava/lang/Object;
.source "ANQPData.java"


# static fields
.field public static final DATA_LIFETIME_MILLISECONDS:J = 0x36ee80L


# instance fields
.field private final mANQPElements:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mExpiryTime:J


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/Clock;Ljava/util/Map;)V
    .registers 5

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mClock:Lcom/android/server/wifi/Clock;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mANQPElements:Ljava/util/Map;

    if-eqz p2, :cond_32

    .line 50
    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 52
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 53
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    if-eqz p2, :cond_32

    .line 59
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->isElementInitialized()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 60
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->getStatus()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2e

    .line 61
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->isAtCapacity()Z

    move-result p2

    if-eqz p2, :cond_32

    :cond_2e
    const-wide/32 v0, 0x927c0

    goto :goto_35

    :cond_32
    const-wide/32 v0, 0x36ee80

    .line 66
    :goto_35
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mExpiryTime:J

    return-void
.end method


# virtual methods
.method public expired(J)Z
    .registers 5

    .line 95
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mExpiryTime:J

    cmp-long p0, v0, p1

    if-gtz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public getElements()Ljava/util/Map;
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mANQPElements:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mANQPElements:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " elements,  expires in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 103
    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mExpiryTime:J

    sub-long/2addr v3, v1

    invoke-static {v3, v4}, Lcom/android/server/wifi/hotspot2/Utils;->toHMS(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/ANQPData;->expired(J)Z

    move-result v1

    if-eqz v1, :cond_31

    const/16 v1, 0x78

    goto :goto_33

    :cond_31
    const/16 v1, 0x2d

    :goto_33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mANQPElements:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_45
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 106
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    .line 108
    :cond_5c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Ljava/util/Map;)V
    .registers 6

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mANQPElements:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 76
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPData;->mExpiryTime:J

    return-void
.end method
