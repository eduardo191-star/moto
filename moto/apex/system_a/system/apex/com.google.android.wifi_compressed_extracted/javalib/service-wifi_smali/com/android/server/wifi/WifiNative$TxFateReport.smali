.class public final Lcom/android/server/wifi/WifiNative$TxFateReport;
.super Lcom/android/server/wifi/WifiNative$FateReport;
.source "WifiNative.java"


# direct methods
.method public constructor <init>(BJB[B)V
    .registers 6

    .line 4839
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/WifiNative$FateReport;-><init>(BJB[B)V

    return-void
.end method


# virtual methods
.method protected directionToString()Ljava/lang/String;
    .registers 1

    .line 4844
    const-string p0, "TX"

    return-object p0
.end method

.method protected fateToString()Ljava/lang/String;
    .registers 1

    .line 4849
    iget-byte p0, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mFate:B

    packed-switch p0, :pswitch_data_28

    .line 4871
    invoke-static {p0}, Ljava/lang/Byte;->toString(B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4869
    :pswitch_a
    const-string p0, "driver dropped (other)"

    return-object p0

    .line 4867
    :pswitch_d
    const-string p0, "driver dropped (no bufs)"

    return-object p0

    .line 4865
    :pswitch_10
    const-string p0, "driver dropped (invalid frame)"

    return-object p0

    .line 4863
    :pswitch_13
    const-string p0, "driver queued"

    return-object p0

    .line 4861
    :pswitch_16
    const-string p0, "firmware dropped (other)"

    return-object p0

    .line 4859
    :pswitch_19
    const-string p0, "firmware dropped (no bufs)"

    return-object p0

    .line 4857
    :pswitch_1c
    const-string p0, "firmware dropped (invalid frame)"

    return-object p0

    .line 4855
    :pswitch_1f
    const-string p0, "firmware queued"

    return-object p0

    .line 4853
    :pswitch_22
    const-string p0, "sent"

    return-object p0

    .line 4851
    :pswitch_25
    const-string p0, "acked"

    return-object p0

    :pswitch_data_28
    .packed-switch 0x0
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
