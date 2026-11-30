.class public final Lcom/android/server/wifi/WifiNative$RxFateReport;
.super Lcom/android/server/wifi/WifiNative$FateReport;
.source "WifiNative.java"


# direct methods
.method public constructor <init>(BJB[B)V
    .registers 6

    .line 4883
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/WifiNative$FateReport;-><init>(BJB[B)V

    return-void
.end method


# virtual methods
.method protected directionToString()Ljava/lang/String;
    .registers 1

    .line 4888
    const-string p0, "RX"

    return-object p0
.end method

.method protected fateToString()Ljava/lang/String;
    .registers 1

    .line 4893
    iget-byte p0, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFate:B

    packed-switch p0, :pswitch_data_2c

    .line 4917
    invoke-static {p0}, Ljava/lang/Byte;->toString(B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4915
    :pswitch_a
    const-string p0, "driver dropped (other)"

    return-object p0

    .line 4913
    :pswitch_d
    const-string p0, "driver dropped (no bufs)"

    return-object p0

    .line 4911
    :pswitch_10
    const-string p0, "driver dropped (invalid frame)"

    return-object p0

    .line 4909
    :pswitch_13
    const-string p0, "driver dropped (filter)"

    return-object p0

    .line 4907
    :pswitch_16
    const-string p0, "driver queued"

    return-object p0

    .line 4905
    :pswitch_19
    const-string p0, "firmware dropped (other)"

    return-object p0

    .line 4903
    :pswitch_1c
    const-string p0, "firmware dropped (no bufs)"

    return-object p0

    .line 4901
    :pswitch_1f
    const-string p0, "firmware dropped (invalid frame)"

    return-object p0

    .line 4899
    :pswitch_22
    const-string p0, "firmware dropped (filter)"

    return-object p0

    .line 4897
    :pswitch_25
    const-string p0, "firmware queued"

    return-object p0

    .line 4895
    :pswitch_28
    const-string p0, "success"

    return-object p0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method
