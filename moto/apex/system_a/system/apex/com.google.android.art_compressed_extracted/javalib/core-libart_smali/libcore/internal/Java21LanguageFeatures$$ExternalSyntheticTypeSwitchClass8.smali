.class public final synthetic Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist switchDispatch(Ljava/lang/Object;I)I
    .registers 3

    .line 0
    const/4 v0, 0x3

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    packed-switch p1, :pswitch_data_22

    goto :goto_20

    :pswitch_c
    const-string p1, "Android"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_16
    :pswitch_16
    const-string p1, "Marvin"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    :goto_20
    const/4 p0, -0x2

    return p0

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_c
        :pswitch_16
    .end packed-switch
.end method
