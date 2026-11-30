.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/VersionMap;
.super Ljava/lang/Object;
.source "VersionMap.java"


# direct methods
.method public static mapApiToArtVersion(I)I
    .registers 2

    .line 0
    const/16 v0, 0x13

    if-ge p0, v0, :cond_6

    const/4 p0, -0x1

    return p0

    :cond_6
    packed-switch p0, :pswitch_data_26

    const/16 p0, 0xb2

    return p0

    :pswitch_c
    const/16 p0, 0xaa

    return p0

    :pswitch_f
    const/16 p0, 0x8a

    return p0

    :pswitch_12
    const/16 p0, 0x83

    return p0

    :pswitch_15
    const/16 p0, 0x7c

    return p0

    :pswitch_18
    const/16 p0, 0x4f

    return p0

    :pswitch_1b
    const/16 p0, 0x40

    return p0

    :pswitch_1e
    const/16 p0, 0x2d

    return p0

    :pswitch_21
    const/16 p0, 0x27

    return p0

    :pswitch_24
    const/4 p0, 0x7

    return p0

    :pswitch_data_26
    .packed-switch 0x13
        :pswitch_24
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method public static mapArtVersionToApi(I)I
    .registers 2

    .line 0
    const/16 v0, 0xaa

    if-lt p0, v0, :cond_7

    const/16 p0, 0x1d

    return p0

    :cond_7
    const/16 v0, 0x8a

    if-lt p0, v0, :cond_e

    const/16 p0, 0x1c

    return p0

    :cond_e
    const/16 v0, 0x83

    if-lt p0, v0, :cond_15

    const/16 p0, 0x1b

    return p0

    :cond_15
    const/16 v0, 0x7c

    if-lt p0, v0, :cond_1c

    const/16 p0, 0x1a

    return p0

    :cond_1c
    const/16 v0, 0x4f

    if-lt p0, v0, :cond_23

    const/16 p0, 0x18

    return p0

    :cond_23
    const/16 v0, 0x40

    if-lt p0, v0, :cond_2a

    const/16 p0, 0x17

    return p0

    :cond_2a
    const/16 v0, 0x2d

    if-lt p0, v0, :cond_31

    const/16 p0, 0x16

    return p0

    :cond_31
    const/16 v0, 0x27

    if-lt p0, v0, :cond_38

    const/16 p0, 0x15

    return p0

    :cond_38
    const/16 p0, 0x13

    return p0
.end method

.method public static mapDexVersionToApi(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_18

    :pswitch_3
    const/4 p0, -0x1

    return p0

    :pswitch_5
    const/16 p0, 0x23

    return p0

    :pswitch_8
    const/16 p0, 0x22

    return p0

    :pswitch_b
    const/16 p0, 0x1c

    return p0

    :pswitch_e
    const/16 p0, 0x1b

    return p0

    :pswitch_11
    const/16 p0, 0x19

    return p0

    :pswitch_14
    const/16 p0, 0x17

    return p0

    nop

    :pswitch_data_18
    .packed-switch 0x23
        :pswitch_14
        :pswitch_3
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method
