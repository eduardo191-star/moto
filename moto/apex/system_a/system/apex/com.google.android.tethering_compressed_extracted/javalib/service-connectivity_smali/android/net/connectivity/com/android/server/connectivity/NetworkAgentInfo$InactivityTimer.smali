.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;
.super Ljava/lang/Object;
.source "NetworkAgentInfo.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InactivityTimer"
.end annotation


# instance fields
.field public final expiryMs:J

.field public final requestId:I


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 540
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    .line 541
    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    return-void
.end method


# virtual methods
.method public compareTo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;)I
    .registers 7

    .line 552
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    .line 553
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    .line 554
    :cond_d
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 535
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->compareTo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 544
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 545
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    .line 546
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    if-ne v0, v2, :cond_18

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    iget-wide p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 549
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 557
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    .line 558
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 557
    const-string v0, "%s, expires %dms"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
