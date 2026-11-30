.class public final synthetic Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# static fields
.field public static synthetic blacklist enumCache:[Ljava/lang/Object;


# direct methods
.method static synthetic constructor blacklist <clinit>()V
    .registers 1

    .line 0
    const/4 v0, 0x3

    :try_start_1
    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass2;->enumCache:[Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    :goto_7
    return-void
.end method

.method public static synthetic blacklist switchDispatch(Ljava/lang/Object;I)I
    .registers 4

    .line 0
    const/4 v0, 0x4

    invoke-static {p1, v0}, Ljava/util/Objects;->checkIndex(II)I

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    packed-switch p1, :pswitch_data_32

    goto :goto_30

    :pswitch_c
    sget-object p1, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass2;->enumCache:[Ljava/lang/Object;

    const-string v0, "TRIANGLE"

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchHelperEnum0;->m(Ljava/lang/Object;[Ljava/lang/Object;ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    return v1

    :cond_18
    :pswitch_18
    sget-object p1, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass2;->enumCache:[Ljava/lang/Object;

    const-string v0, "RECTANGLE"

    const/4 v1, 0x1

    invoke-static {p0, p1, v1, v0}, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchHelperEnum0;->m(Ljava/lang/Object;[Ljava/lang/Object;ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    return v1

    :cond_24
    :pswitch_24
    sget-object p1, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchClass2;->enumCache:[Ljava/lang/Object;

    const-string v0, "CIRCLE"

    const/4 v1, 0x2

    invoke-static {p0, p1, v1, v0}, Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchHelperEnum1;->m(Ljava/lang/Object;[Ljava/lang/Object;ILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v1

    :cond_30
    :goto_30
    const/4 p0, -0x2

    return p0

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_c
        :pswitch_18
        :pswitch_24
    .end packed-switch
.end method
