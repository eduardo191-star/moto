.class public final Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;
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
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mChipId:Ljava/lang/String;

    .line 39
    iput-wide p2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionX:D

    .line 40
    iput-wide p4, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionY:D

    .line 41
    iput-wide p6, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionZ:D

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;DDDLcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$1;)V
    .registers 9

    .line 24
    invoke-direct/range {p0 .. p7}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;-><init>(Ljava/lang/String;DDD)V

    return-void
.end method

.method public static createBuilder()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
    .registers 1

    .line 85
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getChipId()Ljava/lang/String;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mChipId:Ljava/lang/String;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 66
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 67
    const-string v1, "KEY_CHIP_ID"

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mChipId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v1, "KEY_POSITION_X"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionX:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 69
    const-string v1, "KEY_POSITION_Y"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionY:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 70
    const-string v1, "KEY_POSITION_Z"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->mPositionZ:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    return-object v0
.end method
