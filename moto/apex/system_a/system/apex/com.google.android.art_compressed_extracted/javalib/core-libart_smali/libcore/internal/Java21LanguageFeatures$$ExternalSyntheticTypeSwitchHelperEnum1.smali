.class public final synthetic Llibcore/internal/Java21LanguageFeatures$$ExternalSyntheticTypeSwitchHelperEnum1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(Ljava/lang/Object;[Ljava/lang/Object;ILjava/lang/String;)Z
    .registers 5

    .line 0
    aget-object v0, p1, p2

    if-nez v0, :cond_14

    :try_start_4
    invoke-static {p3}, Llibcore/internal/Java21LanguageFeatures$RoundedShapeType;->valueOf(Ljava/lang/String;)Llibcore/internal/Java21LanguageFeatures$RoundedShapeType;

    move-result-object p3
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    goto :goto_b

    :catchall_9
    move-exception p3

    const/4 p3, 0x0

    :goto_b
    if-nez p3, :cond_12

    new-instance p3, Ljava/lang/Object;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    :cond_12
    aput-object p3, p1, p2

    :cond_14
    aget-object p1, p1, p2

    if-ne p0, p1, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method
