.class Lcom/android/server/stats/StatsManagerService$PullerValue;
.super Ljava/lang/Object;
.source "StatsManagerService.java"


# instance fields
.field private final mAdditiveFields:[I

.field private final mCallback:Landroid/os/IPullAtomCallback;

.field private final mCoolDownMillis:J

.field private final mTimeoutMillis:J


# direct methods
.method constructor <init>(JJ[ILandroid/os/IPullAtomCallback;)V
    .registers 7

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    iput-wide p1, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mCoolDownMillis:J

    .line 193
    iput-wide p3, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mTimeoutMillis:J

    .line 194
    iput-object p5, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mAdditiveFields:[I

    .line 195
    iput-object p6, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mCallback:Landroid/os/IPullAtomCallback;

    return-void
.end method


# virtual methods
.method public getAdditiveFields()[I
    .registers 1

    .line 207
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mAdditiveFields:[I

    return-object p0
.end method

.method public getCallback()Landroid/os/IPullAtomCallback;
    .registers 1

    .line 211
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mCallback:Landroid/os/IPullAtomCallback;

    return-object p0
.end method

.method public getCoolDownMillis()J
    .registers 3

    .line 199
    iget-wide v0, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mCoolDownMillis:J

    return-wide v0
.end method

.method public getTimeoutMillis()J
    .registers 3

    .line 203
    iget-wide v0, p0, Lcom/android/server/stats/StatsManagerService$PullerValue;->mTimeoutMillis:J

    return-wide v0
.end method
