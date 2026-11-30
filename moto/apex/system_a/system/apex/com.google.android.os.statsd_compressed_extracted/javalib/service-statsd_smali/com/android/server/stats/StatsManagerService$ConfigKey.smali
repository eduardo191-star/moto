.class Lcom/android/server/stats/StatsManagerService$ConfigKey;
.super Ljava/lang/Object;
.source "StatsManagerService.java"


# instance fields
.field private final mConfigId:J

.field private final mUid:I


# direct methods
.method constructor <init>(IJ)V
    .registers 4

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput p1, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mUid:I

    .line 93
    iput-wide p2, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mConfigId:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 111
    instance-of v0, p1, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 112
    check-cast p1, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    .line 113
    iget v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mUid:I

    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getUid()I

    move-result v2

    if-ne v0, v2, :cond_1b

    iget-wide v2, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mConfigId:J

    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getConfigId()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1
.end method

.method public getConfigId()J
    .registers 3

    .line 101
    iget-wide v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mConfigId:J

    return-wide v0
.end method

.method public getUid()I
    .registers 1

    .line 97
    iget p0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mUid:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 106
    iget v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/stats/StatsManagerService$ConfigKey;->mConfigId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
