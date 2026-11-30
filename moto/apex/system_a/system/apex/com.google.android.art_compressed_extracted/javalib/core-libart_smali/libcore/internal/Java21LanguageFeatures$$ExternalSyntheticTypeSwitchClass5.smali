.class public final synthetic Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist switchDispatch(Ljava/lang/Object;I)I
    .registers 3

    .line 0
    const/4 v0, 0x5

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    packed-switch p1, :pswitch_data_26

    goto :goto_24

    :pswitch_c
    instance-of p1, p0, Llibcore/internal/Java21LanguageFeatures$SquishyBlob;

    if-eqz p1, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    :pswitch_12
    instance-of p1, p0, Llibcore/internal/Java21LanguageFeatures$MultiBlob;

    if-eqz p1, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    :pswitch_18
    instance-of p1, p0, Llibcore/internal/Java21LanguageFeatures$MultiBlob;

    if-eqz p1, :cond_1e

    const/4 p0, 0x2

    return p0

    :cond_1e
    :pswitch_1e
    instance-of p0, p0, Llibcore/internal/Java21LanguageFeatures$GeometricBlob;

    if-eqz p0, :cond_24

    const/4 p0, 0x3

    return p0

    :cond_24
    :goto_24
    const/4 p0, -0x2

    return p0

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_c
        :pswitch_12
        :pswitch_18
        :pswitch_1e
    .end packed-switch
.end method
