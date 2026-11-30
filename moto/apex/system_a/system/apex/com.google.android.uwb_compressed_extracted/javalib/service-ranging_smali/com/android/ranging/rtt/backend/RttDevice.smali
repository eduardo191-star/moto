.class public Lcom/android/ranging/rtt/backend/RttDevice;
.super Ljava/lang/Object;
.source "RttDevice.java"


# instance fields
.field private final mAddress:Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

.field private final mRttRangingDevice:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method public constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttDevice;->mRttRangingDevice:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    .line 47
    new-instance p1, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {p1, v0}, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;-><init>([B)V

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttDevice;->mAddress:Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 61
    instance-of v0, p1, Lcom/android/ranging/rtt/backend/RttDevice;

    if-eqz v0, :cond_17

    check-cast p1, Lcom/android/ranging/rtt/backend/RttDevice;

    .line 64
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttDevice;->mAddress:Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;->toBytes()[B

    move-result-object p0

    iget-object p1, p1, Lcom/android/ranging/rtt/backend/RttDevice;->mAddress:Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

    invoke-virtual {p1}, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttDevice;->mAddress:Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method
