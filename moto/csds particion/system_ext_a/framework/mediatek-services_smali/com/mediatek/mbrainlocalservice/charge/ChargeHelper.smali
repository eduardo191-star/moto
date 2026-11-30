.class public Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;
.super Ljava/lang/Object;
.source "ChargeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;,
        Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
    }
.end annotation


# static fields
.field private static final DEFAULT_BATTERY_CHANGE_GAP:I = 0x2

.field private static mBatteryLevel:I

.field private static mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field private static mChargeStatus:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 9
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeStatus:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 10
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertChargeStatus(I)I
    .registers 2
    .param p0, "status"    # I

    .line 45
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getChargeStatus(I)Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->getValue()I

    move-result v0

    return v0
.end method

.method public static getApproach()I
    .registers 1

    .line 37
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->getValue()I

    move-result v0

    return v0
.end method

.method private static getBatteryLevelReportGapSetting()I
    .registers 2

    .line 117
    const-string v0, "vendor.mbrain.battery"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getChargeStatus(I)Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
    .registers 2
    .param p0, "status"    # I

    .line 49
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 50
    .local v0, "chargeStatus":Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
    packed-switch p0, :pswitch_data_18

    .line 67
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    goto :goto_17

    .line 61
    :pswitch_8
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->FULL:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 62
    goto :goto_17

    .line 52
    :pswitch_b
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->NOT_CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 53
    goto :goto_17

    .line 58
    :pswitch_e
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->DISCHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 59
    goto :goto_17

    .line 55
    :pswitch_11
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 56
    goto :goto_17

    .line 64
    :pswitch_14
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 65
    nop

    .line 70
    :goto_17
    return-object v0

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method public static getLevel()I
    .registers 1

    .line 41
    sget v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mBatteryLevel:I

    return v0
.end method

.method public static getStatus()I
    .registers 1

    .line 33
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeStatus:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->getValue()I

    move-result v0

    return v0
.end method

.method private static updateBatteryLevel(I)Z
    .registers 3
    .param p0, "batteryLevel"    # I

    .line 108
    sget v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mBatteryLevel:I

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getBatteryLevelReportGapSetting()I

    move-result v1

    if-lt v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 109
    .local v0, "isBatteryLevelChanged":Z
    :goto_10
    if-eqz v0, :cond_14

    .line 110
    sput p0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mBatteryLevel:I

    .line 113
    :cond_14
    return v0
.end method

.method private static updateChargeApproach(I)Z
    .registers 3
    .param p0, "plugType"    # I

    .line 81
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 82
    .local v0, "currentChargeApproach":Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
    packed-switch p0, :pswitch_data_22

    .line 99
    :pswitch_5
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    goto :goto_17

    .line 93
    :pswitch_8
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->DOCKER:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 94
    goto :goto_17

    .line 90
    :pswitch_b
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->WIRELESS:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 91
    goto :goto_17

    .line 84
    :pswitch_e
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->USB:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 85
    goto :goto_17

    .line 87
    :pswitch_11
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->AC:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 88
    goto :goto_17

    .line 96
    :pswitch_14
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->BATTERY:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 97
    nop

    .line 102
    :goto_17
    sget-object v1, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    .line 103
    .local v1, "isApproachChanged":Z
    :goto_1e
    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeApproach:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 104
    return v1

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_5
        :pswitch_b
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_8
    .end packed-switch
.end method

.method private static updateChargeStatus(I)Z
    .registers 3
    .param p0, "status"    # I

    .line 74
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getChargeStatus(I)Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    move-result-object v0

    .line 75
    .local v0, "currentChargeStatus":Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
    sget-object v1, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeStatus:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    if-eq v0, v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    .line 76
    .local v1, "isStatusChanged":Z
    :goto_b
    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->mChargeStatus:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 77
    return v1
.end method

.method public static updateInfo(Landroid/content/Intent;)Z
    .registers 8
    .param p0, "intent"    # Landroid/content/Intent;

    .line 15
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 16
    return v0

    .line 19
    :cond_4
    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 20
    .local v1, "status":I
    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->updateChargeStatus(I)Z

    move-result v3

    .line 22
    .local v3, "isStatusChanged":Z
    const-string v4, "plugged"

    invoke-virtual {p0, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 23
    .local v2, "plugType":I
    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->updateChargeApproach(I)Z

    move-result v4

    .line 25
    .local v4, "isApproachChanged":Z
    const-string v5, "level"

    invoke-virtual {p0, v5, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 26
    .local v5, "batteryLevel":I
    invoke-static {v5}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->updateBatteryLevel(I)Z

    move-result v6

    .line 28
    .local v6, "isBatterLevelChanged":Z
    if-nez v3, :cond_29

    if-nez v4, :cond_29

    if-eqz v6, :cond_2a

    :cond_29
    const/4 v0, 0x1

    .line 29
    .local v0, "isChanged":Z
    :cond_2a
    return v0
.end method
