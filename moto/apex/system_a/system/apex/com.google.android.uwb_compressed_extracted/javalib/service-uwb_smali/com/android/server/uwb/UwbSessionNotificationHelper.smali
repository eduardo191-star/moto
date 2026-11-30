.class public abstract Lcom/android/server/uwb/UwbSessionNotificationHelper;
.super Ljava/lang/Object;
.source "UwbSessionNotificationHelper.java"


# direct methods
.method public static convertDataTransferNotificationStatusCodeToApiReasonCode(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_c

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0xa

    return p0

    :pswitch_8
    const/4 p0, 0x6

    return p0

    :pswitch_a
    const/4 p0, 0x5

    return p0

    :pswitch_data_c
    .packed-switch 0x2
        :pswitch_a
        :pswitch_a
        :pswitch_8
        :pswitch_8
        :pswitch_a
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static convertDataTransferPhaseConfigStatusToApiReasonCode(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_c

    if-eq p0, v0, :cond_a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 p0, 0x5

    return p0

    :cond_c
    return v0
.end method

.method public static convertMulticastListUpdateStatusToApiReasonCode(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_c

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x6

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public static convertUciReasonCodeToApiReasonCode(I)I
    .registers 4

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_34

    if-eq p0, v0, :cond_32

    const/4 v0, 0x2

    const/4 v1, 0x4

    if-eq p0, v0, :cond_31

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2e

    if-eq p0, v1, :cond_2b

    const/4 v0, 0x5

    if-eq p0, v0, :cond_28

    const/16 v2, 0x1d

    if-eq p0, v2, :cond_26

    const/16 v2, 0x82

    if-eq p0, v2, :cond_23

    const/16 v2, 0xa2

    if-eq p0, v2, :cond_31

    packed-switch p0, :pswitch_data_36

    const/4 p0, 0x0

    return p0

    :pswitch_22
    return v0

    :cond_23
    const/16 p0, 0x9

    return p0

    :cond_26
    :pswitch_26
    const/4 p0, 0x6

    return p0

    :cond_28
    const/16 p0, 0xc

    return p0

    :cond_2b
    const/16 p0, 0xb

    return p0

    :cond_2e
    const/16 p0, 0xa

    return p0

    :cond_31
    return v1

    :cond_32
    const/4 p0, 0x7

    return p0

    :cond_34
    return v0

    nop

    :pswitch_data_36
    .packed-switch 0x20
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method

.method public static convertUciReasonCodeToUciStatusCode(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_f

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_c

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_c

    const/4 p0, 0x2

    return p0

    :cond_c
    const/16 p0, 0x11

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private static convertUciStatusToApiAliroProtocolError(I)I
    .registers 2

    .line 0
    const/16 v0, 0x11

    if-eq p0, v0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x3

    return p0
.end method

.method private static convertUciStatusToApiCccProtocolError(I)I
    .registers 2

    .line 0
    const/16 v0, 0x11

    if-eq p0, v0, :cond_12

    const/16 v0, 0x50

    if-eq p0, v0, :cond_10

    const/16 v0, 0x51

    if-eq p0, v0, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    const/4 p0, 0x2

    return p0

    :cond_10
    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x3

    return p0
.end method

.method public static convertUciStatusToApiReasonCode(I)I
    .registers 4

    .line 0
    if-eqz p0, :cond_30

    const/16 v0, 0x11

    const/4 v1, 0x5

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x14

    if-eq p0, v0, :cond_2d

    const/16 v0, 0x1c

    const/4 v2, 0x6

    if-eq p0, v0, :cond_2c

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_2c

    const/16 v0, 0x21

    if-eq p0, v0, :cond_29

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2c

    if-eq p0, v1, :cond_2c

    if-eq p0, v2, :cond_2c

    const/16 v0, 0x50

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x51

    if-eq p0, v0, :cond_2f

    const/4 p0, 0x0

    return p0

    :cond_29
    const/16 p0, 0x8

    return p0

    :cond_2c
    return v2

    :cond_2d
    const/4 p0, 0x2

    return p0

    :cond_2f
    return v1

    :cond_30
    const/4 p0, 0x1

    return p0
.end method

.method public static convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;
    .registers 3

    .line 222
    const-string v0, "ccc"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 223
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError$Builder;

    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError$Builder;-><init>()V

    .line 224
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiCccProtocolError(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError$Builder;->setError(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError$Builder;

    move-result-object p0

    .line 225
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingError;

    move-result-object p0

    goto :goto_41

    .line 226
    :cond_1a
    const-string v0, "aliro"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_34

    .line 227
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;

    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;-><init>()V

    .line 228
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiAliroProtocolError(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;->setError(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;

    move-result-object p0

    .line 229
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;

    move-result-object p0

    goto :goto_41

    .line 231
    :cond_34
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode$Builder;

    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode$Builder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraStatusCode;

    move-result-object p0

    .line 233
    :goto_41
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method static getSessionStateString(I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_1e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1b

    const/4 v0, 0x2

    if-eq p0, v0, :cond_18

    const/4 v0, 0x3

    if-eq p0, v0, :cond_15

    const/16 v0, 0xff

    if-eq p0, v0, :cond_12

    .line 255
    const-string p0, ""

    return-object p0

    .line 252
    :cond_12
    const-string p0, "ERROR"

    return-object p0

    .line 249
    :cond_15
    const-string p0, "IDLE"

    return-object p0

    .line 246
    :cond_18
    const-string p0, "ACTIVE"

    return-object p0

    .line 243
    :cond_1b
    const-string p0, "DEINIT"

    return-object p0

    .line 240
    :cond_1e
    const-string p0, "INIT"

    return-object p0
.end method
