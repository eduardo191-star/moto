.class Lcom/mediatek/internal/telephony/RadioManager$PowerEvent;
.super Ljava/lang/Object;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PowerEvent"
.end annotation


# static fields
.field static final blacklist EVENT_MODEM_POWER_OFF:I = 0x2

.field static final blacklist EVENT_MODEM_POWER_OFF_DONE:I = 0x5

.field static final blacklist EVENT_MODEM_POWER_ON:I = 0x1

.field static final blacklist EVENT_MODEM_POWER_ON_DONE:I = 0x4

.field static final blacklist EVENT_RADIO_AVAILABLE:I = 0x3

.field static final blacklist EVENT_SIM_SWITCH_DONE:I = 0x6

.field static final blacklist EVENT_START:I


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 2056
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist print(I)Ljava/lang/String;
    .registers 5
    .param p0, "eventCode"    # I

    .line 2066
    const-string v0, ""

    .line 2067
    .local v0, "outString":Ljava/lang/String;
    packed-switch p0, :pswitch_data_30

    .line 2075
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid eventCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2073
    :pswitch_1e
    const-string v0, "EVENT_SIM_SWITCH_DONE"

    goto :goto_2f

    .line 2072
    :pswitch_21
    const-string v0, "EVENT_MODEM_POWER_OFF_DONE"

    goto :goto_2f

    .line 2071
    :pswitch_24
    const-string v0, "EVENT_MODEM_POWER_ON_DONE"

    goto :goto_2f

    .line 2070
    :pswitch_27
    const-string v0, "EVENT_RADIO_AVAILABLE"

    goto :goto_2f

    .line 2069
    :pswitch_2a
    const-string v0, "EVENT_MODEM_POWER_OFF"

    goto :goto_2f

    .line 2068
    :pswitch_2d
    const-string v0, "EVENT_MODEM_POWER_ON"

    .line 2077
    :goto_2f
    return-object v0

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
    .end packed-switch
.end method
