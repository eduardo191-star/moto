.class public abstract Lcom/android/server/wifi/util/StringUtil;
.super Ljava/lang/Object;
.source "StringUtil.java"


# direct methods
.method public static synthetic $r8$lambda$9jEqgMOwyWVKY0awdgVgBU-ghmM(I)Ljava/lang/String;
    .registers 2

    .line 67
    const-string v0, "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rOiSjt5G6dQXnhWV1snvFPfwblc(I)Ljava/lang/String;
    .registers 2

    .line 58
    const-string v0, "0123456789"

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static calendarToString(Ljava/util/Calendar;)Ljava/lang/String;
    .registers 4

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    .line 75
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xb

    .line 76
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xc

    .line 77
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xd

    .line 78
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xe

    .line 79
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static doubleToString(DI)Ljava/lang/String;
    .registers 14

    if-ltz p2, :cond_64

    const/4 v0, 0x4

    if-le p2, v0, :cond_6

    goto :goto_64

    :cond_6
    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    const/4 v1, 0x0

    if-gez v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    if-eqz v0, :cond_13

    neg-double p0, p0

    :cond_13
    const-wide/16 v2, 0x1

    move v4, v1

    :goto_16
    const-wide/16 v5, 0xa

    if-ge v4, p2, :cond_1e

    mul-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_1e
    double-to-long v7, p0

    long-to-double v9, v2

    mul-double/2addr p0, v9

    double-to-long p0, p0

    mul-long/2addr v2, v7

    sub-long/2addr p0, v2

    .line 100
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_30

    .line 101
    const-string v0, "-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    :cond_30
    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-nez p2, :cond_3a

    .line 103
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :cond_3a
    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide v3, p0

    :goto_40
    const-wide/16 v7, 0x0

    cmp-long v0, v3, v7

    if-lez v0, :cond_4a

    add-int/lit8 p2, p2, -0x1

    .line 105
    div-long/2addr v3, v5

    goto :goto_40

    :cond_4a
    move v0, v1

    :goto_4b
    if-ge v0, p2, :cond_53

    .line 109
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    :cond_53
    cmp-long p2, p0, v7

    if-nez p2, :cond_5c

    .line 111
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5c
    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :cond_64
    :goto_64
    const-string p0, "Err"

    return-object p0
.end method

.method public static generateRandomNumberString(I)Ljava/lang/String;
    .registers 5

    .line 56
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    int-to-long v1, p0

    const/4 p0, 0x0

    const/16 v3, 0xa

    .line 57
    invoke-virtual {v0, v1, v2, p0, v3}, Ljava/util/Random;->ints(JII)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/util/StringUtil$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/wifi/util/StringUtil$$ExternalSyntheticLambda1;-><init>()V

    .line 58
    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 59
    invoke-static {}, Ljava/util/stream/Collectors;->joining()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static generateRandomString(I)Ljava/lang/String;
    .registers 5

    .line 65
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    int-to-long v1, p0

    const/4 p0, 0x0

    const/16 v3, 0x3e

    .line 66
    invoke-virtual {v0, v1, v2, p0, v3}, Ljava/util/Random;->ints(JII)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/util/StringUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/util/StringUtil$$ExternalSyntheticLambda0;-><init>()V

    .line 67
    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 68
    invoke-static {}, Ljava/util/stream/Collectors;->joining()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static isAsciiPrintable([B)Z
    .registers 7

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 34
    :cond_4
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_1a

    aget-byte v4, p0, v3

    packed-switch v4, :pswitch_data_1c

    :pswitch_e
    const/16 v5, 0x20

    if-lt v4, v5, :cond_16

    const/16 v5, 0x7e

    if-le v4, v5, :cond_17

    :cond_16
    return v2

    :cond_17
    :pswitch_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_1a
    return v0

    nop

    :pswitch_data_1c
    .packed-switch 0x7
        :pswitch_17
        :pswitch_e
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_17
    .end packed-switch
.end method
