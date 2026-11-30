.class public abstract Landroid/net/connectivity/android/sysprop/NetworkProperties;
.super Ljava/lang/Object;
.source "NetworkProperties.java"


# direct methods
.method public static isCellular464XlatEnabled()Ljava/util/Optional;
    .registers 1

    .line 173
    const-string v0, "net.464xlat.cellular.enabled"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 174
    invoke-static {v0}, Landroid/net/connectivity/android/sysprop/NetworkProperties;->tryParseBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method private static tryParseBoolean(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 22
    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_4c

    goto :goto_41

    :sswitch_16
    const-string v1, "false"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_41

    :cond_1f
    const/4 v2, 0x3

    goto :goto_41

    :sswitch_21
    const-string v1, "true"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a

    goto :goto_41

    :cond_2a
    const/4 v2, 0x2

    goto :goto_41

    :sswitch_2c
    const-string v1, "1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_41

    :cond_35
    const/4 v2, 0x1

    goto :goto_41

    :sswitch_37
    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_40

    goto :goto_41

    :cond_40
    const/4 v2, 0x0

    :goto_41
    packed-switch v2, :pswitch_data_5e

    return-object v0

    .line 25
    :pswitch_45
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 28
    :pswitch_48
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    nop

    :sswitch_data_4c
    .sparse-switch
        0x30 -> :sswitch_37
        0x31 -> :sswitch_2c
        0x36758e -> :sswitch_21
        0x5cb1923 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_48
        :pswitch_45
        :pswitch_45
        :pswitch_48
    .end packed-switch
.end method
