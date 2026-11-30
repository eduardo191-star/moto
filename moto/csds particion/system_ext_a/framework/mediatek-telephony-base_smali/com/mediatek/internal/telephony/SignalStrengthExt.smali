.class public Lcom/mediatek/internal/telephony/SignalStrengthExt;
.super Ljava/lang/Object;
.source "SignalStrengthExt.java"

# interfaces
.implements Lmediatek/telephony/ISignalStrengthExt;


# static fields
.field private static final blacklist DBG:Z = true

.field static final blacklist TAG:Ljava/lang/String; = "SignalStrengthExt"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    return-void
.end method

.method public static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "text"    # Ljava/lang/String;

    .line 171
    const-string v0, "SignalStrengthExt"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "txt"    # Ljava/lang/String;

    .line 176
    const-string v0, "SignalStrengthExt"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void
.end method


# virtual methods
.method public blacklist mapLteSignalLevel(III)I
    .registers 10
    .param p1, "mLteRsrp"    # I
    .param p2, "mLteRssnr"    # I
    .param p3, "mLteSignalStrength"    # I

    .line 94
    const/4 v0, 0x0

    .line 95
    .local v0, "rssiIconLevel":I
    const/4 v1, -0x1

    .line 96
    .local v1, "rsrpIconLevel":I
    const/4 v2, -0x1

    .line 98
    .local v2, "snrIconLevel":I
    const/16 v3, -0x2c

    if-le p1, v3, :cond_9

    .line 99
    const/4 v1, -0x1

    goto :goto_26

    .line 100
    :cond_9
    const/16 v3, -0x55

    if-lt p1, v3, :cond_f

    .line 101
    const/4 v1, 0x4

    goto :goto_26

    .line 102
    :cond_f
    const/16 v3, -0x5f

    if-lt p1, v3, :cond_15

    .line 103
    const/4 v1, 0x3

    goto :goto_26

    .line 104
    :cond_15
    const/16 v3, -0x69

    if-lt p1, v3, :cond_1b

    .line 105
    const/4 v1, 0x2

    goto :goto_26

    .line 106
    :cond_1b
    const/16 v3, -0x73

    if-lt p1, v3, :cond_21

    .line 107
    const/4 v1, 0x1

    goto :goto_26

    .line 108
    :cond_21
    const/16 v3, -0x8c

    if-lt p1, v3, :cond_26

    .line 109
    const/4 v1, 0x0

    .line 118
    :cond_26
    :goto_26
    const/16 v3, 0x12c

    if-le p2, v3, :cond_2c

    .line 119
    const/4 v2, -0x1

    goto :goto_49

    .line 120
    :cond_2c
    const/16 v3, 0x82

    if-lt p2, v3, :cond_32

    .line 121
    const/4 v2, 0x4

    goto :goto_49

    .line 122
    :cond_32
    const/16 v3, 0x2d

    if-lt p2, v3, :cond_38

    .line 123
    const/4 v2, 0x3

    goto :goto_49

    .line 124
    :cond_38
    const/16 v3, 0xa

    if-lt p2, v3, :cond_3e

    .line 125
    const/4 v2, 0x2

    goto :goto_49

    .line 126
    :cond_3e
    const/16 v3, -0x1e

    if-lt p2, v3, :cond_44

    .line 127
    const/4 v2, 0x1

    goto :goto_49

    .line 128
    :cond_44
    const/16 v3, -0xc8

    if-lt p2, v3, :cond_49

    .line 129
    const/4 v2, 0x0

    .line 131
    :cond_49
    :goto_49
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLTELevel - rsrp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " snr:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rsrpIconLevel:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " snrIconLevel:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SignalStrengthExt"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    const/4 v3, -0x1

    if-eq v2, v3, :cond_8a

    if-eq v1, v3, :cond_8a

    .line 141
    if-ge v1, v2, :cond_88

    move v3, v1

    goto :goto_89

    :cond_88
    move v3, v2

    :goto_89
    return v3

    .line 144
    :cond_8a
    if-eq v2, v3, :cond_8d

    .line 145
    return v2

    .line 148
    :cond_8d
    if-eq v1, v3, :cond_90

    .line 149
    return v1

    .line 153
    :cond_90
    const/16 v3, 0x3f

    if-le p3, v3, :cond_96

    .line 154
    const/4 v0, 0x0

    goto :goto_aa

    .line 155
    :cond_96
    const/16 v3, 0xc

    if-lt p3, v3, :cond_9c

    .line 156
    const/4 v0, 0x4

    goto :goto_aa

    .line 157
    :cond_9c
    const/16 v3, 0x8

    if-lt p3, v3, :cond_a2

    .line 158
    const/4 v0, 0x3

    goto :goto_aa

    .line 159
    :cond_a2
    const/4 v3, 0x5

    if-lt p3, v3, :cond_a7

    .line 160
    const/4 v0, 0x2

    goto :goto_aa

    .line 161
    :cond_a7
    if-ltz p3, :cond_aa

    .line 162
    const/4 v0, 0x1

    .line 164
    :cond_aa
    :goto_aa
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getLTELevel - rssi:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " rssiIconLevel:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    return v0
.end method

.method public blacklist mapUmtsSignalLevel(II)I
    .registers 7
    .param p1, "phoneId"    # I
    .param p2, "UmtsRscp"    # I

    .line 63
    const/4 v0, 0x0

    .line 64
    .local v0, "isTdd3G":Z
    const/4 v1, 0x0

    .line 66
    .local v1, "level":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mapUmtsSignalLevel, phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/SignalStrengthExt;->log(Ljava/lang/String;)V

    .line 69
    const/16 v2, -0x19

    if-gt p2, v2, :cond_3c

    const v2, 0x7fffffff

    if-ne p2, v2, :cond_22

    goto :goto_3c

    .line 71
    :cond_22
    const/16 v2, -0x48

    if-lt p2, v2, :cond_28

    .line 72
    const/4 v1, 0x4

    goto :goto_3d

    .line 73
    :cond_28
    const/16 v2, -0x58

    if-lt p2, v2, :cond_2e

    .line 74
    const/4 v1, 0x3

    goto :goto_3d

    .line 75
    :cond_2e
    const/16 v2, -0x68

    if-lt p2, v2, :cond_34

    .line 76
    const/4 v1, 0x2

    goto :goto_3d

    .line 77
    :cond_34
    const/16 v2, -0x78

    if-lt p2, v2, :cond_3a

    .line 78
    const/4 v1, 0x1

    goto :goto_3d

    .line 80
    :cond_3a
    const/4 v1, 0x0

    goto :goto_3d

    .line 70
    :cond_3c
    :goto_3c
    const/4 v1, 0x0

    .line 81
    :goto_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mapUmtsSignalLevel, level="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/SignalStrengthExt;->log(Ljava/lang/String;)V

    .line 82
    return v1
.end method
