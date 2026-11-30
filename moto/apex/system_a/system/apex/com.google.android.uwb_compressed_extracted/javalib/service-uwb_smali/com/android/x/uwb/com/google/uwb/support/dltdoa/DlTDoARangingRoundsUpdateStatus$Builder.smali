.class public Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;
.super Ljava/lang/Object;
.source "DlTDoARangingRoundsUpdateStatus.java"


# instance fields
.field private mNoOfRangingRounds:I

.field private mRangingRoundIndexes:[B

.field private mStatus:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mStatus:I

    .line 120
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mNoOfRangingRounds:I

    .line 121
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mRangingRoundIndexes:[B

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;
    .registers 5

    .line 141
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mStatus:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mNoOfRangingRounds:I

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mRangingRoundIndexes:[B

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;-><init>(II[BLcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$1;)V

    return-object v0
.end method

.method public setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;
    .registers 2

    .line 130
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mNoOfRangingRounds:I

    return-object p0
.end method

.method public setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;
    .registers 2

    .line 136
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method public setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;
    .registers 2

    .line 124
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->mStatus:I

    return-object p0
.end method
