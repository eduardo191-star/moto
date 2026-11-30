.class public Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;
.super Ljava/lang/Object;
.source "DlTDoARangingRoundsUpdate.java"


# instance fields
.field private mNoOfRangingRounds:I

.field private mRangingRoundIndexes:[B

.field private mSessionId:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 118
    iput-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mSessionId:J

    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mNoOfRangingRounds:I

    .line 120
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mRangingRoundIndexes:[B

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
    .registers 7

    .line 140
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    iget-wide v1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mSessionId:J

    iget v3, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mNoOfRangingRounds:I

    iget-object v4, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mRangingRoundIndexes:[B

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;-><init>(JI[BLcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$1;)V

    return-object v0
.end method

.method public setNoOfRangingRounds(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;
    .registers 2

    .line 129
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mNoOfRangingRounds:I

    return-object p0
.end method

.method public setRangingRoundIndexes([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;
    .registers 2

    .line 135
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method public setSessionId(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;
    .registers 3

    .line 123
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->mSessionId:J

    return-object p0
.end method
