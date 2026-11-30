.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/ResultCodeToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static toResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_3a

    .line 7
    .line 8
    if-eq v0, v1, :cond_38

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_37

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_35

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    packed-switch v0, :pswitch_data_3c

    .line 18
    .line 19
    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v2, "Cannot convert IcingSearchEngine status code: "

    .line 23
    .line 24
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p0, " to AppSearchResultCode."

    .line 31
    .line 32
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const-string v0, "AppSearchResultCodeToPr"

    .line 40
    .line 41
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    return v1

    .line 45
    :pswitch_2c
    const/16 p0, 0xe

    .line 46
    .line 47
    return p0

    .line 48
    :pswitch_2f
    const/16 p0, 0xc

    .line 49
    .line 50
    return p0

    .line 51
    :pswitch_32
    const/4 p0, 0x5

    .line 52
    return p0

    .line 53
    :pswitch_34
    return v1

    .line 54
    :cond_35
    const/4 p0, 0x6

    .line 55
    return p0

    .line 56
    :cond_37
    return v1

    .line 57
    :cond_38
    const/4 p0, 0x0

    .line 58
    return p0

    .line 59
    :cond_3a
    return v1

    .line 60
    nop

    .line 61
    :pswitch_data_3c
    .packed-switch 0x7
        :pswitch_34
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
    .end packed-switch
.end method
