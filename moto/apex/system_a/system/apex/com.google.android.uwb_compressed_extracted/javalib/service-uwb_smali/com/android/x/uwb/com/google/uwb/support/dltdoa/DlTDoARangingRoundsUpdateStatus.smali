.class public Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;
.super Ljava/lang/Object;
.source "DlTDoARangingRoundsUpdateStatus.java"


# instance fields
.field private final mNoOfRangingRounds:I

.field private final mRangingRoundIndexes:[B

.field private final mStatus:I


# direct methods
.method private constructor <init>(II[B)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mStatus:I

    .line 46
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mNoOfRangingRounds:I

    .line 47
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mRangingRoundIndexes:[B

    return-void
.end method

.method synthetic constructor <init>(II[BLcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$1;)V
    .registers 5

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;-><init>(II[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 73
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 91
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 92
    const-string v1, "bundle_version"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 93
    const-string v1, "status"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 94
    const-string v1, "no_of_ranging_rounds"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mNoOfRangingRounds:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 95
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->mRangingRoundIndexes:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "ranging_round_indexes"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
