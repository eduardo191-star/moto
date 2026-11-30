.class public final synthetic Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist switchDispatch(Ljava/lang/Object;I)I
    .registers 3

    .line 0
    const/4 v0, 0x2

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    packed-switch p1, :pswitch_data_14

    goto :goto_12

    :pswitch_c
    instance-of p0, p0, Llibcore/internal/Java21LanguageFeatures$AnyPair;

    if-eqz p0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    :goto_12
    const/4 p0, -0x2

    return p0

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method
