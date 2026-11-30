.class public Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
.super Ljava/lang/Object;
.source "ChipInfoParams.java"


# instance fields
.field mChipId:Ljava/lang/String;

.field mPositionX:D

.field mPositionY:D

.field mPositionZ:D


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    const-string v0, "UNKNOWN_CHIP_ID"

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mChipId:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 94
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionX:D

    .line 95
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionY:D

    .line 96
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionZ:D

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;
    .registers 10

    .line 127
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mChipId:Ljava/lang/String;

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionX:D

    iget-wide v4, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionY:D

    iget-wide v6, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionZ:D

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;-><init>(Ljava/lang/String;DDDLcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$1;)V

    return-object v0
.end method

.method public setChipId(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mChipId:Ljava/lang/String;

    return-object p0
.end method

.method public setPositionX(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
    .registers 3

    .line 106
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionX:D

    return-object p0
.end method

.method public setPositionY(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
    .registers 3

    .line 112
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionY:D

    return-object p0
.end method

.method public setPositionZ(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;
    .registers 3

    .line 118
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->mPositionZ:D

    return-object p0
.end method
