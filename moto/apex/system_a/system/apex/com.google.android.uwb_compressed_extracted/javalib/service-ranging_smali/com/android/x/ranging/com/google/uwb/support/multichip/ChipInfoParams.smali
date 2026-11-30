.class public final Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;
.super Ljava/lang/Object;
.source "ChipInfoParams.java"


# instance fields
.field private final mChipId:Ljava/lang/String;

.field private final mPositionX:D

.field private final mPositionY:D

.field private final mPositionZ:D


# direct methods
.method private constructor <init>(Ljava/lang/String;DDD)V
    .registers 8

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->mChipId:Ljava/lang/String;

    .line 39
    iput-wide p2, p0, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->mPositionX:D

    .line 40
    iput-wide p4, p0, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->mPositionY:D

    .line 41
    iput-wide p6, p0, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->mPositionZ:D

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;
    .registers 11

    .line 76
    const-string v0, "KEY_CHIP_ID"

    const-string v1, "UNKNOWN_CHIP_ID"

    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 77
    const-string v0, "KEY_POSITION_X"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 78
    const-string v0, "KEY_POSITION_Y"

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 79
    const-string v0, "KEY_POSITION_Z"

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 80
    new-instance v2, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;

    invoke-direct/range {v2 .. v9}, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;-><init>(Ljava/lang/String;DDD)V

    return-object v2
.end method


# virtual methods
.method public getChipId()Ljava/lang/String;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->mChipId:Ljava/lang/String;

    return-object p0
.end method
