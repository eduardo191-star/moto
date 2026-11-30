.class public abstract synthetic Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticTypeSwitchClass2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static synthetic switchDispatch(Ljava/lang/Object;I)I
    .registers 3

    .line 0
    const/4 v0, 0x3

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    const/4 v0, 0x1

    if-eqz p1, :cond_e

    if-eq p1, v0, :cond_14

    goto :goto_19

    :cond_e
    instance-of p1, p0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    if-eqz p1, :cond_14

    const/4 p0, 0x0

    return p0

    :cond_14
    instance-of p0, p0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    if-eqz p0, :cond_19

    return v0

    :cond_19
    :goto_19
    const/4 p0, -0x2

    return p0
.end method
