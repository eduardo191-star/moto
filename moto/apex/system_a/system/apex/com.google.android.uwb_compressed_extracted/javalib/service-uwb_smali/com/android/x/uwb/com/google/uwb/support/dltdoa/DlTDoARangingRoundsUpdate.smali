.class public Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
.super Ljava/lang/Object;
.source "DlTDoARangingRoundsUpdate.java"


# instance fields
.field private final mNoOfRangingRounds:I

.field private final mRangingRoundIndexes:[B

.field private final mSessionId:J


# direct methods
.method private constructor <init>(JI[B)V
    .registers 5

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mSessionId:J

    .line 45
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mNoOfRangingRounds:I

    .line 46
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mRangingRoundIndexes:[B

    return-void
.end method

.method synthetic constructor <init>(JI[BLcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$1;)V
    .registers 6

    .line 28
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;-><init>(JI[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 70
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 72
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
    .registers 3

    .line 99
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 101
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p0

    return-object p0

    .line 103
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 83
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 84
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
    .registers 4

    .line 108
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;-><init>()V

    const-string v1, "session_id"

    .line 109
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    const-string v1, "no_of_ranging_rounds"

    .line 110
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    const-string v1, "ranging_round_indexes"

    .line 112
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 111
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getNoOfRangingRounds()I
    .registers 1

    .line 58
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mNoOfRangingRounds:I

    return p0
.end method

.method public getRangingRoundIndexes()[B
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method public getSessionId()J
    .registers 3

    .line 54
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mSessionId:J

    return-wide v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 90
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 91
    const-string v1, "bundle_version"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 92
    const-string v1, "session_id"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mSessionId:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 93
    const-string v1, "no_of_ranging_rounds"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mNoOfRangingRounds:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 94
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->mRangingRoundIndexes:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "ranging_round_indexes"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
