.class final Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;
.super Ljava/lang/Object;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeepaliveStats"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;
    }
.end annotation


# instance fields
.field public final appUid:I

.field public final carrierId:I

.field public final intervalMs:I

.field public final isAutoKeepalive:Z

.field private mActiveLifetimeMs:I

.field private mKeepaliveActive:Z

.field private mLastUpdateLifetimeTimestamp:J

.field private mLifetimeMs:I

.field public final transportTypes:I


# direct methods
.method constructor <init>(IIIIZJ)V
    .registers 9

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 128
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLifetimeMs:I

    .line 130
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mActiveLifetimeMs:I

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mKeepaliveActive:Z

    .line 164
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->carrierId:I

    .line 165
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->transportTypes:I

    mul-int/lit16 p3, p3, 0x3e8

    .line 166
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->intervalMs:I

    .line 167
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->appUid:I

    .line 168
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->isAutoKeepalive:Z

    .line 169
    iput-wide p6, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLastUpdateLifetimeTimestamp:J

    return-void
.end method


# virtual methods
.method public getAndResetLifetimeStats(J)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;
    .registers 6

    .line 144
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mKeepaliveActive:Z

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->updateLifetimeStatsAndSetActive(JZ)V

    .line 146
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLifetimeMs:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mActiveLifetimeMs:I

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;-><init>(II)V

    .line 148
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->resetLifetimeStats(J)V

    return-object v0
.end method

.method public isKeepaliveActive()Z
    .registers 1

    .line 154
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mKeepaliveActive:Z

    return p0
.end method

.method public resetLifetimeStats(J)V
    .registers 4

    const/4 v0, 0x0

    .line 194
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLifetimeMs:I

    .line 195
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mActiveLifetimeMs:I

    .line 196
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLastUpdateLifetimeTimestamp:J

    return-void
.end method

.method public updateLifetimeStatsAndSetActive(JZ)V
    .registers 6

    .line 179
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLastUpdateLifetimeTimestamp:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 180
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLifetimeMs:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLifetimeMs:I

    .line 181
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mKeepaliveActive:Z

    if-eqz v1, :cond_13

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mActiveLifetimeMs:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mActiveLifetimeMs:I

    .line 183
    :cond_13
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mLastUpdateLifetimeTimestamp:J

    .line 184
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->mKeepaliveActive:Z

    return-void
.end method
