.class Lcom/mediatek/internal/telephony/RadioManager$ModemPowerCasue;
.super Ljava/lang/Object;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ModemPowerCasue"
.end annotation


# static fields
.field static final blacklist CAUSE_AIRPLANE_MODE:I = 0x2

.field static final blacklist CAUSE_ECC:I = 0x10

.field static final blacklist CAUSE_FORCE:I = 0x20

.field static final blacklist CAUSE_IPO:I = 0x8

.field static final blacklist CAUSE_RADIO_AVAILABLE:I = 0x40

.field static final blacklist CAUSE_SIM_SWITCH:I = 0x80

.field static final blacklist CAUSE_START:I = 0x0

.field static final blacklist CAUSE_WIFI_CALLING:I = 0x4


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 2081
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist print(I)Ljava/lang/String;
    .registers 5
    .param p0, "eventCode"    # I

    .line 2092
    const-string v0, ""

    .line 2093
    .local v0, "outString":Ljava/lang/String;
    sparse-switch p0, :sswitch_data_30

    .line 2101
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

    .line 2099
    :sswitch_1e
    const-string v0, "CAUSE_RADIO_AVAILABLE"

    goto :goto_2f

    .line 2098
    :sswitch_21
    const-string v0, "CAUSE_FORCE"

    goto :goto_2f

    .line 2097
    :sswitch_24
    const-string v0, "CAUSE_ECC"

    goto :goto_2f

    .line 2096
    :sswitch_27
    const-string v0, "CAUSE_IPO"

    goto :goto_2f

    .line 2095
    :sswitch_2a
    const-string v0, "CAUSE_WIFI_CALLING"

    goto :goto_2f

    .line 2094
    :sswitch_2d
    const-string v0, "CAUSE_AIRPLANE_MODE"

    .line 2103
    :goto_2f
    return-object v0

    :sswitch_data_30
    .sparse-switch
        0x2 -> :sswitch_2d
        0x4 -> :sswitch_2a
        0x8 -> :sswitch_27
        0x10 -> :sswitch_24
        0x20 -> :sswitch_21
        0x40 -> :sswitch_1e
    .end sparse-switch
.end method
