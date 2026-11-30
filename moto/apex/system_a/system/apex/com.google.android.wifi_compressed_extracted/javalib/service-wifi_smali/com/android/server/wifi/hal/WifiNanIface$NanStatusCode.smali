.class public abstract Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;
.super Ljava/lang/Object;
.source "WifiNanIface.java"


# direct methods
.method public static fromAidl(I)I
    .registers 3

    packed-switch p0, :pswitch_data_46

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown NanStatusType received from AIDL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiNanIface"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/16 p0, 0x11

    return p0

    :pswitch_1b
    const/16 p0, 0x10

    return p0

    :pswitch_1e
    const/16 p0, 0xf

    return p0

    :pswitch_21
    const/16 p0, 0xe

    return p0

    :pswitch_24
    const/16 p0, 0xd

    return p0

    :pswitch_27
    const/16 p0, 0xc

    return p0

    :pswitch_2a
    const/16 p0, 0xb

    return p0

    :pswitch_2d
    const/16 p0, 0xa

    return p0

    :pswitch_30
    const/16 p0, 0x9

    return p0

    :pswitch_33
    const/16 p0, 0x8

    return p0

    :pswitch_36
    const/4 p0, 0x7

    return p0

    :pswitch_38
    const/4 p0, 0x6

    return p0

    :pswitch_3a
    const/4 p0, 0x5

    return p0

    :pswitch_3c
    const/4 p0, 0x4

    return p0

    :pswitch_3e
    const/4 p0, 0x3

    return p0

    :pswitch_40
    const/4 p0, 0x2

    return p0

    :pswitch_42
    const/4 p0, 0x1

    return p0

    :pswitch_44
    const/4 p0, 0x0

    return p0

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_44
        :pswitch_42
        :pswitch_40
        :pswitch_3e
        :pswitch_3c
        :pswitch_3a
        :pswitch_38
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method

.method public static fromHidl(I)I
    .registers 3

    packed-switch p0, :pswitch_data_38

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown NanStatusType received from HIDL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiNanIface"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/16 p0, 0xc

    return p0

    :pswitch_1b
    const/16 p0, 0xb

    return p0

    :pswitch_1e
    const/16 p0, 0xa

    return p0

    :pswitch_21
    const/16 p0, 0x9

    return p0

    :pswitch_24
    const/16 p0, 0x8

    return p0

    :pswitch_27
    const/4 p0, 0x7

    return p0

    :pswitch_29
    const/4 p0, 0x6

    return p0

    :pswitch_2b
    const/4 p0, 0x5

    return p0

    :pswitch_2d
    const/4 p0, 0x4

    return p0

    :pswitch_2f
    const/4 p0, 0x3

    return p0

    :pswitch_31
    const/4 p0, 0x2

    return p0

    :pswitch_33
    const/4 p0, 0x1

    return p0

    :pswitch_35
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_35
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_29
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method
