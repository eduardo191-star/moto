.class public abstract Lcom/android/server/wifi/hal/WifiNanIface$NanRangingIndication;
.super Ljava/lang/Object;
.source "WifiNanIface.java"


# direct methods
.method public static fromAidl(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_14

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_14
    return v0
.end method

.method public static fromHidl(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_14

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_14
    return v0
.end method
