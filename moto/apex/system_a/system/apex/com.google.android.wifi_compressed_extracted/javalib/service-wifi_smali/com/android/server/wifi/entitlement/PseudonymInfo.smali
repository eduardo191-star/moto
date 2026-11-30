.class public Lcom/android/server/wifi/entitlement/PseudonymInfo;
.super Ljava/lang/Object;
.source "PseudonymInfo.java"


# static fields
.field static final DEFAULT_PSEUDONYM_TTL_IN_MILLIS:J

.field static final MINIMUM_REFRESH_INTERVAL_IN_MILLIS:J

.field static final REFRESH_AHEAD_TIME_IN_MILLIS:J


# instance fields
.field private final mImsi:Ljava/lang/String;

.field private final mMinAtrInMillis:J

.field private final mPseudonym:Ljava/lang/String;

.field private final mRatInMillis:J

.field private final mTimeStamp:J

.field private final mTtlInMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/16 v0, 0x2

    .line 28
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->DEFAULT_PSEUDONYM_TTL_IN_MILLIS:J

    const-wide/16 v0, 0x1e

    .line 30
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->REFRESH_AHEAD_TIME_IN_MILLIS:J

    const-wide/16 v0, 0xc

    .line 31
    invoke-static {v0, v1}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->MINIMUM_REFRESH_INTERVAL_IN_MILLIS:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 63
    sget-wide v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->DEFAULT_PSEUDONYM_TTL_IN_MILLIS:J

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/server/wifi/entitlement/PseudonymInfo;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 13

    .line 67
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/entitlement/PseudonymInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JJ)V
    .registers 7

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mPseudonym:Ljava/lang/String;

    .line 74
    iput-object p2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mImsi:Ljava/lang/String;

    .line 75
    iput-wide p5, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTimeStamp:J

    .line 76
    iput-wide p3, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTtlInMillis:J

    const-wide/16 p1, 0x2

    .line 77
    div-long p1, p3, p1

    sget-wide p5, Lcom/android/server/wifi/entitlement/PseudonymInfo;->REFRESH_AHEAD_TIME_IN_MILLIS:J

    invoke-static {p1, p2, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mRatInMillis:J

    sub-long/2addr p3, p1

    .line 78
    sget-wide p1, Lcom/android/server/wifi/entitlement/PseudonymInfo;->MINIMUM_REFRESH_INTERVAL_IN_MILLIS:J

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mMinAtrInMillis:J

    return-void
.end method


# virtual methods
.method public getImsi()Ljava/lang/String;
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mImsi:Ljava/lang/String;

    return-object p0
.end method

.method public getLttrInMillis()J
    .registers 5

    .line 98
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTimeStamp:J

    sub-long/2addr v0, v2

    .line 99
    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTtlInMillis:J

    sub-long/2addr v2, v0

    .line 100
    iget-wide v0, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mRatInMillis:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x0

    cmp-long p0, v2, v0

    if-lez p0, :cond_18

    return-wide v2

    :cond_18
    return-wide v0
.end method

.method public getPseudonym()Ljava/lang/String;
    .registers 1

    .line 82
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mPseudonym:Ljava/lang/String;

    return-object p0
.end method

.method public getTtlInMillis()J
    .registers 3

    .line 93
    iget-wide v0, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTtlInMillis:J

    return-wide v0
.end method

.method public hasExpired()Z
    .registers 5

    .line 108
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTimeStamp:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTtlInMillis:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public isOldEnoughToRefresh()Z
    .registers 5

    .line 116
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTimeStamp:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mMinAtrInMillis:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " mPseudonym="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mPseudonym:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mPseudonym:Ljava/lang/String;

    const/4 v3, 0x7

    if-lt v1, v3, :cond_1d

    const/4 v1, 0x0

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "***"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1d
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mImsi=***"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mImsi:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mImsi:Ljava/lang/String;

    const/4 v3, 0x3

    if-lt v1, v3, :cond_39

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :cond_39
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " mTtlInMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mTtlInMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " mRatInMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mRatInMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " mMinAtrInMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;->mMinAtrInMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
