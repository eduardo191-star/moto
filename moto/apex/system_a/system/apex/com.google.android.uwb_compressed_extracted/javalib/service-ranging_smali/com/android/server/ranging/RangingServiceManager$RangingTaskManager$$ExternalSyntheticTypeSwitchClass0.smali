.class public abstract synthetic Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$$ExternalSyntheticTypeSwitchClass0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static synthetic switchDispatch(Ljava/lang/Object;I)I
    .registers 6

    .line 0
    const/4 v0, 0x6

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz p1, :cond_17

    if-eq p1, v3, :cond_1d

    if-eq p1, v2, :cond_22

    if-eq p1, v1, :cond_27

    if-eq p1, v0, :cond_2c

    goto :goto_31

    :cond_17
    instance-of p1, p0, Landroid/ranging/raw/RawDtTagRangingConfig;

    if-eqz p1, :cond_1d

    const/4 p0, 0x0

    return p0

    :cond_1d
    instance-of p1, p0, Landroid/ranging/raw/RawInitiatorRangingConfig;

    if-eqz p1, :cond_22

    return v3

    :cond_22
    instance-of p1, p0, Landroid/ranging/raw/RawResponderRangingConfig;

    if-eqz p1, :cond_27

    return v2

    :cond_27
    instance-of p1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;

    if-eqz p1, :cond_2c

    return v1

    :cond_2c
    instance-of p0, p0, Landroid/ranging/oob/OobResponderRangingConfig;

    if-eqz p0, :cond_31

    return v0

    :cond_31
    :goto_31
    const/4 p0, -0x2

    return p0
.end method
